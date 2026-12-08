# Building API Workbench

A Qt 6 / C++17 desktop HTTP client, built with CMake and MinGW-w64 (MSYS2 UCRT64).
(build md is ai generated)
## Requirements

- Windows 10/11 x64
- [MSYS2](https://www.msys2.org/) installed in `C:\msys64`
- The UCRT64 toolchain packages:

```bash
pacman -S --needed \
  mingw-w64-ucrt-x86_64-toolchain \
  mingw-w64-ucrt-x86_64-cmake \
  mingw-w64-ucrt-x86_64-qt6-base \
  mingw-w64-ucrt-x86_64-qt6-declarative \
  mingw-w64-ucrt-x86_64-curl
```

`qt6-base` provides Qt Core / Gui / Network / Concurrent,
`qt6-declarative` provides Qml / Quick / QuickControls2.

Verified with: GCC 16.2.0, CMake 4.5.1, Qt 6.12.1, libcurl 8.23.0.

## Build

### PowerShell

```powershell
# Put the MSYS2 compiler and make on PATH
$env:PATH = "C:\msys64\ucrt64\bin;" + $env:PATH

cd C:\Users\CFWAV\poop-manager

# First time only (also after CMakeLists.txt changes)
cmake -S . -B build -G "MinGW Makefiles" `
      -DCMAKE_BUILD_TYPE=Debug `
      -DCMAKE_PREFIX_PATH=C:/msys64/ucrt64

# Every build
cmake --build build
```

The executable is written to `build\APIWorkbench.exe`.

### MSYS2 UCRT64 terminal (bash)

```bash
cd /c/Users/CFWAV/poop-manager
cmake -S . -B build -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Debug
cmake --build build --parallel
```

### Visual Studio Code (optional)

Install *CMake Tools*, select the **UCRT64** kit, then use **Build**.
IntelliSense settings live in `.vscode/c_cpp_properties.json`.

## Run

```powershell
.\build\APIWorkbench.exe
```

The Qt DLLs must be reachable, either because `C:\msys64\ucrt64\bin` is on
`PATH` (as above), or by using a deployed folder (see *Portable build*).

## Portable build

Create a folder that runs on machines without Qt or MSYS2 installed:

```powershell
$env:PATH = "C:\msys64\ucrt64\bin;" + $env:PATH
cd C:\Users\CFWAV\poop-manager

cmake --build build
New-Item -ItemType Directory -Force release\APIWorkbench | Out-Null

# 1. Deploy Qt libraries, plugins and QML modules
windeployqt --release --no-translations --qmldir src `
            --dir release\APIWorkbench build\APIWorkbench.exe

# 2. Copy the executable
Copy-Item build\APIWorkbench.exe release\APIWorkbench\ -Force

# 3. Copy the MinGW runtime (windeployqt does not do this)
Copy-Item C:\msys64\ucrt64\bin\libstdc++-6.dll,
          C:\msys64\ucrt64\bin\libgcc_s_seh-1.dll,
          C:\msys64\ucrt64\bin\libwinpthread-1.dll `
          release\APIWorkbench\ -Force

# 4. Ship a CA bundle for HTTPS
New-Item -ItemType Directory -Force release\APIWorkbench\certs | Out-Null
Copy-Item C:\msys64\ucrt64\etc\ssl\certs\ca-bundle.crt `
          release\APIWorkbench\certs\ -Force

# 5. Zip it
Compress-Archive -Path release\APIWorkbench `
                 -DestinationPath release\APIWorkbench-1.0-win64.zip -Force
```

`release\APIWorkbench\qt.conf` must contain:

```ini
[Paths]
Prefix = .
Plugins = .
QmlImports = qml
```

Why each extra step exists:

- **MinGW runtime** — the app is compiled with GCC, so `libstdc++-6.dll`,
  `libgcc_s_seh-1.dll` and `libwinpthread-1.dll` are required at runtime.
  Without them the app exits instantly with `0xC0000135` (DLL not found).
- **CA bundle** — MSYS2's libcurl looks for its certificates relative to the
  DLL location (`bin\..\etc\ssl\certs\ca-bundle.crt`). Outside the MSYS2
  prefix that path does not exist and every HTTPS request fails with
  *"Problem with the SSL CA cert (path? access rights?)"*. `ApiClient` looks
  for `certs\ca-bundle.crt` next to the executable and points curl at it.
- **qt.conf** — this Qt install keeps QML modules under `share/qt6/qml`;
  after relocation Qt would search `<app>\share\qt6\qml`. The file redirects
  the import and plugin paths to the deployed `qml\` and plugin folders.

## Troubleshooting

| Symptom | Cause / fix |
| --- | --- |
| `cmake` cannot find a compiler or `mingw32-make` | `C:\msys64\ucrt64\bin` is not on `PATH` |
| Configure fails with a stale/odd generator | Delete `build\CMakeCache.txt` (or `build\`) and reconfigure |
| `cannot open output file APIWorkbench.exe: Permission denied` | A running instance holds the exe; close it |
| `Target ... links to Curl::libcurl but the target was not found` | The imported target is `CURL::libcurl` (all caps) |
| App starts but HTTPS requests fail | `certs\ca-bundle.crt` missing next to the executable |
| App starts, UI blank, `module "QtQuick" is not installed` | QML modules not deployed, or `qt.conf` missing |
| Send does nothing / empty response | Check the URL scheme (`http://` / `https://`), then try `https://httpbin.org/anything` to echo what was sent |

## Project layout

```
CMakeLists.txt          build definition (Qt Quick app + QML module)
src/main.cpp            entry point, registers RequestController with QML
src/ui/qml/Main.qml     entire UI
src/network/apiclient   libcurl wrapper (HTTP request execution)
src/network/requestcontroller  QML-facing controller (validation, threading)
src/models/*.hpp        Request / Response structs
```
