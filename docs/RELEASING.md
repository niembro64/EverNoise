# Release operations

## Keys

Android APK updates must keep the same signing key. The F-Droid repository has a
separate signing key for its indexes. On the publisher's Mac, both live outside
Git under `~/.config/evernoise/`, with directory mode 0700 and files mode 0600.
`signing.json` names their keystore and password-file paths. Back up this directory
securely; losing a key breaks its update trust chain. Never put it in a release,
web build, GitHub secret without a deliberate decision, or repository commit.

The build accepts `EVERNOISE_KEYSTORE`, `EVERNOISE_STORE_PASSWORD`, and
`EVERNOISE_KEY_PASSWORD`; alias `evernoise`. For the existing private local setup:

```sh
export JAVA_HOME='/Applications/Android Studio.app/Contents/jbr/Contents/Home'
export ANDROID_HOME="$HOME/Library/Android/sdk"
python3 scripts/build-android-release.py
```

Verify with SDK `apksigner verify --verbose --print-certs` and `zipalign -c -P 16
-v 4`. Keep the artifact hash and source commit in release evidence. Increment
`versionCode` for every distributed Android update; versionName is user-facing.

## F-Droid-compatible repository

This is an official publisher-operated EverNoise repository that users add to
F-Droid. It is **not** an accepted listing in the central f-droid.org catalog.
See [F-Droid's own-repository documentation](https://f-droid.org/en/docs/Setup_an_F-Droid_App_Repo/).

```sh
python3 -m venv tools/distribution-venv
tools/distribution-venv/bin/pip install fdroidserver==2.4.6
python3 scripts/build-fdroid.py
```

The tool reads public metadata from `distribution/metadata/` and signed APKs, then
writes a private staging config plus public output under `artifacts/fdroid/`.
**Publish only `artifacts/fdroid/repo/`, never the staging parent or config.yml.**
The publisher's identity and signing fingerprint appear on the Android install
page. Repository and APK signatures are separate and both are verified.

For a new release update the metadata version, script APK filename, web download
links, and release notes. Keep prior signed packages if you want rollback entries.
Central F-Droid inclusion requires its separate submission/review process and
policy checks; MIT licensing alone does not guarantee acceptance. App development
used AI assistance and that is disclosed rather than hidden from any catalog.

## Alternative Android stores

Use `distribution/store-listing.json` for store text, public links, release details
and screenshot paths. Keep its version and APK hash aligned with the signed APK.
Reuse the existing signing key across stores so users can install updates.

For Uptodown, review both **Manage app licensing** and **Manage file licensing**.
The file license does not inherit the app license. Set both to Free and MIT, with
no ads, purchases or subscriptions, and include the source, license and notices
links. Upload at least three screenshots, select English as the file language,
and save the English release notes before submitting the full app for review.

An APK marked Pending review does not mean the app listing was submitted. Verify
the full-app submission confirmation and record the portal status separately from
public availability. See the [Android store submission record](ANDROID_STORES_2026-12-09.md).

For APKMirror, upload the signed release APK with its release notes and source
link. Check the result for each file. APKMirror's editors decide which new apps
to publish. See the [upload form](https://www.apkmirror.com/apk-upload/).

For Samsung, apply the overrides and review notes in
`distribution/samsung-listing.json` to the common store text. Its short description
limit is 40 UTF-8 bytes. Use the four 2:1 images in `distribution/samsung-screenshots/`
for release 1.0.0. Recapture screens that change in later releases. Keep
the existing signed APK and its package name. Seller registration, commercial
seller approval, app registration, review and publication are separate states.
See [Samsung's submission guide](https://developer.samsung.com/galaxy-store/launch.html).

## Web and hosting

Build WASM, run tests, and `node web/scripts/build.mjs`. The resulting `web/dist/`
is a static site; no server APIs are required. The production service worker
pre-caches versioned assets, then waits for older app tabs to close before updating,
so a deployment does not force-reload active audio. Localhost does not register it.

The primary app is https://niemo.io/evernoise/app/.
`python3 scripts/publish-niemo.py` stages only the web build and signed public
F-Droid output, uploads into a new public release, verifies hashes, checks all
unrelated existing public files, then atomically switches the public symlink.
The previous release remains available for rollback. It does not publish private
notes or replace the existing EverNoise support/privacy pages.

The optional `gh-pages` branch contains deployable web files plus `fdroid/repo/`, with no
build tools, private configuration, or test harness. GitHub Pages serves that
branch's root. The source `main` branch retains buildable code and full history.
`python3 scripts/publish-pages.py` stages only the public output, excludes private
configuration and status logs, and pushes a normal commit to `gh-pages`.

Publishing a Pages commit and a GitHub Release are distinct operations; check the
live site and downloaded APK hash after both complete.

## Apple

Use `apple/project.yml` and existing Apple release records. This migration changes
source paths and adds portable platform guards; it does not change the Apple app's
version or require resubmitting its current App Store release. Re-run XcodeGen
from `apple/` after project edits. Root Swift package tests use `swift test`.

GitHub Pages and Releases returned server errors during the November 25 launch
outage. Releases subsequently recovered and Android 1.0.0 was published. The
primary niemo.io deployment is independent of GitHub Pages; a pushed Pages branch
alone does not prove that its optional mirror is live.
