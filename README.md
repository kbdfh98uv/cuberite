# Cuberite / MCServer — rama de compatibilidad Minecraft 1.2.5

Esta rama conserva una implementación histórica completa de MCServer/Cuberite que incluye soporte nativo para clientes antiguos, incluido **Minecraft Java Edition 1.2.5 (protocolo 29)**.

## Lo que ofrece esta rama

- Motor de servidor escrito en C++.
- Protocolo 29 con handshake antiguo sin framing VarInt.
- Paquetes de login, movimiento, chat, inventario y entidades de esa generación.
- Serialización de chunks de Minecraft 1.2.5.
- Sin Java, sin JVM, sin `.jar` de servidor.
- En instalaciones nuevas, el ping de la lista de servidores anuncia por defecto protocolo 29 (Minecraft 1.2.5), no 1.8.

El reconocedor también contiene compatibilidad con otras versiones antiguas hasta 1.8. La versión exacta 1.2.5 aparece en `src/Protocol/ProtocolRecognizer.h` y en `MCServer/README.txt`.

## Importante: rama histórica separada

Esta rama está basada en el tag upstream `1.6EoS` (commit `439f07cab5b06d9fce691388646fa7f00dd57703`, 28-09-2014). Conserva el motor y el protocolo de esa generación.

**No es un port integrado en el Cuberite moderno de `master`.** La arquitectura de protocolos moderna es distinta; copiar solamente `Protocol125.cpp` y `Protocol125.h` a `master` no funciona. Esta rama es el camino inmediato para disponer de un servidor nativo con el protocolo 1.2.5 mientras el port moderno se desarrolla por separado.

## Windows

Requisitos de compilación:

- Git for Windows.
- CMake 3.21 o superior de la serie 3.x (no CMake 4.x).
- Visual Studio 2022 con el workload **Desktop development with C++** y el Windows SDK.

Primero clona **esta rama** (no descargues el ZIP, porque el script necesita Git para recuperar los submódulos):

```bat
git clone --branch legacy/minecraft-1.2.5-native --single-branch https://github.com/kbdfh98uv/cuberite.git
cd cuberite
```

Desde un CMD en la carpeta del repositorio:

```bat
BUILD-WINDOWS.bat
```

El script recupera solo los dos submódulos de compilación (sin descargar pruebas anidadas), configura x64 Release y compila con un proceso para limitar el consumo de memoria. Solo compila el ejecutable `MCServer` y sus dependencias. En equipos con más memoria podés subir el paralelismo a dos procesos (consume más RAM):

```bat
set MCSERVER_BUILD_JOBS=2
BUILD-WINDOWS.bat
```

El ejecutable esperado es `MCServer\MCServer.exe` y necesita `MCServer\lua51.dll` junto a él; ambos archivos se comprueban al terminar.

Para arrancar:

```bat
START-SERVER.bat
```

El servidor debe ejecutarse con `MCServer` como directorio de trabajo, porque allí están los recursos y la configuración. La rama incluye un `MCServer\settings.ini` inicial que anuncia protocolo 29 y desactiva la autenticación online para permitir clientes antiguos en una LAN. Es **modo offline**: cualquier persona que alcance el servidor puede entrar usando un nombre elegido; no lo expongas a Internet. Si editas ese archivo, conserva `PrimaryServerVersion=29` y `Authenticate=0`.

### Limitación de toolchain

El proyecto original fue desarrollado con Visual Studio 2008/2013. El script actual intenta generar con Visual Studio 2022, pero eso **no garantiza** que todo el código histórico compile sin adaptaciones. Si falla, guarda el primer error real de compilación; no cambies el código a ciegas.

## Validación pendiente

La presencia del código histórico demuestra que existe la implementación del protocolo 29, pero esta rama todavía requiere una compilación real y pruebas de cliente en Windows moderno. Antes de declarar una release estable, probar:

1. Inicio limpio del servidor.
2. Conexión desde un cliente Minecraft 1.2.5.
3. Login y aparición en el mundo.
4. Streaming de chunks y cambios de bloques.
5. Movimiento, chat, inventario y desconexión.
6. Cierre con `stop` y reconexión conservando el mundo.

No se ejecutan GitHub Actions desde esta tarea.
