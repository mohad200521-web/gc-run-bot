
name: Build SERVER VPN APK

on:
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Check source code
        run: |
          echo "CURRENT BRANCH:"
          git branch --show-current
          echo "CURRENT COMMIT:"
          git rev-parse --short HEAD
          echo "MAIN DART FIRST LINES:"
          sed -n '1,15p' lib/main.dart
          if grep -q "material_ui" lib/main.dart; then
            echo "ERROR: OLD CODE FOUND"
            exit 1
          fi

      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          channel: stable

      - name: Build APK
        run: |
          flutter pub get
          flutter build apk --release

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: SERVER-VPN-APK
          path: build/app/outputs/flutter-apk/app-release.apk
