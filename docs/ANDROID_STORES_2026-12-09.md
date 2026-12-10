# Android store submission — December 9, 2026

## Uptodown

EverNoise was submitted for review from the signed-in developer console.
The portal confirmed **App submitted successfully**. The app status changed from
Draft to **Pending revision**; its APK status is **Pending review**. This records
a completed submission, not an approved or public store listing.

- App ID: `1001003603`
- [Developer console](https://www.uptodown.dev/apps/1001003603/information)
- Publisher: Niemo Games
- Category: Apps → Multimedia → Audio
- Version: `1.0.0` (`1`)
- Package: `io.niemo.evernoise`
- Android 8.0+, ARM64 and x86-64
- Free, MIT licensed, no ads, purchases or subscriptions
- English description and release notes saved
- Three native Android screenshots uploaded: infinity, ribbons and spectrogram
- App icon, website, privacy, source, license and notices links saved
- App and file license settings saved separately

The uploaded file's SHA-256 matches the existing signed Android release:

```text
012850b57624989b412b7560c2628d09fc6e42fb20b0d8bff477070b3bff3dd3
```

The signed APK and app code were not changed for this submission. The store text
and asset paths are in [`distribution/store-listing.json`](../distribution/store-listing.json).
The three tracked screenshots match the uploaded files byte for byte.

Uptodown states that review can take a few days, depending on submission volume.
Check the portal for approval or requested changes. Add a public store link only
after its listing is available.

## Samsung Galaxy Store

Account setup is not complete, and no app was submitted. The linked Google
sign-in asks for an additional permission before it can continue. This account
step is pending; it does not affect the Uptodown submission.

## Existing Android distribution

The [signed APK release](https://github.com/niembro64/EverNoise/releases/tag/android-v1.0.0)
and [Android install page](https://niemo.io/evernoise/app/android.html) remain the
available distribution paths. The publisher-operated F-Droid repository is
separate from the central F-Droid catalog and from either store submission.
