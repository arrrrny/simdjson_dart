import 'dart:io';

import 'package:code_assets/code_assets.dart';

/// Directory, relative to the package root, that holds the prebuilt native
/// libraries this package ships: one subdirectory per `<os>-<arch>` target.
const String prebuiltRoot = 'prebuilt';

/// The base name of the native library the FFI bindings in
/// `src/bindings.dart` are resolved from.
const String nativeLibraryName = 'simdjson_shim';

/// The `<os>-<arch>` key a prebuilt library is stored under,
/// e.g. `linux-x64` or `macos-arm64`.
String prebuiltTargetKey(OS os, Architecture architecture) =>
    '${os.name}-${architecture.name}';

/// The file name of the native library for [os],
/// e.g. `libsimdjson_shim.so` on Linux or `simdjson_shim.dll` on Windows.
String prebuiltFileName(OS os) => os.dylibFileName(nativeLibraryName);

/// The prebuilt native library for [os]/[architecture] inside [packageRoot],
/// or null when this package does not ship one for that target.
Uri? prebuiltLibrary(Uri packageRoot, OS os, Architecture architecture) {
  final candidate = packageRoot.resolve(
    '$prebuiltRoot/${prebuiltTargetKey(os, architecture)}/'
    '${prebuiltFileName(os)}',
  );
  return File.fromUri(candidate).existsSync() ? candidate : null;
}
