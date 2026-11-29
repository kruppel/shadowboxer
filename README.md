![empty ring](./images/cover.jpg)

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/kruppel/shadowboxer/main/install | bash
```

Installs Homebrew if needed, clones this repository to `~/.shadowboxer`,
installs the `Brewfile` and links the dotfiles with `./setup`. Works the same
on macOS and Linux, and is safe to rerun. After pulling changes, `./setup`
alone relinks the dotfiles.
