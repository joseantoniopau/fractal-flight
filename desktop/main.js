// Fractal Flight as an app: its own window, the graphics card, and the sound of this computer.
const { app, BrowserWindow, Menu, desktopCapturer, ipcMain, net, powerSaveBlocker, protocol, session, shell, systemPreferences } = require('electron')
const { spawn } = require('child_process')
const { pathToFileURL } = require('url')
const path = require('path')
const fs = require('fs')

const root = path.join(__dirname, '..')
const mac = process.platform === 'darwin'
const tapPath = [path.join(process.resourcesPath || '', 'audio-tap'), path.join(root, 'build', 'audio-tap')].find(p => fs.existsSync(p))

app.setName('Fractal Flight')
if (process.env.FLIGHT_DATA) app.setPath('userData', process.env.FLIGHT_DATA)
app.commandLine.appendSwitch('force_high_performance_gpu')
app.commandLine.appendSwitch('ignore-gpu-blocklist')
app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required')
app.commandLine.appendSwitch('disable-renderer-backgrounding')
if (!app.requestSingleInstanceLock()) app.quit()

protocol.registerSchemesAsPrivileged([{ scheme: 'flight', privileges: { standard: true, secure: true, supportFetchAPI: true } }])

let win = null, tap = null

/* ---------- sound ---------- */
const tell = (channel, data) => { if (win && !win.isDestroyed()) win.webContents.send(channel, data) }

function stopTap () { const t = tap; tap = null; if (t) { t.removeAllListeners('exit'); t.stdin.end(); setTimeout(() => t.kill(), 1500).unref() } }

function startTap (only) {
  stopTap()
  if (!tapPath) return { ok: false, loopback: true }
  return new Promise(resolve => {
    const t = tap = spawn(tapPath, only ? [only] : [], { stdio: ['pipe', 'pipe', 'inherit'] })
    let left = Buffer.alloc(0), done = false
    const finish = r => { if (!done) { done = true; resolve(r) } }
    t.stdin.on('error', () => {})
    t.stdout.on('data', chunk => {
      if (t !== tap) return
      left = left.length ? Buffer.concat([left, chunk]) : chunk
      while (left.length >= 5) {
        const n = left.readUInt32LE(1)
        if (left.length < 5 + n) break
        const body = left.subarray(5, 5 + n)
        if (left[0] === 0) { const f = new Float32Array(n >> 2); new Uint8Array(f.buffer).set(body.subarray(0, f.byteLength)); tell('audio', f) }
        else {
          let m = null
          try { m = JSON.parse(body.toString()) } catch { /* skip a damaged line */ }
          if (m?.t === 'rate') finish({ ok: true, rate: m.rate })
          else if (m?.t === 'waiting') finish({ ok: true })
          else if (m?.t === 'error') finish(m.why === 'old' ? { ok: false, loopback: true } : { ok: false, why: 'This Mac refused to share its sound (code ' + m.code + ').' })
          if (process.env.FLIGHT_LOG && m) console.log('tap', JSON.stringify(m))
          if (m) tell('info', m)
        }
        left = left.subarray(5 + n)
      }
    })
    t.on('error', e => finish({ ok: false, why: 'The sound listener would not start: ' + e.message }))
    t.on('exit', () => { finish({ ok: false, loopback: true }); if (t === tap) { tap = null; tell('info', { t: 'gone' }) } })
    setTimeout(() => finish({ ok: true }), 4000).unref()
  })
}

const ours = e => e.senderFrame?.url?.startsWith('flight://')
ipcMain.handle('start', (e, only) => ours(e) ? startTap(only === 'spotify' || only === 'rekordbox' ? only : '') : null)
ipcMain.on('stop', e => { if (ours(e)) stopTap() })
ipcMain.on('privacy', e => { if (ours(e) && mac) shell.openExternal('x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture') })

/* ---------- window ---------- */
function open () {
  win = new BrowserWindow({
    width: 1440, height: 900, minWidth: 480, minHeight: 360, show: false, backgroundColor: '#05030a', title: 'Fractal Flight',
    webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, sandbox: true, nodeIntegration: false, backgroundThrottling: false }
  })
  win.once('ready-to-show', () => { win.maximize(); win.show() })
  win.on('page-title-updated', e => e.preventDefault())
  win.on('closed', () => { win = null; stopTap() })
  win.webContents.on('render-process-gone', () => stopTap())
  win.webContents.on('will-navigate', e => e.preventDefault())
  win.webContents.setWindowOpenHandler(({ url }) => { if (url.startsWith('https://')) shell.openExternal(url); return { action: 'deny' } })
  win.loadURL('flight://game/index.html')
}

function menu () {
  Menu.setApplicationMenu(Menu.buildFromTemplate([
    ...(mac ? [{ role: 'appMenu' }] : [{ label: 'Game', submenu: [{ role: 'quit' }] }]),
    { role: 'editMenu' },
    { label: 'View', submenu: [{ role: 'togglefullscreen' }, { type: 'separator' }, { role: 'reload', label: 'Restart Game', accelerator: 'CmdOrCtrl+R' }, { role: 'toggleDevTools' }] },
    { role: 'windowMenu' },
    { role: 'help', submenu: [{ label: 'Fractal Flight on GitHub', click: () => shell.openExternal('https://github.com/joseantoniopau/fractal-flight') }] }
  ]))
}

app.on('second-instance', () => { if (win) { if (win.isMinimized()) win.restore(); win.focus() } })
app.whenReady().then(() => {
  protocol.handle('flight', q => {
    // the game is one file and its pattern clips; nothing else on disk is reachable
    const p = new URL(q.url).pathname
    return /^\/(index\.html|art\/[\w-]+\.(mp4|json))$/.test(p) ? net.fetch(pathToFileURL(path.join(root, p)).href) : new Response('', { status: 404 })
  })
  const ses = session.defaultSession, fine = ['media', 'display-capture', 'fullscreen', 'screen-wake-lock', 'clipboard-sanitized-write', 'pointerLock']
  ses.setPermissionRequestHandler(async (wc, what, cb, d) => {
    if (!fine.includes(what)) return cb(false)
    if (what === 'media' && mac && d.mediaTypes?.includes('audio')) return cb(await systemPreferences.askForMediaAccess('microphone'))
    cb(true)
  })
  ses.setPermissionCheckHandler((wc, what) => fine.includes(what))
  // Windows, Linux and older Macs: the system's own loopback, granted without a sharing box
  ses.setDisplayMediaRequestHandler((q, cb) => desktopCapturer.getSources({ types: ['screen'], thumbnailSize: { width: 0, height: 0 } })
    .then(s => cb(s[0] ? { video: s[0], audio: 'loopback' } : {})).catch(() => cb({})))
  powerSaveBlocker.start('prevent-display-sleep')
  menu()
  open()
  app.on('activate', () => { if (!win) open() })
  if (process.env.FLIGHT_CHECK) require('./check.js')(app, () => win)
})
app.on('window-all-closed', () => app.quit())
app.on('quit', stopTap)
