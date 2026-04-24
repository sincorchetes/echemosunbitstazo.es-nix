# echemosunbitstazo.es-nix

Ejemplos de código de los posts sobre Nix publicados en [echemosunbtistazo.es](https://echemosunbtistazo.es).

Cada carpeta dentro de `posts/` se corresponde con el `slug` del post al que pertenece.

## Índice

- [`posts/de-nix-shell-a-devenv/`](posts/de-nix-shell-a-devenv/) — De `nix-shell` a `devenv`: el camino para no volverte loco con tus entornos.

## Cómo usarlo

Clona el repo y entra en la carpeta del ejemplo que te interese. Cada ejemplo es autocontenido y trae su propio `README.md` con las instrucciones.

```bash
git clone https://github.com/sincorchetes/echemosunbitstazo.es-nix.git
cd echemosunbitstazo.es-nix/posts/de-nix-shell-a-devenv/04-devenv
devenv up
```

## Requisitos

- [Nix](https://nixos.org/download.html) instalado en tu sistema (multi-user recomendado).
- Para los ejemplos con flakes y `devenv`, tener habilitada la feature `nix-command flakes`.

## Licencia

MIT
