#!/usr/bin/env bash
# MT-APPS-SHIP (Ke 2026-12-23 11:02Z「全部上线」): publish desktop v1.2.0 and Android 1.1.0 to opensego/aqe-apps Releases.
# Run on Ke's Mac (gh signed in as opensego). Read-only for everything except creating the two releases.
set -euo pipefail
W=$(mktemp -d); cd "$W"
git clone -q --depth 1 -b claude/project-thread-6ym7ps https://github.com/opensego/aqe-apps.git s
cd s/stage
cat v1.2.0/AQE_1.2.0_amd64.AppImage.part0* > v1.2.0/AQE_1.2.0_amd64.AppImage && rm v1.2.0/AQE_1.2.0_amd64.AppImage.part0*
(cd v1.2.0 && shasum -a 256 -c SHA256SUMS)
(cd android-v1.1.0 && shasum -a 256 -c SHA256SUMS)
gh release create v1.2.0 -R opensego/aqe-apps --target main --title "AQE 1.2.0" --notes-file notes-desktop.md --latest v1.2.0/*
gh release create android-v1.1.0 -R opensego/aqe-apps --target main --title "AQE Android 1.1.0" --notes-file notes-android.md --latest=false android-v1.1.0/*
gh release view v1.2.0 -R opensego/aqe-apps --json assets --jq '.assets[]|[.name,.size]|@tsv'
gh release view android-v1.1.0 -R opensego/aqe-apps --json assets --jq '.assets[]|[.name,.size]|@tsv'
echo "PUBLISHED OK"; rm -rf "$W"
