#!/bin/bash
# Desinstala o Craftify do Mac. / Uninstalls Craftify from a Mac.
#
#   bash desinstalar.sh         tira o programa e guarda login e ajustes / keeps sign-in and settings
#   bash desinstalar.sh tudo    tira tambem login, chave e ajustes / removes them too
#
# Nao usa sudo, nao tira o Google Chrome e nao mexe nas musicas nem nos mixes.
set -u
main() {
  case "${1:-}" in ""|tudo) ;; *) echo "Use: desinstalar.sh [tudo]"; exit 1;; esac
  if [ -z "${HOME:-}" ] || [ "$HOME" = / ] || [ "$(id -u)" = 0 ]; then
    echo "Rode sem sudo, com o seu usuario. / Run it without sudo, as your own user."; exit 1
  fi
  local lib="$HOME/Library" apps="${CRAFTIFY_TESTE_APPS:-/Applications}" id=br.vitrola.player app d left=0

  # Pede para fechar com calma e, se precisar, fecha.
  if [ -x "$apps/Craftify.app/Contents/MacOS/Craftify" ] && pgrep -x Craftify >/dev/null; then
    "$apps/Craftify.app/Contents/MacOS/Craftify" --quit >/dev/null 2>&1 & sleep 3
  fi
  pkill -x -U "$(id -u)" Craftify 2>/dev/null; pkill -x -U "$(id -u)" craftify 2>/dev/null

  for app in "$apps/Craftify.app" "$HOME/Applications/Craftify.app"; do
    [ -d "$app" ] || continue
    # So sai se for mesmo o nosso.
    grep -q 'br\.vitrola\.' "$app/Contents/Info.plist" 2>/dev/null || { echo "Nao e o nosso, ficou: / Not ours, kept: $app"; continue; }
    rm -rf "$app" 2>/dev/null; [ ! -e "$app" ] || { left=1; echo "Nao consegui apagar. Arraste para a Lixeira: / Couldn't remove it. Drag it to the Trash: $app"; }
  done
  if [ "${1:-}" = tudo ]; then
    for d in "$lib/Application Support/$id" "$lib/Application Support/Craftify" "$lib/Caches/$id" "$lib/WebKit/$id" "$lib/HTTPStorages/$id" \
      "$lib/HTTPStorages/$id.binarycookies" "$lib/Saved Application State/$id.savedState" "$lib/Preferences/$id.plist"; do
      rm -rf "$d" 2>/dev/null; [ ! -e "$d" ] || { left=1; echo "Ficou: / Still there: $d"; }
    done
    command -v tccutil >/dev/null && tccutil reset All "$id" >/dev/null 2>&1
  fi
  [ "$left" = 0 ] || exit 1
  if [ "${1:-}" = tudo ]; then echo "Craftify desinstalado, com login e ajustes. / Craftify removed, with sign-in and settings."
  else echo "Craftify desinstalado. Login e ajustes ficaram guardados. / Craftify removed. Sign-in and settings were kept."; fi
}
main "$@"
