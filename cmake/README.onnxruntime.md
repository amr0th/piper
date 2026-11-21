# ONNX Runtime for Linux Piper builds

Piper's phonemizer uses ONNX Runtime 1.14.1. For Linux x86-64 and AArch64,
CMake obtains the same-version native SDK from Microsoft's
[Microsoft.ML.OnnxRuntime 1.14.1 package](https://www.nuget.org/packages/Microsoft.ML.OnnxRuntime/1.14.1).
It verifies the SHA-512 recorded in `OnnxRuntime.cmake` before extracting the
C/C++ headers, the native library for the target architecture, and the notices.

The archive supplies `libonnxruntime.so` with ELF SONAME
`libonnxruntime.so.1.14.1`. The build stages the library at that SONAME and adds
the unversioned linker symlink. The x86-64 library matches the historical
Ferestre 1.14.1 library, SHA-256
`9a6828636dd7bed5887e6ce898cac1010cbbd593e6931b63423d189d42165434`.

The package's MIT license and third-party notices install at
`share/licenses/onnxruntime/`. The phonemizer source is pinned to the
`shaunren/piper-phonemize` commit recorded in `CMakeLists.txt`.
