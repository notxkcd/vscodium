**My personal quick-note – VSCodium dotfiles (for my eyes only)**

```
Repo location : ~/dotfiles/vscodium
Real config   : auto-detected (VSCodium / Code-OSS / Flatpak)
Git remote    : git@github.com:shahidcodes/vscodium-settings.git
Script        : ~/dotfiles/vscodium/sync-vscodium.sh
```

**One-time setup I already did**
```bash
mkdir -p ~/dotfiles/vscodium
cd ~/dotfiles/vscodium
git init -b main
git remote add origin git@github.com:shahidcodes/vscodium-settings.git
# pasted the script, chmod +x, edited GITHUB_REPO line
./sync-vscodium.sh   # first push
```

**Daily use – just run this anytime**
```bash
~/dotfiles/vscodium/sync-vscodium.sh
```
(or it runs every hour from cron already)

**On a fresh machine – how I restore in < 60 seconds**
```bash
# 1. clone
git clone git@github.com:shahidcodes/vscodium-settings.git ~/dotfiles/vscodium

# 2. bring settings/snippet/keybindings back
~/dotfiles/vscodium/sync-vscodium.sh

# 3. reinstall all extensions
xargs -n1 codium --install-extension < ~/dotfiles/vscodium/extensions-list.txt
```

**Flatpak note**
If I ever install VSCodium from Flatpak, the script already handles it (looks in ~/.var/app/com.vscodium.codium/config/VSCodium/User).

**That’s literally it.**
No stow, no chezmoi, no symlinks hell. Just one script, one repo, works forever.
