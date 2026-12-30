![X4D Magisk](docs/banner.png)

# X4D Magisk

A game booster and phone toolkit for Android 8.0 and newer, by X4D DEVS. Version 5.0.0 (code 76), package `com.x4d.magisk`.

## Features

- **Game Boost:** performance game mode, top refresh rate and background app limits.
- **Stats overlay:** FPS, refresh rate, temperature, watts and RAM.
- **Cleaner:** RAM, app caches, temporary files and old installers.
- **Ad blocker:** uses Android Private DNS with a blocklist you choose.
- **Scripts and modules:** run your own `.sh` scripts. Modules need root.
- **Watchdog:** watches your game list and can come back after a restart.
- **Lowkey:** temporarily uninstalls the app while keeping its data.
- **Themes, widgets and Quick Settings tiles.**

Some features depend on the phone, the Android version and the access available.

## Install

1. Get the APK from this repository's Releases page, if one has been published, or build it (below).
2. Open it on your phone and allow "Install unknown apps" when asked.
3. Open X4D Magisk and grant the permissions on the Home screen.

## Give it shell access (pick one)

- **Shizuku:** start Shizuku (Wireless debugging works without root), then allow X4D Magisk.
- **Local ADB:** turn on Wireless debugging, tap *Pair local ADB* and enter the pairing code.
- **Root:** allow X4D Magisk in your root manager.

## Source layout

| Folder | Contents |
| --- | --- |
| `app/` | Buildable apktool project: smali, resources, manifest, assets, native libraries |
| `java/` | Java recovered with jadx, for reading only. It may not compile |
| `docs/` | README images |

This source was **recovered from the release APK** by decompiling it. It is not the original project, so comments and some names are missing. Make code changes in `app/`.

## Build

You need JDK 17, [apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases) and the Android SDK build-tools (`zipalign`, `apksigner`).

```sh
apktool b app -o unsigned.apk
zipalign -f -p 4 unsigned.apk aligned.apk
apksigner sign --ks your.keystore --out X4D-Magisk.apk aligned.apk
apksigner verify X4D-Magisk.apk
```

To create a key:

```sh
keytool -genkeypair -keystore your.keystore -alias mykey -keyalg RSA -keysize 2048 -validity 10000
```

An update only installs over an existing copy if it is signed with the same key. Never commit your keystore.

## Publish to GitHub (Windows)

1. Install [Git for Windows](https://git-scm.com/download/win).
2. Create a [personal access token](https://github.com/settings/tokens) (classic) with the `repo` scope.
3. Double-click `push.bat` and answer the prompts.

The token is typed hidden and is not saved by the script.

## Third-party components

This app includes parts from other projects, under their own licenses: [Shizuku / rish](https://github.com/RikkaApps/Shizuku), [Shizuku API](https://github.com/RikkaApps/Shizuku-API) and the [Android `adb` tool](https://android.googlesource.com/platform/packages/modules/adb/). Keep their notices when you redistribute.

X4D Magisk is not affiliated with the Magisk project.

## License

No license has been chosen yet, so all rights are reserved by the author for their own code.
