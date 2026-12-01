import Foundation

/// Opt-in foreground discovery for Erya instruments: the instrument accepts a
/// TCP connection on its control port. A bare connect is only a presence
/// check; the real session performs the full Erya handshake after auto-start.
enum EryaAutoStartProbe {
    static func verify(localIP: String, targetIP: String, port: UInt16) -> Bool {
        do {
            let socket = try TailingSocket.create()
            defer { socket.close() }
            try socket.connect(localIP: localIP, remoteIP: targetIP, port: port, timeout: 1.0)
            return true
        } catch { return false }
    }
}
