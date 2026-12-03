![DeathNote++ Linux ARM64 Preview with our notebook penguin](assets/banner.png)

# DeathNote++ for Linux

DeathNote++ is a desktop text and code editor with a notebook-inspired interface. Edit source files, keep Markdown notes, and move between documents without losing your place. Open tabs and unsaved drafts are recovered locally when the app relaunches.

<p align="center"><strong>Version 1.66.23</strong> · Debian 12 ARM64 Preview · <a href="https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest">Release notes</a></p>

<p align="center"><a href="https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest/download/deathnote-plus-plus-linux-arm64.deb"><img src="assets/download-button.png" alt="Download the DeathNote++ ARM64 Debian package" width="260"></a></p>

## <img src="assets/icon-notebook.png" alt="" width="20" height="20"> Editor features

| Feature | What you can do |
| --- | --- |
| **Split View** | Open files or folders and edit documents side by side. |
| **Markdown** | Read Markdown, link notes, and add emoji. |
| **Code editing** | Use syntax highlighting and formatting for HTML, CSS, JavaScript, TypeScript, JSON, PHP, and Python. |
| **Git and history** | Compare a file with its last committed version and recover edits through Local History. |

## <img src="assets/icon-terminal.png" alt="" width="20" height="20"> Install or update on Debian ARM64

The preview was tested on **Debian 12 ARM64** in a desktop VM. It needs an ARM64 desktop session and WebKitGTK 4.1 version 2.40 or newer. APT installs dependencies from your configured repositories.

Run this command in your Debian terminal. The installer checks the architecture, verifies the latest package against its published SHA-256 checksum, and installs it with APT.

```sh
curl -fsSL https://raw.githubusercontent.com/a-machkouri/linux-deathnoteplusplus/main/install.sh -o install-deathnote.sh && sh install-deathnote.sh
```

### Install from the downloaded file

Save the `.deb` and its `SHA256SUMS` file in the same folder, then run these commands from that folder. [Download the checksum](https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest/download/SHA256SUMS)

```sh
sha256sum --check SHA256SUMS && sudo apt install ./deathnote-plus-plus-linux-arm64.deb
```

## Open the editor

Choose **DeathNote++** from your desktop’s application menu or run `deathnote-plus-plus`. You can also open a file directly from the terminal.

```bash
deathnote-plus-plus notes.md
```

Use **Ctrl+S** to save.

## <img src="assets/icon-git.png" alt="" width="20" height="20"> Compare Git changes

Open a Git project folder, click the branch name in the footer, and select a changed file to compare it with the last commit.

## 🧹 Uninstall

```bash
sudo apt remove deathnote-plus-plus
```

Session data uses `$XDG_STATE_HOME/deathnote-plus-plus`, or `~/.local/state/deathnote-plus-plus` by default.

## 🧪 Preview scope

This release targets Debian ARM64. The integrated terminal, debugger, HostLink, and PDF export are still pending for Linux.

---

<p align="center"><strong>Created by A&amp;M Coding</strong> · <a href="https://www.machkouri.com">www.machkouri.com</a></p>
