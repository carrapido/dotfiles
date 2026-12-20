#!/bin/zsh
set -e
DOT=${0:A:h}
STAMP=$(date +%Y%m%d-%H%M%S)

link() {
  local src=$DOT/$1 dst=$2
  mkdir -p ${dst:h}
  if [[ -L $dst && ${dst:A} == ${src:A} ]]; then
    echo "ok      $dst"; return
  fi
  if [[ -e $dst || -L $dst ]]; then
    mv $dst $dst.backup-$STAMP
    echo "backup  $dst -> $dst.backup-$STAMP"
  fi
  ln -s $src $dst
  echo "enlace  $dst -> $src"
}

if [[ $1 == --brew ]]; then
  command -v brew >/dev/null || { echo "Instala Homebrew primero: https://brew.sh"; exit 1; }
  brew bundle --file=$DOT/Brewfile
fi

if command -v brew >/dev/null; then
  for d in $(brew --prefix)/share $(brew --prefix)/share/zsh $(brew --prefix)/share/zsh/site-functions; do
    [[ -d $d ]] && chmod go-w $d
  done
  echo "permisos de $(brew --prefix)/share corregidos"
fi

clone() {
  [[ -d $2 ]] && { echo "ok      $2"; return }
  git clone -q --depth 1 $1 $2 && echo "clonado $2"
}
clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
clone https://github.com/zdharma-continuum/fast-syntax-highlighting ~/.oh-my-zsh/custom/plugins/fast-syntax-highlighting

link zsh/.zshrc                 ~/.zshrc
link kitty/kitty.conf           ~/.config/kitty/kitty.conf
link kitty/lainos.conf          ~/.config/kitty/lainos.conf
link starship/starship.toml     ~/.config/starship.toml
link fastfetch/config.jsonc     ~/.config/fastfetch/config.jsonc
link fastfetch/logo.txt         ~/.config/fastfetch/logo.txt
link glain/gifs                 ~/.config/glain/gifs
link bin/lainfetch              ~/.local/bin/lainfetch
link bin/kitty-boot             ~/.local/bin/kitty-boot

plist=~/Library/LaunchAgents/com.crpd.kitty-boot.plist
new=$(sed "s#__HOME__#$HOME#g" $DOT/launchagents/com.crpd.kitty-boot.plist)
if [[ ! -f $plist || $(<$plist) != $new ]]; then
  mkdir -p ${plist:h}
  [[ -f $plist ]] && cp $plist $plist.backup-$STAMP
  print -r -- $new > $plist
  launchctl bootout gui/$UID $plist 2>/dev/null || true
  launchctl bootstrap gui/$UID $plist
  echo "agente  $plist"
else
  echo "ok      $plist"
fi

# Voz: dictado con onda en el cursor para Gentle Shell (github.com/carrapido/pi-voice)
models=~/.local/share/whisper-models
link voice/vocab.txt            $models/vocab.txt
link voice/reemplazos.txt       $models/reemplazos.txt
model=$models/ggml-large-v3-turbo-q5_0.bin
if [[ -f $model ]]; then
  echo "ok      $model"
else
  echo "bajando modelo de Whisper (~550 MB)..."
  curl -fL --progress-bar -o $model.part https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo-q5_0.bin
  mv $model.part $model
  echo "modelo  $model"
fi
for cmd in ffmpeg whisper-server; do
  command -v $cmd >/dev/null || echo "aviso   falta $cmd: corre ./install.sh --brew"
done
if command -v gentle-shell >/dev/null; then
  loose=~/.gentle-shell/agent/extensions/voice-input.ts
  if [[ -f $loose ]]; then
    mv $loose $loose.backup-$STAMP
    echo "backup  $loose -> $loose.backup-$STAMP"
  fi
  if gentle-shell list 2>/dev/null | grep -q carrapido/pi-voice; then
    echo "ok      pi-voice"
  else
    gentle-shell install git:github.com/carrapido/pi-voice
    echo "paquete pi-voice"
  fi
else
  echo "aviso   instala Gentle Shell y luego: gentle-shell install git:github.com/carrapido/pi-voice"
fi

echo "\nListo. Abre una ventana nueva de kitty para ver los cambios."
