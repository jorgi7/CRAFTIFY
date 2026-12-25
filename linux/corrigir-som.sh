#!/bin/bash
# Craftify 0.4.0 no PipeWire: faz o equalizador e as cavas funcionarem.
# Makes the equalizer and the bars work on PipeWire.
#
# O Craftify procura a propria musica pelo application.process.id, que o PipeWire guarda no
# cliente e nao no som. Este script poe um "pactl" so para o Craftify, que mostra esse numero
# onde ele procura. Nao usa sudo e nao muda o som do sistema.
#
#   bash corrigir-som.sh            aplica / apply
#   bash corrigir-som.sh desfazer   remove / undo
set -eu
main() {
  local share="${XDG_DATA_HOME:-$HOME/.local/share}"
  local dir="$share/craftify-som" app="$share/applications/craftify.desktop" real
  if [ ! -f "$app" ]; then
    echo "Craftify nao esta instalado. / Craftify is not installed."; exit 1
  fi
  if [ "${1:-}" = desfazer ]; then
    sed -i -E 's#^(Exec=env )"PATH=[^"]*craftify-som[^"]*" #\1#; s#^Exec=env "([^"=]*)"#Exec="\1"#' "$app"
    rm -f "$dir/pactl"; rmdir "$dir" 2>/dev/null || true
    echo "Desfeito. / Undone."; exit 0
  fi
  real=$(PATH="/usr/local/bin:/usr/bin:/bin" command -v pactl) || {
    echo "Falta o pactl: instale libpulse (Arch) ou pulseaudio-utils. / pactl is missing: install libpulse (Arch) or pulseaudio-utils."; exit 1; }
  mkdir -p "$dir"
  { printf '#!/bin/bash\nP=%q\n' "$real"; cat <<'EOF'; } > "$dir/pactl"
case " $* " in
  *" short "*|*" --format"*) exec "$P" "$@";;
  *" list sink-inputs "*) ;;
  *) exec "$P" "$@";;
esac
{ "$P" list clients; echo "@@@"; "$P" "$@"; } | awk '
/^@@@$/ { s=1; next }
!s { if (/^Client #/) c=substr($2,2)
     if ($1=="application.process.id") p[c]=$3
     if ($1=="pipewire.sec.pid" && !(c in p)) p[c]=$3
     next }
/^Sink Input #/ { c="" }
/^\tClient: / { c=$2 }
{ print }
/^\tProperties:/ { if (c in p) print "\t\tapplication.process.id = " p[c] }'
EOF
  chmod +x "$dir/pactl"
  # Atalho original (Exec="...") ou ja com o conserto da NVIDIA (Exec=env ...).
  sed -i "/craftify-som/!{s#^Exec=\"#Exec=env \"#;s#^Exec=env #Exec=env \"PATH=$dir:/usr/local/bin:/usr/bin:/bin\" #}" "$app"
  grep -q '^Exec=.*craftify-som' "$app" || { echo "Nao consegui mudar o atalho. / Couldn't change the menu entry."; exit 1; }
  echo "Pronto! Feche o Craftify de vez (craftify --quit) e abra pelo menu."
  echo "Done! Quit Craftify completely (craftify --quit) and open it from the app menu."
}
main "$@"
