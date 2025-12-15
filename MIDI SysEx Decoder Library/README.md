

# MIDI SysEx Decoder Library

A Swift library for decoding System Exclusive (SysEx) MIDI messages.

---

## Features

- Decode SysEx messages into human-readable format
- Extract manufacturer ID and payload
- Validate proper SysEx message format (0xF0 start, 0xF7 end)
- Modular and easy to integrate into MIDI applications

---

## Project Structure

```
MIDISysExDecoder/
├── Sources/
│   └── MIDI/
│       └── Decoder.swift      # Decodes SysEx MIDI messages
└── Tests/                      # Unit tests for Decoder functionality
```

---

## Usage

### Decode a SysEx Message
```swift
let decoder = SysExDecoder()
let exampleMessage: [UInt8] = [0xF0, 0x7D, 0x01, 0x02, 0x03, 0xF7]
let decoded = decoder.decode(exampleMessage)
print(decoded)
```

Output:
```
SysEx Message:
Manufacturer ID: 0x7D
Payload: 0x01 0x02 0x03
```

### Handling Invalid Messages
```swift
let invalidMessage: [UInt8] = [0x00, 0x01, 0x02]
print(decoder.decode(invalidMessage))  // Output: "Invalid SysEx message"
```

---

## Roadmap

- Support multi-part SysEx messages
- Parse manufacturer-specific message formats
- Integration with live MIDI input

---

## License

MIT License

A lightweight Swift library for decoding SysEx MIDI messages.