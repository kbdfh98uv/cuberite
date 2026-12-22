# Minecraft 1.2.5 protocol port status

## Target

Add Minecraft Java Edition 1.2.5 (protocol 29) support to modern Cuberite without a JVM or Java runtime. The implementation must remain native C++.

## What the modern branch currently lacks

The modern protocol recognizer handles length-prefixed handshakes (Minecraft 1.7+). Its recognition stage contains an explicit TODO for the older lengthless protocol family. The modern protocol interface and packet serializers have changed substantially since the old protocol implementation was removed.

## Historical implementation

The historical Cuberite tag `1.6EoS` contains a dedicated protocol-29 implementation:

- `src/Protocol/Protocol125.cpp`
- `src/Protocol/Protocol125.h`
- `src/Protocol/ProtocolRecognizer.cpp`
- The 1.2.5 chunk-data serializer path

That historical README states support for Minecraft 1.2 through 1.8. The dedicated implementation is native C++ and does not require Java.

## Required forward-port work

1. Restore lengthless handshake recognition without confusing it with 1.7+ VarInt framing.
2. Port protocol-29 login, packet parsing, and legacy disconnect/ping handling to the current `cProtocol` API.
3. Port outgoing gameplay packet IDs and layouts, preserving correct UTF-16BE string encoding and legacy packet field widths.
4. Restore 1.2.5 chunk serialization and block/item/entity ID mappings.
5. Gate unsupported modern features so they are not emitted to 1.2.5 clients.
6. Add deterministic tests for fragmented handshakes, login, movement, chunk payloads, inventory, and disconnect.
7. Build and test a Windows native binary; do not claim support until a 1.2.5 client can join and play.

## Compatibility reference

The separate branch `legacy/minecraft-1.2.5-native` preserves the historical implementation as a usable reference/base. This modern branch is the forward-port workspace; the two codebases must not be mixed by copying the old protocol files unchanged because their interfaces differ.
