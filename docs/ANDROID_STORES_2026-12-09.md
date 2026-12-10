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

Samsung account sign-in is complete. Seller Portal registration reached Step 2,
Basic Information, after the terms step. The live form offers Corporate Business
and Sole Proprietorship under Corporate Seller.

Registration is waiting for the owner's confirmed legal seller type/name,
address and phone number. The form warns that seller contact information may be
displayed to store users. No seller registration or app submission was completed.
Do not copy account credentials, identity documents or private contact details
into this public repository.

Samsung requires commercial seller approval for free apps too. Business
verification is a separate step after registration. The account's country is
USA; Samsung warns that it cannot be changed within Seller Portal after signup.
See [Samsung's account requirements](https://developer.samsung.com/galaxy-store/prepare.html).

Draft store text and review notes are in
[`distribution/samsung-listing.json`](../distribution/samsung-listing.json).
The existing APK remains unchanged. Four new screenshots are still needed:
Samsung specifies 4–8 images with a maximum 2:1 aspect ratio; the current captures
are 1080×2400 (2.222:1). The existing 512×512 icon meets its documented size rule.
See [Samsung's metadata and image requirements](https://developer.samsung.com/galaxy-store/galaxy-store-developer-api/content-publish-api/reference.html).

A local `EverNoise Store Screenshots` emulator was prepared with the Pixel 3a XL
profile: Android 16 / API 36, 1080×2160, 400 dpi. The existing signed APK installed
successfully. Screenshot capture did not finish because desktop controls could
not reliably target the emulator window. No new screenshots are claimed ready.
Capture Med, High, Max and Settings before submission. The emulator is stopped.

## Existing Android distribution

The [signed APK release](https://github.com/niembro64/EverNoise/releases/tag/android-v1.0.0)
and [Android install page](https://niemo.io/evernoise/app/android.html) remain the
available distribution paths. The publisher-operated F-Droid repository is
separate from the central F-Droid catalog and from either store submission.
