# Viewerr Linux packages

Install Viewerr Desktop on a 64-bit Intel or AMD Linux computer by running this command in a terminal.

```sh
curl -fLO https://raw.githubusercontent.com/murples1999/viewerr-packages/main/install-viewerr.sh && bash install-viewerr.sh
```

The installer detects your package manager and enables the signed update feed. In your household, open the profile menu and choose **Desktop App** for distribution-specific setup, sign-in and home download server instructions.

| Distribution | After enabling the Viewerr repository |
| --- | --- |
| Arch Linux and Omarchy | `sudo pacman -Syu viewerr-desktop` |
| Debian, Ubuntu and Linux Mint | `sudo apt update && sudo apt install viewerr-desktop` |
| Fedora | `sudo dnf install viewerr-desktop` |
| openSUSE Tumbleweed | `sudo zypper refresh viewerr && sudo zypper install viewerr-desktop` |

The signed packages are distributed by Viewerr. The repository signing key fingerprint is `91A5 F462 9F6D D80E A865 1AC4 6778 95FC 5453 CBEB`.

[Signing key](viewerr.asc) · [APT source](viewerr.sources) · [RPM repository](viewerr.repo) · [Download release files](https://github.com/murples1999/viewerr-packages/releases/latest)
