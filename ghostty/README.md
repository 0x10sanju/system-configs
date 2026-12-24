# Terminal & Shell Setup

Configuration and package list for setting up **Ghostty**, **Starship**, **Flyline**, and **Bash** on Arch Linux.

---

## Configuration Files

| Target | Path | Requirement |
| :--- | :--- | :--- |
| **Ghostty config** | `~/.config/ghostty/config.ghostty` | `ghostty` (`sudo pacman -S --needed ghostty`) |
| **Starship config** | `~/.config/starship.toml` | `starship` (`sudo pacman -S --needed starship`) |
| **Bash startup** | `~/.bashrc` | `bash` (`sudo pacman -S --needed bash # Chances are that it's already installed`) and `flyline-bin` (`paru -S --needed flyline-bin` — called from Bash) |

---

## Packages to Install

### Official Repositories (`pacman`)
```bash
sudo pacman -S --needed ghostty starship
```

### AUR (`paru`)
```bash
paru -S --needed flyline-bin
```
