# De `nix-shell` a `devenv`

Ejemplos del post [De nix-shell a devenv: el camino para no volverte loco con tus entornos](https://echemosunbtistazo.es/posts/de-nix-shell-a-devenv).

Todos los ejemplos montan el mismo entorno: **PostgreSQL 17 + una API en FastAPI** con dependencias gestionadas vía `requirements.txt`.

## Ejemplos

| Carpeta | Aproximación |
|---|---|
| [`01-nix-shell-script/`](01-nix-shell-script/) | Script de bash con `nix-shell` en el shebang. |
| [`02-mkshell/`](02-mkshell/) | `shell.nix` con `mkShell` y `shellHook`. |
| [`03-flake/`](03-flake/) | `flake.nix` con reproducibilidad bit a bit. |
| [`04-devenv/`](04-devenv/) | `devenv.nix` declarativo, sin bash. |

## Estructura común

Todos los ejemplos comparten el mismo `main.py` y `requirements.txt`:

```python
# main.py
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"message": "¡Hola desde Echemos un bitstazo offline!"}
```

```text
# requirements.txt
fastapi
uvicorn
```
