# apt (Debian / Ubuntu)

APT Package Manager Commands

```
apt [command] [package...]
```

Commands that change the system need `sudo`.

## Update and upgrade

| Command | What it does |
|---|---|
| `sudo apt update` | Refresh package lists (installs nothing) |
| `sudo apt upgrade` | Upgrade installed packages; may add dependencies, never removes |
| `sudo apt full-upgrade` | Upgrade, removing packages if required |

## Install and remove

| Command | What it does |
|---|---|
| `sudo apt install <pkg>` | Install (name, glob or regex) |
| `sudo apt install <pkg>=<version>` | Install a specific version |
| `sudo apt install <pkg>/<release>` | Install from a codename or suite (e.g. `testing`) |
| `sudo apt remove <pkg>` | Remove, keeping config files |
| `sudo apt purge <pkg>` | Remove along with config files |
| `sudo apt autoremove` | Remove dependencies no longer needed |

## Search and info

| Command | What it does |
|---|---|
| `apt search <regex>` | Search available packages |
| `apt show <pkg>` | Dependencies, sizes, source, description |
| `apt list <pattern>` | List matching packages (globs work) |
| `apt list --installed` | Installed packages |
| `apt list --upgradeable` | Packages with upgrades available |
| `apt list --all-versions` | All available versions |

## Release upgrade (new OS version)

Back up first and read the release notes.

### Ubuntu

```bash
sudo apt update && sudo apt full-upgrade
sudo apt install ubuntu-release-upgrader-core
sudo do-release-upgrade
```

### Debian

```bash
sudo apt update && sudo apt full-upgrade
# (Debian) change the old codename to the new one (e.g. bookworm -> trixie)
sudo apt edit-sources    # also check /etc/apt/sources.list.d/
sudo apt update
sudo apt upgrade --without-new-pkgs
sudo apt full-upgrade
sudo reboot
```

## Other

| Command | What it does |
|---|---|
| `sudo apt edit-sources` | Edit `sources.list` with basic sanity checks |
| `apt --help` | Help |
| `apt --version` | Version |