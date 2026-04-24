# 01 · Script con `nix-shell` en el shebang

Aproximación más directa: un script de bash que declara sus dependencias en el shebang. No hay que instalar nada en el sistema.

Levanta solo la API en FastAPI. Las dependencias de Python se instalan en un `venv` desde `requirements.txt`.

## Cómo ejecutarlo

```bash
chmod +x run.sh
./run.sh
```

La primera vez tardará mientras Nix descarga Python 3.14. Después arranca la API en `http://localhost:8000`.

## Limpieza

```bash
rm -rf .venv
```
