# 04 · `devenv`

La forma cómoda. Sin `initdb`, sin `pg_ctl`, sin `trap`, sin `venv` a mano. Lo declaras y `devenv` lo orquesta.

## Cómo ejecutarlo

En una terminal arranca los servicios (PostgreSQL):

```bash
devenv up
```

En otra terminal entra al entorno y lanza la API:

```bash
devenv shell
uvicorn main:app --host 0.0.0.0 --port 8000
```

## Limpieza

```bash
rm -rf .devenv .direnv
```

## ¿Dónde queda el `PGDATA`?

A diferencia de los ejemplos anteriores, `devenv` no deja el cluster de PostgreSQL en la raíz del proyecto. Todo el estado vive bajo:

```
.devenv/state/postgres/
```

Ahí encontrarás `postgresql.conf`, `pg_hba.conf`, `postmaster.pid`, los logs y el socket Unix. Como la ruta es relativamente corta, no sufre el límite de 107 bytes que sí afecta a los ejemplos `01`, `02` y `03`.

Comandos útiles:

```bash
# Conectar (devenv ya exporta PGHOST y PGPORT)
psql -d fastapi_db -U fastapi

# Ver los logs
tail -f .devenv/state/postgres/*.log

# Reiniciar la base de datos desde cero
rm -rf .devenv/state/postgres
devenv up
```

Si quisieras forzar otra ubicación, puedes añadir en el `devenv.nix`:

```nix
services.postgres.dataDir = "${config.env.DEVENV_ROOT}/.pgdata";
```

## Requisitos

- [`devenv`](https://devenv.sh/getting-started/) instalado.

## Notas

Para fijar una versión concreta de Python con `languages.python.version` necesitas el input `nixpkgs-python`. Ya está declarado en el [`devenv.yaml`](devenv.yaml) de este ejemplo, pero si lo añades a un proyecto nuevo, el comando equivalente es:

```bash
devenv inputs add nixpkgs-python github:cachix/nixpkgs-python --follows nixpkgs
```
