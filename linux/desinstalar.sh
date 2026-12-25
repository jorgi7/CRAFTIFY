#!/bin/bash
# Desinstala o Craftify do Linux. / Uninstalls Craftify from Linux.
#
#   bash desinstalar.sh         tira o programa e guarda login e ajustes / keeps sign-in and settings
#   bash desinstalar.sh tudo    tira tambem login, chave e ajustes / removes them too
#
# Nao usa sudo, nao tira pacotes do sistema e nao mexe na pasta de musicas nem nos mixes.
set -eu
main() {
  case "${1:-}" in ""|tudo) ;; *) echo "Use: desinstalar.sh [tudo]"; exit 1;; esac
  if [ -z "${HOME:-}" ] || [ "$HOME" = / ] || [ "$(id -u)" = 0 ]; then
    echo "Rode sem sudo, com o seu usuario. / Run it without sudo, as your own user."; exit 1
  fi
  local share="$HOME/.local/share" config="$HOME/.config" cache="$HOME/.cache" d
  case "${XDG_DATA_HOME:-}" in /*) share=$XDG_DATA_HOME;; esac
  case "${XDG_CONFIG_HOME:-}" in /*) config=$XDG_CONFIG_HOME;; esac
  case "${XDG_CACHE_HOME:-}" in /*) cache=$XDG_CACHE_HOME;; esac
  local bin="$HOME/.local/bin/craftify" app="$share/applications/craftify.desktop"

  # O --quit devolve o som ao caminho normal. A 0.3.0 nao tem --quit.
  if [ -x "$bin" ] && grep -qs -e '--quit' "$app"; then timeout 10 "$bin" --quit >/dev/null 2>&1 || true; sleep 1; fi
  pkill -x -u "$(id -u)" craftify 2>/dev/null || true

  rm -f "$bin" "$bin.new" "$bin.old" "$app" "$share/icons/hicolor/256x256/apps/craftify.png" \
    "$share/craftify-som/pactl" "$config/environment.d/craftify.conf"
  rmdir "$share/craftify-som" 2>/dev/null || true
  if [ "${1:-}" = tudo ]; then
    for d in "$share/br.vitrola.player" "$config/br.vitrola.player" "$cache/br.vitrola.player" "$share/craftify"; do rm -rf "$d"; done
    echo "Craftify desinstalado, com login e ajustes. / Craftify removed, with sign-in and settings."
  else
    echo "Craftify desinstalado. Login e ajustes ficaram guardados. / Craftify removed. Sign-in and settings were kept."
  fi
}
main "$@"
