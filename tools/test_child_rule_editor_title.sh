#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
temporary="$(mktemp -d /tmp/calstitch-child-title-test.XXXXXX)"
trap 'rm -rf "$temporary"' EXIT
sed -n '/^enum RelativePosition:/,/^}/p' CalStitch/CalStitchApp.swift > "$temporary/RelativePosition.swift"
app="$temporary/Test.app/Contents"
mkdir -p "$app/MacOS" "$app/Resources/zh-Hant.lproj"
cat > "$app/Info.plist" <<'PLIST'
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>titles</string>
<key>CFBundleIdentifier</key><string>org.peiyu66.CalStitch.DevTests</string>
<key>CFBundleDevelopmentRegion</key><string>zh-Hant</string>
</dict></plist>
PLIST
sources=("$temporary/RelativePosition.swift" CalStitch/L10n.swift Tests/ChildRuleEditorTitleTests.swift)
swiftc -module-cache-path "$temporary/modules" "${sources[@]}" -o "$app/MacOS/titles"
"$app/MacOS/titles"
swiftc -D FORCE_ENGLISH_PREVIEW -module-cache-path "$temporary/modules" "${sources[@]}" -o "$app/MacOS/titles"
"$app/MacOS/titles"
