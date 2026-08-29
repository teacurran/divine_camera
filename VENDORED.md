# NOTICE — fork provenance and modifications

`divine_camera` is a fork of **divinevideo/divine-mobile**.

- Upstream: https://github.com/divinevideo/divine-mobile
- Upstream path: `mobile/packages/divine_camera`
- Upstream revision: `46e6b886b683b41ee6d24fc1db5c8224ddb6aad4`
- License: **Mozilla Public License, v. 2.0** (see `LICENSE`, copied verbatim
  from the upstream repository root — upstream keeps one license file for the
  whole repository rather than one per package).

Copyright and authorship of the original work are retained by the upstream
authors: **Divine <dev@divine.video>** (https://divine.video). This fork does
not claim authorship of the upstream code; it only adds the modifications
listed below.

## What this package is

The recorder behind divine-mobile's 6-second loop mode. It produces that exact
encode — `AVAssetWriter` with an explicit `AVVideoAverageBitRateKey` and H.264
High profile on iOS/macOS, and CameraX with an explicit bitrate table on
Android — which is not reachable through the standard `camera` plugin's
resolution presets.

## MPL-2.0 boundary

The MPL is **file-level** copyleft. Every file in this repository is Covered
Software: it stays MPL, any modification to it stays MPL, and its Source Code
Form must be made available to anyone who receives a binary built from it. An
application that merely depends on this package is a Larger Work under §3.3 and
is unaffected, provided this package's own source remains available.

## Modifications from upstream

Listed here because MPL §3.3 requires modifications to be identifiable. The
first three predate this fork (they were made when the package was first
vendored); the last two are new in this standalone fork.

1. `pubspec.yaml` — removed `resolution: workspace`. Upstream builds inside a
   pub workspace; this standalone package does not, and the key makes
   resolution fail outside one.
2. `test/` — removed. The suite depends on upstream's workspace and on
   `very_good_analysis`; it is not part of the shipped artifact.
3. `analysis_options.yaml` — removed. It only pulled in `very_good_analysis`,
   a dev-time lint config that is not a dependency here, and its unresolvable
   include broke `flutter analyze`.
4. **Inlined the logger to remove an external dependency.** Upstream logs
   through a `unified_logger` package whose real implementation pulls in the
   project's `models` package (a large set of Nostr types) for two enums. This
   fork replaces that dependency with an in-tree file, `lib/src/log.dart`,
   providing the identical `Log` / `LogCategory` API and forwarding to
   `dart:developer`. The `unified_logger` entry was removed from
   `pubspec.yaml` and the import in `lib/divine_camera_method_channel.dart` was
   repointed at `package:divine_camera/src/log.dart` (its call sites are
   unchanged). Because `lib/src/log.dart` now lives inside this package, it is
   itself Covered Software under the MPL. The result is a package with **no
   path or workspace dependencies** that resolves standalone.
5. **Added Swift Package Manager support for iOS and macOS**, alongside the
   existing CocoaPods podspecs (both build systems coexist). Following Flutter's
   current SPM-plugin layout:
   - added `ios/divine_camera/Package.swift` and
     `macos/divine_camera/Package.swift`;
   - relocated the native Swift sources and `PrivacyInfo.xcprivacy` from
     `ios/Classes` + `ios/Resources` (and the macOS equivalents) into
     `ios/divine_camera/Sources/divine_camera/` (and the macOS equivalent),
     which is the shared source location both SPM and CocoaPods now reference;
   - updated `source_files` and `resource_bundles` in both `.podspec` files to
     the new paths;
   - dropped the obsolete `EXCLUDED_ARCHS[i386]` simulator exclusion from the
     iOS podspec (no i386 simulator has existed since Xcode 12).

   No change was made to the native encode path itself — the recorder behavior
   is byte-identical to upstream, which is the entire point of the fork.

## Re-syncing with upstream

Diff against the upstream revision above and re-apply the modifications listed
here.
