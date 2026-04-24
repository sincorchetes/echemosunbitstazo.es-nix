# 02 · `mkShell` con `shellHook`

Un `shell.nix` clásico que separa las dependencias del orquestador. Sigue siendo un `bash` disfrazado, pero más legible.

## Cómo ejecutarlo

```bash
nix-shell
```

Al entrar en la shell se monta el `venv`, se instalan las dependencias y se lanza `uvicorn`.

## Limpieza

```bash
rm -rf .venv
```
