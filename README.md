# dotfiles

bash, nvim, wezterm, vscode. Managed with GNU Stow:

```
./stow.bash
```

VS Code extensions: `xargs -n1 code --install-extension < vscode-extensions.txt`

On Windows, run from Git Bash with Developer Mode on and `export MSYS=winsymlinks:nativestrict` so stow makes real symlinks.
