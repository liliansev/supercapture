[Français](README.md) · **English**

# SuperCapture

Capture a region, a window or a scrolling page. Add arrows, a magnifier, a background or a border, then drag the result into a message. SuperCapture runs locally, including text recognition. The interface is in French.

**[Download SuperCapture for Mac](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg)** · [All releases](https://github.com/liliansev/supercapture/releases)

![SuperCapture showing an annotated screenshot on a gradient background](docs/images/editeur.png)

## Install

Requires **macOS 26 or later** on Apple silicon or Intel. Choose one method. Whichever you choose, you then have 7 days to [activate the app](#activate) in one click, even at €0.

### Finder

**Déclic is now SuperCapture.** If you installed Déclic with Finder, quit it and move only `Déclic.app` from Applications to the Trash. Your library, settings and export folder stay in place. New installations default to `Pictures/SuperCapture`.

Open [SuperCapture.dmg](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg), drag **SuperCapture** to **Applications**, eject the disk and launch the app from Applications. The [ZIP archive](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.zip) contains the same app.

### Homebrew

```bash
brew tap liliansev/supercapture https://github.com/liliansev/supercapture
brew install --cask liliansev/supercapture/supercapture
```

Open SuperCapture from Applications.

### Terminal

The [installer](scripts/download.sh) downloads the disk image, checks its SHA-256 digest, verifies the app’s local signature, copies the app into Applications and opens it.

```bash
curl -fsSL https://raw.githubusercontent.com/liliansev/supercapture/main/scripts/download.sh | /bin/bash
```

### First launch

SuperCapture has an ad hoc signature and has not been notarized by Apple. macOS may block the first launch, including after installation with Homebrew.

1. If macOS says Apple cannot verify the app, click **Done**.
2. Check the [official release](https://github.com/liliansev/supercapture/releases/latest). Compare `shasum -a 256 ~/Downloads/SuperCapture.dmg` with [SuperCapture.dmg.sha256](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg.sha256) for that release. For the ZIP, use the corresponding [ZIP checksum](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.zip.sha256).
3. Only if you trust the download, open **System Settings → Privacy & Security → Security**, click **Open Anyway** next to SuperCapture and confirm. [Apple’s guide](https://support.apple.com/en-us/102445)

Stop if the checksum differs or if macOS reports damage or malware.

## Activate

Everything works for 7 days. To keep taking screenshots after that, activate SuperCapture.

1. Click **Activer SuperCapture** (Activate SuperCapture) in SuperCapture. Your browser opens [liliancode.fr](https://liliancode.fr/supercapture), in French.
2. If you already chose your price there, that is all. Otherwise choose it, €0 included. The email address is optional.
3. SuperCapture opens, activated. If the browser does not open it, copy the key from the page and paste it in the **Activer SuperCapture** window, which stays open. To get it back, click **J’ai déjà une clé…** (I already have a key) in the library or under **Réglages → Général**.

A key works on one Mac and never expires. On another Mac, do it again: €0 is possible there too. The site receives a code computed from the identifier of your Mac, not the identifier itself, and keeps neither the code nor the key. The app checks the key offline and has no network access.

After 7 days without activation, SuperCapture takes no new screenshots. You can still open, search, annotate, copy, export and delete everything in your library.

## Take your first screenshot

Press **Option + Shift + 4**, then **Z**. When prompted, allow SuperCapture under **System Settings → Privacy & Security → Screen & System Audio Recording**. Quit and reopen SuperCapture. Repeat the shortcut, drag a rectangle and release. Hover over the thumbnail in the lower-left corner to copy, save or edit the screenshot. It has no background until you add one in the editor.

| In the capture menu | Action |
| --- | --- |
| Z / F / E | Capture a region, a window or the entire screen |
| D | Select a scrolling area, then scroll down slowly |
| T | Copy text from a region |
| P then Z | Copy a region without adding it to the library |
| R | Capture the last region again |

Use **Masque opaque** to cover sensitive details and check the exported result. The library keeps the unmasked original for editing. By default, SuperCapture keeps the last 100 captures and moves older ones to the Trash. Save a separate copy with **Command + S** to keep it. See the [illustrated French guide](README.md#utiliser) for all shortcuts.

## Update or uninstall

Quit the app first. With Homebrew, run `brew update` followed by `brew upgrade --cask liliansev/supercapture/supercapture`. Otherwise replace the app in Applications or rerun the installer. macOS may ask you to grant screen access again.

If you installed Déclic with Homebrew, run `brew update` first. If Homebrew asks you to trust the new name, check [the cask](Casks/supercapture.rb) before running `brew trust --cask liliansev/supercapture/supercapture`. If `brew list --cask` still shows the old name, run `brew migrate --cask liliansev/supercapture/declic`. Then run the upgrade command above.

To uninstall, run `brew uninstall --cask liliansev/supercapture/supercapture` or move a manually installed app to the Trash. Both methods leave your [local library](README.md#désinstaller) and exported files in place.

## License

Available under [PolyForm Noncommercial 1.0.0 or PolyForm Internal Use 1.0.0](LICENSE.md), at your option. You can use SuperCapture for free, personally or within your company. Selling the app, a modified version or a product that contains it is not allowed. [Report an issue](https://github.com/liliansev/supercapture/issues).
