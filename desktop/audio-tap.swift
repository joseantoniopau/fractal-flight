// Listens to what this Mac is playing and writes it to stdout.
// Uses Core Audio process taps (macOS 14.2+): no virtual sound card, no screen recording, no microphone.
// The game's own sound is always left out, so it never hears itself.
//
// Output frames:  1 byte kind, 4 bytes little-endian length, payload
//   kind 0  interleaved stereo Float32 samples
//   kind 1  JSON: rate, apps, track, blocked, ok, waiting, error
// Usage: audio-tap [name of the only app to hear]
// Exits when stdin closes, so it can never outlive the game.

import AppKit
import AudioToolbox
import CoreAudio
import Foundation

setvbuf(stdout, nil, _IOFBF, 1 << 16)
signal(SIGPIPE, SIG_DFL)

let only = CommandLine.arguments.count > 1 ? CommandLine.arguments[1].lowercased() : ""
let gamePid = getppid()
let outQ = DispatchQueue(label: "out")
let ioQ = DispatchQueue(label: "io", qos: .userInteractive)
let system = AudioObjectID(kAudioObjectSystemObject)

func frame(_ kind: UInt8, _ body: Data) {
    outQ.async {
        var d = Data([kind])
        var n = UInt32(body.count).littleEndian
        withUnsafeBytes(of: &n) { d.append(contentsOf: $0) }
        d.append(body)
        d.withUnsafeBytes { _ = fwrite($0.baseAddress, 1, $0.count, stdout) }
        fflush(stdout)
    }
}
func say(_ o: [String: Any]) {
    if let d = try? JSONSerialization.data(withJSONObject: o) { frame(1, d) }
}

// MARK: Core Audio helpers

func addr(_ s: AudioObjectPropertySelector) -> AudioObjectPropertyAddress {
    AudioObjectPropertyAddress(mSelector: s, mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
}
func number<T>(_ id: AudioObjectID, _ s: AudioObjectPropertySelector, _ start: T) -> T? {
    var a = addr(s), v = start, n = UInt32(MemoryLayout<T>.size)
    return withUnsafeMutablePointer(to: &v) { AudioObjectGetPropertyData(id, &a, 0, nil, &n, $0) } == noErr ? v : nil
}
func text(_ id: AudioObjectID, _ s: AudioObjectPropertySelector) -> String? {
    var a = addr(s), v: Unmanaged<CFString>?, n = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
    guard withUnsafeMutablePointer(to: &v, { AudioObjectGetPropertyData(id, &a, 0, nil, &n, $0) }) == noErr else { return nil }
    return v?.takeRetainedValue() as String?
}
func parent(of pid: pid_t) -> pid_t {
    var i = proc_bsdinfo()
    let n = Int32(MemoryLayout<proc_bsdinfo>.size)
    return proc_pidinfo(pid, PROC_PIDTBSDINFO, 0, &i, n) == n ? pid_t(i.pbi_ppid) : 0
}
func isGame(_ pid: pid_t) -> Bool {
    var p = pid
    for _ in 0..<8 { if p == gamePid { return true }; if p <= 1 { return false }; p = parent(of: p) }
    return false
}

struct Source { let id: AudioObjectID; let pid: pid_t; let name: String; let bundle: String; let playing: Bool }

/// "Spotify Helper (Renderer)" and friends belong to the app they live inside.
func appName(_ pid: pid_t, _ bundle: String) -> String {
    var path = [CChar](repeating: 0, count: 4096)
    if proc_pidpath(pid, &path, UInt32(path.count)) > 0 {
        for part in String(cString: path).split(separator: "/") where part.hasSuffix(".app") { return String(part.dropLast(4)) }
    }
    return NSRunningApplication(processIdentifier: pid)?.localizedName ?? bundle
}
func sources() -> [Source] {
    var a = addr(kAudioHardwarePropertyProcessObjectList), n: UInt32 = 0
    guard AudioObjectGetPropertyDataSize(system, &a, 0, nil, &n) == noErr, n > 0 else { return [] }
    var ids = [AudioObjectID](repeating: 0, count: Int(n) / MemoryLayout<AudioObjectID>.size)
    guard AudioObjectGetPropertyData(system, &a, 0, nil, &n, &ids) == noErr else { return [] }
    return ids.prefix(Int(n) / MemoryLayout<AudioObjectID>.size).compactMap { id in
        guard let pid = number(id, kAudioProcessPropertyPID, pid_t(0)), pid > 0 else { return nil }
        let b = text(id, kAudioProcessPropertyBundleID) ?? ""
        return Source(id: id, pid: pid, name: appName(pid, b), bundle: b,
                      playing: (number(id, kAudioProcessPropertyIsRunningOutput, UInt32(0)) ?? 0) != 0)
    }
}

// MARK: The tap

final class Tap {
    var tap = AudioObjectID(kAudioObjectUnknown), device = AudioObjectID(kAudioObjectUnknown)
    var proc: AudioDeviceIOProcID?
    var members: [AudioObjectID] = []
    var lastCall = Date(), lastSound = Date.distantPast, opened = Date()

    @available(macOS 14.2, *)
    func open(_ ids: [AudioObjectID]) -> OSStatus {
        close()
        let d = only.isEmpty ? CATapDescription(stereoGlobalTapButExcludeProcesses: ids)
                             : CATapDescription(stereoMixdownOfProcesses: ids)
        d.name = "Fractal Flight"
        d.isPrivate = true
        d.muteBehavior = .unmuted
        var e = AudioHardwareCreateProcessTap(d, &tap)
        guard e == noErr else { return e }
        let parts: [String: Any] = [
            kAudioAggregateDeviceNameKey: "Fractal Flight",
            kAudioAggregateDeviceUIDKey: "fractal-flight-" + UUID().uuidString,
            kAudioAggregateDeviceIsPrivateKey: true,
            kAudioAggregateDeviceIsStackedKey: false,
            kAudioAggregateDeviceTapAutoStartKey: false,
            kAudioAggregateDeviceTapListKey: [[kAudioSubTapUIDKey: d.uuid.uuidString, kAudioSubTapDriftCompensationKey: true]],
        ]
        e = AudioHardwareCreateAggregateDevice(parts as CFDictionary, &device)
        guard e == noErr else { close(); return e }
        let f = number(tap, kAudioTapPropertyFormat, AudioStreamBasicDescription())
        let split = ((f?.mFormatFlags ?? 0) & kAudioFormatFlagIsNonInterleaved) != 0
        let chans = max(1, Int(f?.mChannelsPerFrame ?? 2))
        say(["t": "rate", "rate": f?.mSampleRate ?? 48000])
        e = AudioDeviceCreateIOProcIDWithBlock(&proc, device, ioQ) { [weak self] _, input, _, _, _ in
            guard let self else { return }
            let l = UnsafeMutableAudioBufferListPointer(UnsafeMutablePointer(mutating: input))
            guard let first = l.first, let p = first.mData?.assumingMemoryBound(to: Float32.self) else { return }
            let total = Int(first.mDataByteSize) / 4
            var out: [Float32]
            if split && l.count > 1, let q = l[1].mData?.assumingMemoryBound(to: Float32.self) {
                out = [Float32](repeating: 0, count: total * 2)
                for i in 0..<total { out[2 * i] = p[i]; out[2 * i + 1] = q[i] }
            } else {
                let c = split ? 1 : max(1, chans), n = total / c
                out = [Float32](repeating: 0, count: n * 2)
                for i in 0..<n { out[2 * i] = p[i * c]; out[2 * i + 1] = c > 1 ? p[i * c + 1] : p[i * c] }
            }
            self.lastCall = Date()
            if out.contains(where: { abs($0) > 1e-6 }) { self.lastSound = Date() }
            frame(0, out.withUnsafeBytes { Data($0) })
        }
        guard e == noErr else { close(); return e }
        e = AudioDeviceStart(device, proc)
        guard e == noErr else { close(); return e }
        members = ids
        opened = Date(); lastCall = Date()
        return noErr
    }
    func close() {
        if let p = proc { AudioDeviceStop(device, p); AudioDeviceDestroyIOProcID(device, p); proc = nil }
        if device != kAudioObjectUnknown { AudioHardwareDestroyAggregateDevice(device); device = AudioObjectID(kAudioObjectUnknown) }
        if #available(macOS 14.2, *), tap != kAudioObjectUnknown { AudioHardwareDestroyProcessTap(tap) }
        tap = AudioObjectID(kAudioObjectUnknown)
    }
    var isOpen: Bool { proc != nil }
}

guard #available(macOS 14.2, *) else { say(["t": "error", "why": "old"]); outQ.sync {}; exit(3) }

let tap = Tap()
var output = AudioObjectID(0), shown: [String]? = nil, blocked = false, waiting = false, failed: OSStatus = noErr

/// Keeps the tap pointed at the right apps as they open, close and change speakers or controller.
@available(macOS 14.2, *)
func tend() {
    let all = sources(), others = all.filter { !isGame($0.pid) }
    let match = others.filter { ($0.name + " " + $0.bundle).lowercased().contains(only) }
    let want = only.isEmpty ? all.filter { isGame($0.pid) }.map(\.id).sorted() : match.map(\.id).sorted()
    let out = number(system, kAudioHardwarePropertyDefaultOutputDevice, AudioObjectID(0)) ?? 0
    let playing = (only.isEmpty ? others : match).filter(\.playing)
    if !only.isEmpty && want.isEmpty {
        tap.close()
        if !waiting { waiting = true; say(["t": "waiting", "app": only]) }
    } else {
        waiting = false
        let stalled = tap.isOpen && !playing.isEmpty && Date().timeIntervalSince(tap.lastCall) > 4
        if !tap.isOpen || want != tap.members || out != output || stalled {
            output = out
            let e = tap.open(want)
            if e != noErr && e != failed { say(["t": "error", "why": "tap", "code": Int(e)]) }
            failed = e
        }
    }
    let names = Array(Set(playing.map(\.name))).sorted()
    if names != shown { shown = names; say(["t": "apps", "names": names]) }
    // macOS answers a refusal with perfect silence rather than an error, so silence while something plays means "not allowed".
    let silent = tap.isOpen && !playing.isEmpty && Date().timeIntervalSince(max(tap.lastSound, tap.opened)) > 6 && tap.lastSound == .distantPast
    if silent != blocked { blocked = silent; say(["t": silent ? "blocked" : "ok"]) }
}

// MARK: Which song. Spotify and Music announce every change themselves; nothing is asked for or controlled.

for (note, app) in [("com.spotify.client.PlaybackStateChanged", "Spotify"), ("com.apple.Music.playerInfo", "Music")] {
    DistributedNotificationCenter.default().addObserver(forName: Notification.Name(note), object: nil, queue: .main) { n in
        let u = n.userInfo ?? [:]
        say(["t": "track", "app": app, "title": u["Name"] as? String ?? "", "artist": u["Artist"] as? String ?? "",
             "playing": (u["Player State"] as? String) == "Playing"])
    }
}

if #available(macOS 14.2, *) { tend() }
Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in if #available(macOS 14.2, *) { tend() } }
FileHandle.standardInput.readabilityHandler = { h in
    if h.availableData.isEmpty { DispatchQueue.main.async { tap.close(); exit(0) } }
}
RunLoop.main.run()
