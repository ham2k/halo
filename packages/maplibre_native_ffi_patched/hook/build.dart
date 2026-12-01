// Supplies the MapLibre Native C library as a code asset: from a local build
// that the application or the `local_build` file names, or else from the
// release that this package pins. A target with neither gets no library: the
// package builds, and isNativeLibraryAvailable() says so at runtime.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:code_assets/code_assets.dart';
import 'package:crypto/crypto.dart';
import 'package:hooks/hooks.dart';
import 'package:maplibre_native_ffi/src/internal/c/native_asset.dart';

const String _defines = 'hooks.user_defines.maplibre_native_ffi';
/// Ham2K's fork, whose releases carry the patches/mln-rs that HaLo needs
/// (PATCH.md); upstream's lack them.
const String _defaultReleaseUrl =
    'https://github.com/ham2k/maplibre-native-ffi/releases/download';

/// The artifact index of the pinned release: the fork's
/// `maplibre-native-c-artifacts.json` asset, committed as published.
const String _pinPath = 'hook/native_release.json';

Future<void> main(List<String> arguments) async {
  await build(arguments, (input, output) async {
    if (!input.config.buildCodeAssets) {
      return;
    }

    final code = input.config.code;
    final platform = _targetPlatform(code);
    final localBuild =
        input.userDefines.path('local_build') ?? _localBuildFile(input, output);
    final prefix =
        switch (localBuild) {
          final build? => _localPrefix(
            Uri.directory(build.toFilePath()),
            platform,
          ),
          null => null,
        } ??
        await _download(input, output, platform, _releaseUrl(input));
    if (prefix == null) {
      stderr.writeln(
        'maplibre_native_ffi: no MapLibre Native library for $platform; '
        'building without it.',
      );
      return;
    }

    // A download is unpacked under its pinned digest, so the pin file, which
    // is already a dependency, covers it. Declaring the files unpacked during
    // this build would read as a change and make the runner build again.
    void dependOn(File file) {
      if (localBuild != null) {
        output.dependencies.add(file.absolute.uri);
      }
    }

    dependOn(_descriptor(prefix));
    final library = _libraryFile(prefix, code.targetOS);
    dependOn(library);
    output.assets.code.add(
      CodeAsset(
        package: input.packageName,
        name: nativeAssetName,
        linkMode: DynamicLoadingBundled(),
        file: await _bundleLibrary(library, input),
      ),
    );

    // Some presets install runtime libraries beside the C API library and load
    // them through it, resolved relative to the loader, so they have to be
    // declared as assets too.
    for (final sibling in _siblingLibraries(library, code.targetOS)) {
      dependOn(sibling);
      output.assets.code.add(
        CodeAsset(
          package: input.packageName,
          name: 'native/${sibling.uri.pathSegments.last}',
          linkMode: DynamicLoadingBundled(),
          file: await _bundleLibrary(sibling, input),
        ),
      );
    }
  });
}

/// Names the platform that [code] targets, as a native descriptor does.
String _targetPlatform(CodeConfig code) {
  final architecture = switch (code.targetArchitecture) {
    Architecture.x64 => 'x64',
    Architecture.arm64 => 'arm64',
    final other => other.toString(),
  };
  return switch (code.targetOS) {
    OS.linux => 'linux-gnu-$architecture',
    OS.iOS when code.iOS.targetSdk == IOSSdk.iPhoneSimulator =>
      'ios-simulator-$architecture',
    final os => '$os-$architecture',
  };
}

/// The base URL of the release downloads: the GitHub releases, or else a mirror
/// that the application names, which serves each release tag as a directory.
String _releaseUrl(BuildInput input) =>
    switch (input.userDefines['release_url']) {
      null => _defaultReleaseUrl,
      final String url =>
        url.endsWith('/') ? url.substring(0, url.length - 1) : url,
      final other => throw FormatException(
        '$_defines.release_url must be a URL; found $other',
      ),
    };

/// The local build that the `local_build` file beside this package's
/// pubspec names, one path, absolute or relative to the file. Git ignores the
/// file, so a developer's engine build stays out of the application's
/// committed pubspec. Hooks see a stripped environment, so a variable can't
/// carry it.
///
/// Depended on whether or not it exists, so writing it later reruns the
/// hook. A path that names nothing fails the build: whoever wrote it expects
/// an engine, and a quiet build without one would leave them wondering.
Uri? _localBuildFile(BuildInput input, BuildOutputBuilder output) {
  final file = File.fromUri(input.packageRoot.resolve('local_build'));
  output.dependencies.add(file.absolute.uri);
  if (!file.existsSync()) {
    return null;
  }
  final path = file.readAsStringSync().trim();
  if (path.isEmpty) {
    return null;
  }
  final build = file.absolute.uri.resolve(path);
  if (!Directory.fromUri(build).existsSync()) {
    throw StateError(
      '${file.path} names $path, which does not exist. Build the C library '
      'there, or delete the file.',
    );
  }
  return build;
}

/// Resolves a local build: an install prefix, or a directory holding installs
/// one level down, such as a CMake build root. Null when it holds no install
/// for [platform], which then comes from the pinned release, if any.
Uri? _localPrefix(Uri directory, String platform) {
  if (_descriptor(directory).existsSync()) {
    // A prefix serves one platform, so a build for several targets names a
    // directory of installs instead.
    final built = _platform(_readDescriptor(directory))['id'];
    if (!_matchesLocalPlatform(built, platform)) {
      throw StateError(
        '$_defines.local_build names an install prefix built for $built, '
        'which cannot serve $platform.',
      );
    }
    return directory;
  }

  final root = Directory.fromUri(directory);
  final matches = [
    if (root.existsSync())
      for (final child in root.listSync().whereType<Directory>())
        for (final prefix in [child.uri.resolve('install/'), child.uri])
          if (_descriptor(prefix).existsSync() &&
              _matchesLocalPlatform(
                _platform(_readDescriptor(prefix))['id'],
                platform,
              ))
            prefix,
  ]..sort((a, b) => a.path.compareTo(b.path));
  final named =
      '$_defines.local_build names ${directory.toFilePath()}, which holds';
  if (matches.length > 1) {
    throw StateError(
      '$named several installs for $platform:'
      '${matches.map((prefix) => '\n  ${prefix.toFilePath()}').join()}\n'
      'Remove all but one, or name one of them as the install prefix.',
    );
  }
  if (matches.isEmpty) {
    stderr.writeln('$named no install for $platform.');
    return null;
  }
  return matches.single;
}

// A local Windows DLL uses the same C ABI whether MSVC or MinGW built it.
bool _matchesLocalPlatform(Object? built, String requested) =>
    built == requested ||
    (requested.startsWith('windows-') &&
        built == requested.replaceFirst('windows-', 'windows-mingw-'));

Map<String, Object?> _platform(Map<String, Object?> descriptor) =>
    descriptor['platform']! as Map<String, Object?>;

Map<String, Object?> _readDescriptor(Uri prefix) =>
    jsonDecode(_descriptor(prefix).readAsStringSync()) as Map<String, Object?>;

File _descriptor(Uri prefix) =>
    File.fromUri(prefix.resolve('share/maplibre-native-c/artifact.json'));

/// Downloads and unpacks the pinned release's archive for [platform], which
/// carries each of the platform's backends, unless an earlier build already
/// did. Null without a pin, or when the pinned release has no archive for
/// [platform].
Future<Uri?> _download(
  BuildInput input,
  BuildOutputBuilder output,
  String platform,
  String releaseUrl,
) async {
  final pinFile = File.fromUri(input.packageRoot.resolve(_pinPath));
  if (!pinFile.existsSync()) {
    return null;
  }
  output.dependencies.add(pinFile.absolute.uri);
  final pin = jsonDecode(pinFile.readAsStringSync()) as Map<String, Object?>;
  final tag = pin['tag']! as String;
  final entries = [
    for (final entry
        in (pin['artifacts']! as List<Object?>).cast<Map<String, Object?>>())
      if (entry['platform'] == platform) entry,
  ];
  if (entries.isEmpty) {
    return null;
  }
  if (entries.length != 1) {
    throw UnsupportedError(
      '$tag publishes ${entries.isEmpty ? 'no' : entries.length} archives '
      'for $platform; expected one.',
    );
  }
  final archiveName = entries.single['archive']! as String;
  final digest = entries.single['sha256']! as String;

  // The digest names the unpacked prefix, and an unpacked prefix is complete
  // because it is renamed into place.
  final prefix = Directory.fromUri(
    input.outputDirectoryShared.resolve('$digest/'),
  );
  if (prefix.existsSync()) {
    return prefix.uri;
  }

  stderr.writeln('Downloading $archiveName from $tag.');
  final archive = await _fetch('$releaseUrl/$tag/$archiveName');
  if (sha256.convert(archive).toString() != digest) {
    throw StateError('$archiveName does not match its digest pinned for $tag.');
  }

  final scratch = Directory.fromUri(
    input.outputDirectoryShared.resolve('$digest.$pid/'),
  );
  try {
    for (final entry in TarDecoder().decodeBytes(
      GZipDecoder().decodeBytes(archive),
    )) {
      if (entry.isFile) {
        File.fromUri(scratch.uri.resolve(entry.name))
          ..parent.createSync(recursive: true)
          ..writeAsBytesSync(entry.content);
      }
    }
    // The archive holds a single root named after it.
    Directory.fromUri(
      scratch.uri.resolve(
        '${archiveName.replaceFirst(RegExp(r'\.tar\.gz$'), '')}/',
      ),
    ).renameSync(prefix.path);
  } on FileSystemException {
    // A concurrent build that unpacked the same digest first leaves the same
    // tree in place.
    if (!prefix.existsSync()) {
      rethrow;
    }
  } finally {
    if (scratch.existsSync()) {
      scratch.deleteSync(recursive: true);
    }
  }
  return prefix.uri;
}

Future<Uint8List> _fetch(String url) async {
  final client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 30)
    // Hooks run with a stripped environment, but HTTP_PROXY, HTTPS_PROXY, and
    // NO_PROXY are among the variables passed through.
    ..findProxy = HttpClient.findProxyFromEnvironment;
  try {
    // The connection timeout ends at the response headers, so this bound
    // covers a body that stalls. It allows for a slow link pulling a 30 MB
    // archive.
    return await () async {
      final response = await (await client.getUrl(Uri.parse(url))).close();
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('HTTP ${response.statusCode}', uri: Uri.parse(url));
      }
      final builder = BytesBuilder(copy: false);
      await response.forEach(builder.add);
      return builder.takeBytes();
    }().timeout(const Duration(minutes: 10));
  } finally {
    client.close(force: true);
  }
}

/// Resolves the shared library within an install prefix.
///
/// The library directory is `lib` on most platforms, `lib64` where the
/// toolchain's `CMAKE_INSTALL_LIBDIR` says so, and `bin` on Windows.
File _libraryFile(Uri prefix, OS targetOS) {
  final fileName = switch (targetOS) {
    OS.macOS || OS.iOS => 'libmaplibre-native-c.dylib',
    OS.windows => 'maplibre-native-c.dll',
    _ => 'libmaplibre-native-c.so',
  };
  final directories = targetOS == OS.windows
      ? const ['bin']
      : const ['lib', 'lib64'];
  for (final directory in directories) {
    final candidate = File.fromUri(prefix.resolve('$directory/$fileName'));
    if (candidate.existsSync()) {
      return candidate;
    }
  }
  throw FileSystemException(
    'Install prefix holds no MapLibre Native C library',
    prefix.toFilePath(),
  );
}

/// Lists runtime libraries in the install, leaving out its test graphics fixtures.
Iterable<File> _siblingLibraries(File library, OS targetOS) {
  final extension = switch (targetOS) {
    OS.macOS || OS.iOS => '.dylib',
    OS.windows => '.dll',
    _ => '.so',
  };
  final directories = [
    library.parent,
    if (targetOS == OS.windows)
      Directory.fromUri(library.parent.uri.resolve('../lib/')),
  ];
  return directories
      .where((directory) => directory.existsSync())
      .expand((directory) => directory.listSync())
      .whereType<File>()
      .where(
        (file) =>
            file.path != library.path &&
            file.path.endsWith(extension) &&
            !file.uri.pathSegments.last.contains('mln_test_graphics'),
      );
}

// Flutter treats declared assets as generated outputs and deletes stale ones.
// Keep those outputs separate from shared installs and downloaded artifacts.
Future<Uri> _bundleLibrary(File library, BuildInput input) async {
  final destination = input.outputDirectory.resolve(
    library.uri.pathSegments.last,
  );
  return (await library.copy(destination.toFilePath())).uri;
}
