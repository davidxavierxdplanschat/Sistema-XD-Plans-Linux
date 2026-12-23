#!/bin/bash
set -eu
cd "$(dirname "$0")"
arte=$(realpath ../assets/login-xd-plans-1920x1080.jpg)
tema=/usr/share/sddm/themes/kubuntu
config=/etc/sddm.conf.d/90-xd-plans.conf
destino=/usr/share/sddm/themes/xd-plans
# Mantém os estados do formulário, mas oculta a camada de desfoque.
ajuste='/^        WallpaperFader {$/,+1s/visible: config.type === "image"/visible: false/'
grep -A1 '^        WallpaperFader {$' "$tema/Main.qml" | grep -q 'visible: config.type === "image"'
test ! -e "$tema/theme.conf.user"
case ${1:-} in
  previa)
    pasta=$(mktemp -d)
    cp -R "$tema" "$pasta/xd-plans"
    cd "$pasta/xd-plans"
    sed -i "$ajuste" Main.qml
    cp "$arte" xd-login.jpg
    printf '[General]\nbackground=%s/xd-login.jpg\n' "$PWD" > theme.conf.user
    exec sddm-greeter-qt6 --test-mode --theme "$PWD" ;;
  instalar)
    pkexec /bin/bash -eu -c '
      umask 022
      for f in "$1" "$2"; do
        if [[ -e $f || -L $f ]]; then echo "Destino ocupado: $f"; exit 1; fi
      done
      cp -a /usr/share/sddm/themes/kubuntu "$1"
      sed -i "$3" "$1/Main.qml"
      sed -i "s/^Name=Kubuntu$/Name=XD Plans/;s/^Theme-Id=kubuntu$/Theme-Id=xd-plans/" "$1/metadata.desktop"
      install -m 644 "$4" "$1/xd-login.jpg"
      printf "[General]\nbackground=%s/xd-login.jpg\n" "$1" > "$1/theme.conf.user"
      # Só seleciona a cópia depois de preparar o fundo e os metadados.
      printf "[Theme]\nCurrent=xd-plans\n" > "$2"
    ' bash "$destino" "$config" "$ajuste" "$arte" ;;
  *) echo "Use previa ou instalar"; exit 1 ;;
esac
