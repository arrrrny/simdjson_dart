import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:test/test.dart';

import '../hook/prebuilt.dart';

void main() {
  test('prebuiltTargetKey spells each target as <os>-<arch>', () {
    expect(prebuiltTargetKey(OS.linux, Architecture.x64), 'linux-x64');
    expect(prebuiltTargetKey(OS.linux, Architecture.arm64), 'linux-arm64');
    expect(prebuiltTargetKey(OS.macOS, Architecture.x64), 'macos-x64');
    expect(prebuiltTargetKey(OS.macOS, Architecture.arm64), 'macos-arm64');
    expect(prebuiltTargetKey(OS.windows, Architecture.x64), 'windows-x64');
  });

  test('prebuiltFileName follows the platform naming', () {
    expect(prebuiltFileName(OS.linux), 'libsimdjson_shim.so');
    expect(prebuiltFileName(OS.macOS), 'libsimdjson_shim.dylib');
    expect(prebuiltFileName(OS.windows), 'simdjson_shim.dll');
  });

  group('prebuiltLibrary', () {
    late Directory root;

    setUp(() async {
      root = await Directory.systemTemp.createTemp('simdjson-prebuilt-');
    });

    tearDown(() async {
      await root.delete(recursive: true);
    });

    test('returns the shipped library for the target', () async {
      final library = File(
        '${root.path}/prebuilt/linux-x64/libsimdjson_shim.so',
      );
      await library.create(recursive: true);

      expect(
        prebuiltLibrary(root.uri, OS.linux, Architecture.x64),
        library.uri,
      );
    });

    test('returns null when no library ships for the target', () {
      expect(prebuiltLibrary(root.uri, OS.linux, Architecture.arm64), isNull);
    });
  });
}
