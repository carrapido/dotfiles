# dotfiles · lainOS (macOS)

Configuración de terminal para macOS con temática de *Serial Experiments Lain*: kitty translúcido, prompt de starship y fastfetch con un GIF de Lain animado al lado.

## Qué incluye

| Carpeta | Va a | Qué es |
|---|---|---|
| `zsh/.zshrc` | `~/.zshrc` | oh-my-zsh al estilo ML4W (menú con Tab, sugerencias, colores de sintaxis, fzf en Ctrl+R), autocorrector, starship y fastfetch |
| `kitty/` | `~/.config/kitty/` | `kitty.conf` (fuente, opacidad 0.75, blur) + tema `lainos.conf` |
| `starship/starship.toml` | `~/.config/starship.toml` | prompt |
| `fastfetch/` | `~/.config/fastfetch/` | módulos y logo ASCII (para terminales que no son kitty) |
| `glain/gifs/` | `~/.config/glain/gifs/` | GIFs de Lain con fondo transparente (de [fauux.neocities.org](https://fauux.neocities.org/)) |
| `bin/lainfetch` | `~/.local/bin/` | fastfetch + un GIF al azar, animado por kitty sin bloquear el prompt |
| `bin/kitty-boot` | `~/.local/bin/` | abre kitty centrado al iniciar sesión |
| `launchagents/` | `~/Library/LaunchAgents/` | lanza `kitty-boot` al iniciar sesión |
| `voice/` | `~/.local/share/whisper-models/` | `vocab.txt` (palabras que Whisper debe escribir bien) y `reemplazos.txt` (`lo que entiende => lo que querés`) para el dictado por voz |
| `Brewfile` | — | paquetes de Homebrew |

## Instalación

```sh
git clone https://github.com/<tu-usuario>/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh --brew   # instala paquetes y enlaza todo
```

`install.sh` crea enlaces simbólicos desde tu `$HOME` a este repo, así que lo que edites en `~/.config/...` queda en el repo. Si ya existe un archivo, lo guarda como `<archivo>.backup-<fecha>`. Puedes ejecutarlo las veces que quieras.

## Voz en Gentle Shell

`install.sh` deja listo el dictado por voz con onda en el cursor ([pi-voice](https://github.com/carrapido/pi-voice)): baja el modelo de Whisper (~550 MB) si falta e instala el paquete con `gentle-shell install git:github.com/carrapido/pi-voice`. Necesita `ffmpeg` y `whisper-cpp` del `Brewfile` (`./install.sh --brew`).

En el prompt de Gentle Shell: mantené **espacio** para hablar, soltalo para insertar el texto, **Esc** cancela. `/voice doctor` revisa qué falta.

## Atajos de la terminal

| Tecla | Qué hace |
|---|---|
| `Tab` | menú de opciones (flechas para moverte); corrige errores de tipeo |
| `→` | acepta la sugerencia gris |
| `Ctrl+R` | busca en el historial con fzf |
| `Esc Esc` | añade `sudo` al comando |
| `Ctrl+O` | copia la línea actual |

## GIFs

Para añadir o quitar GIFs, mete o borra archivos en `glain/gifs/`. `lainfetch` elige uno al azar en cada ventana nueva de kitty.
