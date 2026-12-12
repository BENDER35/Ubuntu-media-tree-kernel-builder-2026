# Windows — Ubuntu + LinuxTV.org media tree custom kernel builder

Versión Windows de este repo.

- Sin binario Windows previo detectado: usa el lanzador genérico.

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\ubuntu-media-tree-kernel-builder-2026.ps1 --list
 windows\ubuntu-media-tree-kernel-builder-2026.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
