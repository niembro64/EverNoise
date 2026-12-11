# Android store submissions, December 9–10, 2026

This entry covers version 1.0.0. The [December 10 release](RELEASE_2026-12-10.md)
records version 1.1.0 and its store review status.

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

On December 10, the [version dashboard](https://www.uptodown.dev/apps/1001003603/files)
still showed **Pending revision** for the listing and **Pending review** for
version 1.0.0 (1). The publication date was blank.

## APKMirror

On December 10, APKMirror showed a success check beside the signed
`EverNoise-1.0.0.apk` and confirmed the upload. The submission included the
release notes and links to the developer's GitHub release and Android install
page. The file matches the SHA-256 above. APKMirror's editors decide whether to
publish a new app. See the [upload form](https://www.apkmirror.com/apk-upload/)
and [editorial policy](https://www.apkmirror.com/faq/).

## OpenAPK

OpenAPK acknowledged the EverNoise submission on December 10 and said its team
would review it. [Submission form](https://www.openapk.net/submitapp).

## Samsung Galaxy Store

Samsung account sign-in is complete. Seller Portal registration reached Step 2,
Basic Information, after the terms step. The live form offers Corporate Business
and Sole Proprietorship under Corporate Seller.

The US registration form requires business details and warns that seller contact
information may appear on the store listing. Samsung also requires commercial
seller approval for free apps. Publication is on hold at registration. No app was
submitted. See [Samsung's account requirements](https://developer.samsung.com/galaxy-store/prepare.html).

Keep account credentials, identity documents and private contact details outside
this public repository.

On December 10, four gallery images were captured from the signed 1.0.0 (1)
release on an Android 16 emulator at 1080×2160 and 400 dpi. They show the Med
infinity, High ribbons, Max spectrogram and Settings. Each PNG has a 2:1 aspect
ratio. The 512×512 icon meets Samsung's size rule. The listing text, review notes
and paths to the four images are in the [Samsung listing](../distribution/samsung-listing.json).
See [Samsung's image requirements](https://developer.samsung.com/galaxy-store/galaxy-store-developer-api/content-publish-api/reference.html).

## Existing Android distribution

The [signed APK release](https://github.com/niembro64/EverNoise/releases/tag/android-v1.0.0)
and [Android install page](https://niemo.io/evernoise/app/android.html) are public.
The install page also links to the publisher's F-Droid repository. The central
F-Droid catalog has its own review process.
