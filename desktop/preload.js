const { contextBridge, ipcRenderer } = require('electron')
contextBridge.exposeInMainWorld('flight', {
  start: only => ipcRenderer.invoke('start', only),
  stop: () => ipcRenderer.send('stop'),
  privacy: () => ipcRenderer.send('privacy'),
  onAudio: f => { ipcRenderer.on('audio', (_, x) => f(x)) },
  onInfo: f => { ipcRenderer.on('info', (_, x) => f(x)) }
})
