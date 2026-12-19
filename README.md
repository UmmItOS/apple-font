# get-sf-pro

Downloads Apple's SF Pro from Apple's own server, checks it against a pinned SHA-256, and installs it for the current user in `~/.local/share/fonts/SF-Pro`. No root is needed.

This repo holds no font files. The script fetches them at run time, the same way the AUR package `otf-apple-sf-pro` does. SF Pro is under Apple's font licence, which does not allow redistribution; read it at `https://developer.apple.com/fonts/`.

## Use

```sh
./get-sf-pro.sh
```

It needs `curl`, `p7zip` (`7z`), `sha256sum` and `fontconfig` (`fc-cache`, `fc-match`). On Arch: `sudo pacman -S --needed curl p7zip fontconfig`.

## When it stops with a checksum error

Apple replaced the disk image. Check the new file yourself, then put its new `sha256sum` into `SHA256` in the script.
