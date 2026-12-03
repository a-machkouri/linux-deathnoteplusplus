![DeathNote++ Linux ARM64 Preview with our notebook penguin](banner.png)

# DeathNote++ for Linux

DeathNote++ is a desktop text and code editor with a notebook-inspired interface. Edit source files, keep Markdown notes, and move between documents without losing your place. Open tabs and unsaved drafts are recovered locally when the app relaunches.

**Debian 12 ARM64 preview** · [Download `.deb`](https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest/download/deathnote-plus-plus-linux-arm64.deb) · [Release notes](https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest)

## 📝 Editor features

| Feature | What you can do |
| --- | --- |
| **Split View** | Open files or folders and edit documents side by side. |
| **Markdown** | Read Markdown, link notes, and add emoji. |
| **Code editing** | Use syntax highlighting and formatting for HTML, CSS, JavaScript, TypeScript, JSON, PHP, and Python. |
| **Git and history** | Compare a file with its last committed version and recover edits through Local History. |

## 📦 Install or update on Debian ARM64

The preview was tested on **Debian 12 ARM64** in a desktop VM. It needs an ARM64 desktop session and WebKitGTK 4.1 version 2.40 or newer. APT installs dependencies from your configured repositories.

Paste this block into your Debian terminal. It downloads the latest `.deb`, checks its SHA-256 checksum, and installs or updates the editor.

```bash
(
  set -eu
  if [ "$(dpkg --print-architecture)" != arm64 ]; then
    printf '%s\n' 'This preview requires Debian ARM64.' >&2
    exit 1
  fi
  command -v curl >/dev/null || sudo apt install curl

  release='https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest/download'
  download_dir=$(mktemp -d)
  trap 'rm -rf -- "$download_dir"' EXIT
  chmod 755 "$download_dir"
  cd "$download_dir"

  curl --fail --silent --show-error --location --remote-name \
    "$release/deathnote-plus-plus-linux-arm64.deb"
  curl --fail --silent --show-error --location --remote-name \
    "$release/SHA256SUMS"
  sha256sum --check SHA256SUMS
  sudo apt install ./deathnote-plus-plus-linux-arm64.deb
)
```

## ⌨️ Open the editor

Choose **DeathNote++** from your desktop’s application menu or run `deathnote-plus-plus`. You can also open a file directly from the terminal.

```bash
deathnote-plus-plus notes.md
```

Use **Ctrl+S** to save. To compare a file with its last committed version, open a Git project folder, click the branch name in the footer, and select a changed file.

## 🧹 Uninstall

```bash
sudo apt remove deathnote-plus-plus
```

Session data uses `$XDG_STATE_HOME/deathnote-plus-plus`, or `~/.local/state/deathnote-plus-plus` by default.

## 🧪 Preview scope

This release targets Debian ARM64. The integrated terminal, debugger, HostLink, and PDF export are still pending for Linux.
