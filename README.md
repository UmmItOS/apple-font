# get-sf-pro

Downloads Apple's SF Pro from Apple's own server, checks it against a pinned SHA-256, and installs it for the current user in `~/.local/share/fonts/SF-Pro` (`$XDG_DATA_HOME/fonts/SF-Pro` when that is set). No root is needed.

This repo holds no font files. The script fetches them at run time, the same way the AUR package `otf-apple-sf-pro` does. SF Pro is under Apple's font licence, which does not allow redistribution; read it at `https://developer.apple.com/fonts/`.

## Use

```sh
./get-sf-pro.sh
```

It needs `curl`, `7zip` (`7z`), `sha256sum` and `fontconfig` (`fc-cache`, `fc-match`). On Arch: `sudo pacman -S --needed curl 7zip fontconfig`. Arch's old `p7zip` package was replaced by `7zip`.

Running it again replaces the `SF-Pro` folder, so a font you put there by hand is removed.

## When it stops with a checksum error

Apple replaced the disk image. Check the new file yourself, then put its new `sha256sum` into `SHA256` in the script.
