# Native Minecraft 1.2.5 support

This branch preserves the historical Cuberite/MCServer implementation that explicitly supported Minecraft Java Edition versions 1.2 through 1.8.

## Protocol 1.2.5 implementation

- Protocol number: 29.
- Packet implementation: `src/Protocol/Protocol125.cpp` and `src/Protocol/Protocol125.h`.
- Legacy connection recognition: `src/Protocol/ProtocolRecognizer.cpp`.
- The old protocol uses unframed packets and UTF-16BE strings; it is not compatible with the modern VarInt-framed protocol classes.
- The historical chunk serializer includes the 1.2.5 layout.

## No Java

The server is implemented in C++. It does not launch a JVM, use `java.exe`, or require a `.jar` server.

## Provenance and scope

This branch is based on upstream Cuberite tag `1.6EoS`, commit `439f07cab5b06d9fce691388646fa7f00dd57703` (2014-09-28). The README at that revision states support for Minecraft 1.2 through 1.8.

This is a preserved legacy-compatible codebase, not a forward-port of protocol 29 into the modern Cuberite `master` branch. The modern branch has a substantially different protocol interface and packet serializer.

## Build and validation

Follow `COMPILING.md` in this branch to build the native C++ server. The source has not been rebuilt or runtime-tested on Windows 11 as part of this change. Before using a built binary as release-ready, test a clean Minecraft 1.2.5 login, world spawn, chunk streaming, movement, chat, inventory, and clean shutdown.
