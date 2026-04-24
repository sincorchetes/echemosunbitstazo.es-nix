# 03 · Flake

Mismo entorno, pero ahora con un `flake.nix`. El `flake.lock` (que se genera la primera vez) congela el commit exacto de `nixpkgs` y te garantiza reproducibilidad bit a bit.

## Cómo ejecutarlo

```bash
nix develop
```

La primera ejecución generará el `flake.lock`. Súbelo al repo para que cualquier persona obtenga exactamente el mismo entorno.

## Limpieza

```bash
rm -rf .venv
```
