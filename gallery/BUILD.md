# KDM Gallery

A rebranded build of [Fossify Gallery](https://github.com/FossifyOrg/Gallery) (GPLv3), a fast,
open-source Android photo and video gallery with no ads and no tracking.

| | |
|---|---|
| App name | KDM Gallery |
| Application ID | `com.kdm.media` |
| Version | 1.0.0 (versionCode 1) |
| Upstream | Fossify Gallery 1.14.3, commit `8be6657` |
| Licence | GPLv3 — see `LICENSE` |

## What was changed

**Identity**
- `APP_ID` in `gradle.properties` changed from `org.fossify.gallery` to `com.kdm.media`.
  This drives both `applicationId` and the R class `namespace`.
- Kotlin sources moved from `app/src/main/kotlin/org/fossify/gallery/` to
  `app/src/main/kotlin/com/kdm/media/`, with all package declarations, imports,
  manifest references and XML custom-view references rewritten (123 files).
- App label and launcher label: "KDM Gallery" (`res/values/donottranslate.xml`).
  English user-facing strings updated from "Fossify Gallery" to "KDM Gallery".

**Icon**
- `res/drawable/ic_launcher_background.xml` — deep violet `#2B1B5A`.
- `res/drawable/ic_launcher_foreground.xml` — two stacked photo cards with a
  sun-and-mountain motif, drawn as vectors (adaptive icon, works on API 26+).
- `res/drawable/ic_launcher_monochrome.xml` — themed-icon (Material You) layer.
- A 512×512 preview is in `graphics/kdm_icon_512.png`.

**Colours / theme / splash**
- The theme inherits from Fossify Commons; its palette is overridden in
  `res/values/colors.xml` with the KDM palette:
  `you_primary_color #6C3BF4`, `you_primary_dark_color #4A22B8`,
  `you_dialog_background_color #1C1330`.
- The splash screen uses the new icon and the KDM primary colour automatically,
  because Fossify's splash is built from the app icon plus the theme colours.

**About screen**
- `copyright`, `more_fossify_apps`, `all_fossify_apps`, `donate_to_fossify`,
  `donation_prompt` and `apply_to_all_apps` are overridden in
  `res/values/strings.xml` so the About screen shows KDM branding.

## What was deliberately left alone

- `org.fossify.commons` — the shared library keeps its own package, since it is a
  separate published artifact. Its package name is not visible to users.
- GPL notices, the `LICENSE` file, the upstream FAQ links and the source-code
  attribution. GPLv3 requires these to stay, and the app tells users where the
  source is.
- Feature code, permissions and behaviour: this is a rebrand, not a fork.

## Building

Requirements: JDK 17+, Android SDK with platform 36 and build-tools 36.0.0.

```bash
export JAVA_HOME=/path/to/jdk-17
export ANDROID_SDK_ROOT=/path/to/Android/Sdk
./build-apk.sh            # signed release APK
./build-apk.sh debug      # debug APK
```

The script writes `local.properties`, generates a local signing key on first run
(`app/kdm-release.jks`, password `kdmgallery` — change it for a real release) and
prints the APK path.

Or from Android Studio: open the project, let it sync, then
*Build → Generate Signed Bundle / APK*.

### Dependency note

Four dependencies are published only on JitPack, so `settings.gradle.kts` must keep
the `https://jitpack.io` repository:

- `org.fossify:commons:7.1.3`
- `org.fossify:gestureviews:e706487a14`
- `org.fossify:subsampling-scale-image-view:d705c3c4ad`
- `com.github.naveensingh:androidphotofilters:f2f3b444ea`

They are pulled automatically; nothing needs to be built by hand.

## Installing

```bash
adb install -r app/build/outputs/apk/foss/release/*.apk
```

`com.kdm.media` is a different application ID from Fossify Gallery, so KDM Gallery
installs alongside it and keeps its own settings, favourites and excluded folders.

## Status

The rebrand is complete in source. It has **not** been compiled into an APK yet —
see the delivery notes in the chat for why, and run `./build-apk.sh` to produce one.
