# Hockey Data Enhancer

A browser extension that enhances Altius hockey match pages by displaying additional match information already embedded within the webpage.

## Features

- **Card Reasons** – Displays the reasons for cards in the existing Cards table.
- **Match Clocks** – Displays period-specific clock timestamps for match events.
- **Video Referrals** – Adds a dedicated Referrals tab displaying referral outcomes and associated umpires.
- **Match Events** – Adds a dedicated Events tab displaying detailed match events and timestamps.

## Supported Websites

Altius match pages hosted on the following domains:

- `*.altiusrt.com`
- `*.altius.live`
- `tms.fih.ch`

## Supported Browsers

| Browser | Platforms |
| --- | --- |
| Google Chrome | Desktop |
| Mozilla Firefox | Desktop and Android |
| Safari (via Userscripts) | iOS, iPadOS and macOS |

## Installation

Download the appropriate extension file from the [latest release](https://github.com/JackMa222/hockey-data-enhancer/releases/latest).

### Google Chrome

1. Download and extract `hockey-data-enhancer.zip`.
2. Navigate to `chrome://extensions`.
3. Enable **Developer mode**.
4. Select **Load unpacked**.
5. Select the extracted extension folder.

### Firefox Desktop

1. Download `hockey-data-enhancer.xpi`.
2. Navigate to `about:addons`.
3. Click the settings cog and select **Install Add-on From File**.
4. Select the downloaded XPI file.
5. Confirm the installation.

### Firefox Android

1. Download `hockey-data-enhancer.xpi`.
2. Open Firefox and navigate to **Settings > About Firefox**.
3. Tap the Firefox logo five times to enable additional settings.
4. Return to Settings and select **Install Extension from File**.
5. Select the downloaded XPI file.
6. Confirm the installation.

### Safari (iOS, iPadOS and macOS)

Safari support is provided through the free, open-source Userscripts extension.

1. Install [Userscripts](https://apps.apple.com/app/userscripts/id1463298887) from the App Store.
2. Open Userscripts and configure its script storage directory.
3. Enable the Userscripts extension in Safari settings.
4. Grant Userscripts permission to access the supported websites.
5. Download `hockey-data-enhancer.user.js` from the latest release.
6. Save the file into the Userscripts storage directory.
7. Open the Userscripts extension menu in Safari and ensure the script is enabled.

## Updates

- **Firefox:** Automatic updates are provided through the extension's update manifest.
- **Chrome:** Download newer versions from GitHub Releases and reload the unpacked extension.
- **Safari:** Download and replace the existing userscript with the latest version.

## Development

All browser distributions share the same source code.

To generate the extension ZIP and userscript, run the PowerShell build script from the repository root:

```powershell
.\build.ps1
```

Generated distribution files are saved in the `dist/` directory.

Firefox packages must be signed by Mozilla before permanent installation.

## Privacy

The extension processes existing webpage data locally within the browser. No information is collected or transmitted to external servers by the extension.

## Feedback and Issues

If you encounter any issues or have suggestions for improvements, please submit an [issue on GitHub](https://github.com/JackMa222/hockey-data-enhancer/issues).

## Disclaimer

This is an independent browser extension and is not affiliated with or endorsed by Altius or the International Hockey Federation (FIH).