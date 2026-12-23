## Windows ##

For this legacy Minecraft 1.2.5 branch, use the checked-in Windows build script instead of the historical Visual Studio solution instructions below.

Requirements:
- Git for Windows.
- CMake 3.21 or newer from the 3.x series (CMake 4.x is not supported by this historical CMake project).
- Visual Studio 2022 with the **Desktop development with C++** workload and a Windows SDK.

Clone this branch with its Git metadata (do not use GitHub's ZIP download, because the build script initializes two pinned submodules):

```bat
git clone --branch legacy/minecraft-1.2.5-native --single-branch https://github.com/kbdfh98uv/cuberite.git
cd cuberite
```

Run from CMD:

```bat
BUILD-WINDOWS.bat
```

The script initializes only the required PolarSSL and SQLiteCpp submodules, configures Visual Studio 2022 x64, and builds only the `MCServer` target with one compiler process by default. The executable and its Lua runtime DLL are expected at:

- `MCServer\MCServer.exe`
- `MCServer\lua51.dll`

Start the server with `START-SERVER.bat`. It sets `MCServer` as the working directory so the server finds its config and data files.

The included `MCServer\settings.ini` selects protocol 29 and offline authentication for a private LAN. **Do not expose an offline-mode server to the public Internet**, because anyone can join using another player's chosen name.

The codebase dates from 2014 and originally used MSVC 2008/2013. Visual Studio 2022 compatibility is not yet verified by a successful build. If CMake or compilation fails, preserve the first actual error message; do not assume that the executable was produced.

## OSX ##
Install git from its [website](http://git-scm.com) or homebrew: `brew install git`.

Install Xcode (commandline tools are recommended) from the App Store or https://developer.apple.com/downloads.

Install CMake from its [website](http://cmake.org) or homebrew: `brew install cmake`.

### Getting the sources ###
```
mkdir MCServer
cd MCServer
git clone https://github.com/mc-server/MCServer.git .
git submodule init
git submodule update
```

### Building ###

Follow the instructions at [CMake on Unix-based platforms](#cmake-on-unix-based-platforms), using Xcode as cmake's generator. If no generator is specified, CMake will use the Makefile generator, in which case you must build with the `make` command.

After doing so, run the command `xcodebuild lib/polarssl/POLARSSL.xcodeproj` in the build directory, in order to build polarssl, a library that is required by MCServer. Lastly, run the command `xcodebuild` to build MCServer. Optionally, you may open the project files for polarssl and then MCServer in Xcode and build there.


## Linux, FreeBSD etc. ##

Install git, cmake and gcc or clang, using your platform's package manager:
```
sudo apt-get install git cmake gcc g++
```

### Getting the sources ###
```
mkdir MCServer
cd MCServer
git clone https://github.com/mc-server/MCServer.git .
git submodule init
git submodule update
```

### Building ###

Follow the instructions at [CMake on Unix-based platforms](#cmake-on-unix-based-platforms).

After doing so, run the command `make` in the build directory, and MCServer will build. 

## CMake on Unix-based platforms ###

### Release Mode ###

Release mode is preferred for almost all cases, it has much better speed and less console spam. However, if you are developing MCServer actively, debug mode might be better.

Assuming you are in the MCServer folder created in the initial setup step, you need to run these commands:
```
mkdir Release
cd Release
cmake -DCMAKE_BUILD_TYPE=RELEASE ..
```
NOTE: CMake can generate project files for many different programs, such as Xcode, eclipse, and ninja. To use a different generator, first type `cmake --help`, and at the end, cmake will output the different generators that are available. To specify one, add `-G` followed by the name of the generator, in the `cmake` command. Note that the name is case-sensitive. 

The executable will be built in the `MCServer/MCServer` folder and will be named `MCServer`.

### Debug Mode ###

Debug mode is useful if you want more debugging information about MCServer while it's running or if you want to use a debugger like GDB to debug issues and crashes.

Assuming you are in the MCServer folder created in the Getting the sources step, you need to run these commands:
```
mkdir Debug
cd Debug
cmake -DCMAKE_BUILD_TYPE=DEBUG ..
```
NOTE: CMake can generate project files for many different programs, such as Xcode, eclipse, and ninja. To use a different generator, first type `cmake --help`, and at the end, cmake will output the different generators that are available. To specify one, add `-G` followed by the name of the generator, in the `cmake` command. Note that the name is case-sensitive. 

The executable will be built in the `MCServer/MCServer` folder and will be named `MCServer_debug`.
    
### 32 Bit Mode switch ###

This is useful if you want to compile MCServer on an x64 (64-bit Intel) machine but want to use on an x86 (32-bit Intel) machine. This switch can be used with debug or release mode. Simply add:

    -DFORCE_32=1
    
to your cmake command and 32 bit will be forced.

### Compiling for another computer ###


When cross-compiling for another computer it is important to set cross compiling mode. This tells the compiler not to optimise for your machine. This switch can be used with debug or release mode. To enable, simply add:

    -DCROSSCOMPILE=1

to your cmake command.

Note that cross-compilation is probably broken at this moment, since the build requires running an executable that it has built, as part of the build process.
