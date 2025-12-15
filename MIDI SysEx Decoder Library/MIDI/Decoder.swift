

import Foundation

/// SysExDecoder
/// Parses and decodes SysEx (System Exclusive) MIDI messages
final class SysExDecoder {

    /// Decode a SysEx message into a human-readable format
    /// - Parameter data: Array of UInt8 representing a SysEx message
    /// - Returns: String description of the message
    func decode(_ data: [UInt8]) -> String {
        guard data.first == 0xF0 && data.last == 0xF7 else {
            return "Invalid SysEx message"
        }

        let manufacturerId = data[1]
        let payload = Array(data[2..<(data.count - 1)])

        return """
SysEx Message:
Manufacturer ID: \(String(format: "0x%02X", manufacturerId))
Payload: \(payload.map { String(format: "0x%02X", $0) }.joined(separator: " "))
"""
    }
}

// Example usage
let exampleMessage: [UInt8] = [0xF0, 0x7D, 0x01, 0x02, 0x03, 0xF7]
let decoder = SysExDecoder()
print(decoder.decode(exampleMessage))