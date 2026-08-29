# divine_camera

A Flutter camera plugin for recording short video with an **explicit encode
bitrate**. It is the recorder behind divine-mobile's 6-second loop format:

- **iOS / macOS** — `AVAssetWriter` with an explicit `AVVideoAverageBitRateKey`
  and H.264 High profile.
- **Android** — CameraX with an explicit bitrate table.

That exact encode is not reachable through the standard `camera` plugin, whose
recording is driven by resolution presets rather than an explicit bitrate. This
plugin also provides preview, front/back lens switching, flash and screen-flash,
focus/exposure/zoom control, photo capture, audio-device selection, and
volume-key / remote record triggers.

## Fork

This is a fork of [**divinevideo/divine-mobile**](https://github.com/divinevideo/divine-mobile)
(revision `46e6b886b683b41ee6d24fc1db5c8224ddb6aad4`), licensed under the
**Mozilla Public License, v. 2.0** (see `LICENSE`). Original work is by Divine
(<dev@divine.video>, https://divine.video).

The fork adds two things over upstream and otherwise leaves the encode path
byte-identical:

- **Swift Package Manager support** for iOS and macOS, coexisting with the
  existing CocoaPods podspecs — the plugin works whether or not an app has
  migrated to SPM.
- **No external dependencies** — upstream's `unified_logger` dependency has been
  inlined, so the package resolves standalone with no path or workspace
  dependencies.

See [`VENDORED.md`](VENDORED.md) for the full provenance and the complete list
of modifications from upstream (required by MPL §3.3).

## Platforms

| Platform | Min version | Native implementation |
|----------|-------------|-----------------------|
| iOS      | 13.0        | AVFoundation / AVAssetWriter |
| macOS    | 10.14       | AVFoundation / AVAssetWriter |
| Android  | see `android/build.gradle` | CameraX |

## Using it

Add it as a git dependency in your app's `pubspec.yaml`:

```yaml
dependencies:
  divine_camera:
    git:
      url: https://github.com/teacurran/divine_camera.git
      ref: main
```

Then `flutter pub get`.

### Swift Package Manager

If your app uses Flutter's Swift Package Manager integration, no extra steps are
needed — Flutter discovers the `Package.swift` under `ios/divine_camera/` and
`macos/divine_camera/` automatically. Apps still on CocoaPods continue to use
the `.podspec` files. Both reference the same native sources under
`<platform>/divine_camera/Sources/divine_camera/`.

## License

Mozilla Public License, v. 2.0. If you distribute a binary built from this
package, you must make this package's Source Code Form available to the
recipients, per the MPL.
