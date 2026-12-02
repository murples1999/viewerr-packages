# Viewerr Linux packages

## Install Viewerr without a setup script

Download the package for your 64-bit Intel or AMD Linux distribution from the [latest Viewerr release](https://github.com/murples1999/viewerr-packages/releases/latest). Open a terminal in the download folder and replace `<filename>` with the actual name.

| Distribution | Install the downloaded package |
| --- | --- |
| Arch Linux and Omarchy | `sudo pacman -U ./<filename>.pkg.tar.zst` |
| Debian, Ubuntu and Linux Mint | `sudo apt install ./<filename>.deb` |
| Fedora | `sudo dnf install ./<filename>.rpm` |
| openSUSE Tumbleweed | `sudo zypper install ./<filename>.rpm` |

These commands install Viewerr and any required dependencies; they do not request a full system update. On Arch, download the matching `.sig` beside the package and check the Viewerr signing key before trusting it. Do not turn off signature checking. Viewerr's [published signing key](viewerr.asc) has fingerprint `91A5 F462 9F6D D80E A865 1AC4 6778 95FC 5453 CBEB`.

After installing, open **Viewerr** from your applications menu. In your household, open the profile menu and choose **Desktop App** for sign-in and home server instructions.

## Optional: subscribe to package updates

A direct package install does not add an update repository. Viewerr also publishes a signed update feed for [Arch](https://github.com/murples1999/viewerr-packages/releases/latest/download/viewerr.db), [APT](viewerr.sources), and [RPM](viewerr.repo). Viewerr is not in Arch's official repositories. The optional [repository setup script](install-viewerr.sh) runs a full system upgrade on Arch; you do not need it for a direct package install.
