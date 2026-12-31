// Self-test used by the build: FLIGHT_CHECK=<folder> runs the real app for a while, then writes a report and a picture.
const fs = require('fs'), path = require('path')
module.exports = (app, win) => {
  const dir = process.env.FLIGHT_CHECK, secs = +(process.env.FLIGHT_CHECK_SECONDS || 45)
  const errs = []
  app.on('web-contents-created', () => {})
  win().webContents.on('console-message', e => { if (e.level === 'error') errs.push(e.message) })
  setTimeout(async () => {
    let r = {}
    try {
      r = await win().webContents.executeJavaScript(`(()=>{const f=window.__f;if(!f)return{started:false,text:document.body.innerText.slice(0,300)};const g=f.gl,d=g.getExtension('WEBGL_debug_renderer_info');return{started:true,gpu:d&&g.getParameter(d.UNMASKED_RENDERER_WEBGL),fps:f.fps,world:f.s.W.name,code:f.s.W.code,source:f.srcKind,heard:document.getElementById('heard').textContent,quiet:f.ear&&f.ear.quiet,bpm:f.ear&&f.ear.bpm,conf:f.ear&&f.ear.conf,level:f.ear&&f.ear.level,samples:f.tapN,songs:f.song&&f.song.k,clips:f.ART.length}})()`)
      fs.writeFileSync(path.join(dir, 'picture.png'), (await win().webContents.capturePage()).toPNG())
    } catch (e) { r.error = String(e) }
    fs.writeFileSync(path.join(dir, 'report.json'), JSON.stringify({ ...r, errors: errs.slice(0, 10) }, null, 1))
    app.quit()
  }, secs * 1000)
}
