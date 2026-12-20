# Ubuntu + LinuxTV.org media tree custom kernel builder

This project builds installable Ubuntu kernel packages that include the latest
LinuxTV.org media tree drivers, with extra support for Hauppauge devices.

## Features

- Slips the latest LinuxTV.org media tree into an Ubuntu kernel source tree.
- Applies the minimal patches needed to build.
- Builds installable `.deb` kernel packages.
- Provides virtual packages for easy installation and upgrades.
- Supports a PPA for end users.

## Requirements

- Ubuntu (supported releases: see `patches/` (newer releases such as 26.04.1/26.10 fall back to the latest available patch set)).
- Build tools: `git`, `make`, `patch`, `fakeroot`, `debuild`, `equivs-build`.
- Sufficient disk space and time (kernel builds are large).

Install build dependencies (example):

```
sudo apt-get update
sudo apt-get install -y git make patch fakeroot devscripts equivs build-essential libncurses-dev
```

## Quick start (full build)

1. Initialize repositories:

```
./mediatree-kbuild.sh -i
```

2. Download and generate the LinuxTV media tree tarballs:

```
./mediatree-kbuild.sh -m
```

3. (Optional) Reset the kernel build directory to a clean state:

```
./mediatree-kbuild.sh -r
```

4. Apply the mediatree kbuild patches:

```
./mediatree-kbuild.sh -p
```

5. Apply extra patches:

```
./mediatree-kbuild.sh -x
```

6. Generate build data and clean:

```
./mediatree-kbuild.sh -c
```

7. Build the kernel:

```
./mediatree-kbuild.sh -b
```

   Or choose a build type:

```
./mediatree-kbuild.sh -B full
./mediatree-kbuild.sh -B debug
```

8. Final step (deb creation / drivers / kernel.org):

```
./mediatree-kbuild.sh -F
```

## PPA / virtual package

Build PPA descriptors:

```
./mediatree-kbuild.sh -V virtual
./mediatree-kbuild.sh -V kernel
./mediatree-kbuild.sh -V all
```

## Install from PPA (end users)

```
sudo add-apt-repository ppa:b-rad/kernel+mediatree+hauppauge
sudo apt-get update
sudo apt-get install linux-mediatree        # all Ubuntu
# or, for LTS with HWE:
sudo apt-get install linux-hwe-mediatree
```

## Automatic full build (one command)

Download drivers, apply them to the kernel, build and create the `.deb` in one step:

```
./mediatree-kbuild.sh -A
```

This runs the whole pipeline: init, media tree download, patching, build and deb/PPA generation.

## Uninstall

```
./mediatree-kbuild.sh -U k   # uninstall kernel (virtual packages)
./mediatree-kbuild.sh -U d   # remove media tree/drivers workspace
./mediatree-kbuild.sh -U p   # remove PPA
./mediatree-kbuild.sh -U a   # all of the above
```

## Other useful commands

- Generate a full patchset: `./mediatree-kbuild.sh -g`
- Show help: `./mediatree-kbuild.sh -h`

## Authors

- Original repository author: Brad Love <brad at nextdimension dot cc>
- Fork maintainer/adjustments: BENDER (BENDER35)

## License

GNU General Public License v3 or later.


## Debian and Debian-based distributions

Experimental support: the script falls back to Ubuntu kernel sources on Debian-based distros (Debian, Linux Mint, Pop!_OS, etc.).


## openSUSE / SUSE

Experimental support: falls back to Ubuntu kernel sources on openSUSE/SUSE systems.


## Additional distributions

Experimental fallback support for: Arch Linux, Manjaro, Fedora, RHEL/CentOS/Rocky/Alma, Linux Mint, SparkyLinux, Devuan, openSUSE/SUSE. All fall back to Ubuntu kernel sources.


## RPM package

Build an RPM of the tool (requires `rpmbuild`):

```
./mediatree-kbuild.sh -R
```


## Drivers and firmware on the running kernel

Option 1 of `-F` compiles the media tree modules for the running kernel and installs `linux-firmware` for Hauppauge devices.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`mediatree-kbuild.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/ubuntu-media-tree-kernel-builder-2026.cmd` / `windows/ubuntu-media-tree-kernel-builder-2026.ps1` | `powershell -ExecutionPolicy Bypass -File windows\ubuntu-media-tree-kernel-builder-2026.ps1 --list` · `windows\ubuntu-media-tree-kernel-builder-2026.cmd` |
| Android (APK) | `android/ubuntu-media-tree-kernel-builder-2026.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/ubuntu-media-tree-kernel-builder-2026.sh` | `bash termux/ubuntu-media-tree-kernel-builder-2026.sh --install` · `bash termux/ubuntu-media-tree-kernel-builder-2026.sh --list` · `bash termux/ubuntu-media-tree-kernel-builder-2026.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/Ubuntu-media-tree-kernel-builder-2026 · GitLab: https://gitlab.com/BENDER_5000/Ubuntu-media-tree-kernel-builder-2026
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Artefactos (según el proyecto)
- `*-linux-portable.zip` / `.tar.gz`: paquete portable para Linux (scripts/JAR/binarios incluidos cuando aplica).
- `*_all.deb` / `*_amd64.deb`: paquete Debian/Ubuntu.
- `*-windows-x64.zip`: ejecutable/paquete para Windows x64 (cuando aplica).
- `*-linux-x64.zip`, `*-linux-arm64.zip`, `*-linux-armhf.zip`: binarios Linux (cuando aplica).
- `*.jar`: ejecutable Java (requiere JRE 8+), opción ligera para equipos antiguos.

### Recomendaciones para equipos antiguos / bajos recursos
- Preferir el binario/script/ JAR más simple (menor RAM/CPU).
- En Linux usar `.deb` o el paquete portable `.tar.gz`.
- Evitar modos con historial completo o ejecución paralela masiva; usar opciones de límite cuando existan.
- No requiere GPU ni servicios en segundo plano.
