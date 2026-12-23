#!/bin/bash
set -eu
cd "$(dirname "$0")"
tema=/usr/share/sddm/themes/xd-plans
test -f "$tema/theme.conf.user"
cmp ../assets/login-xd-plans-1920x1080.jpg "$tema/xd-login.jpg"
# Evita aplicar a máscara duas vezes ou sobre uma versão já modificada.
cmp /usr/share/sddm/themes/kubuntu/Background.qml "$tema/Background.qml"
pasta=$(mktemp -d)
cp -R "$tema" "$pasta/previa"
cp Cabecalho.qml "$pasta/previa/"
cp ../assets/logo-xd-oficial-original.png "$pasta/previa/xd-marca.png"
# O alinhamento vertical da máscara depende das proporções da arte.
sed -i 's/Image.PreserveAspectCrop/Image.Stretch/; /^    states:/i\    Cabecalho {}\n' "$pasta/previa/Background.qml"
grep -q 'Cabecalho {}' "$pasta/previa/Background.qml"
case ${1:-} in
  previa) exec sddm-greeter-qt6 --test-mode --theme "$pasta/previa" ;;
  instalar)
    pkexec /bin/bash -eu -c '
      cd /usr/share/sddm/themes/xd-plans
      for f in Background.qml.antes-topo Cabecalho.qml xd-marca.png; do
        if [[ -e $f || -L $f ]]; then echo "Destino ocupado: $f"; exit 1; fi
      done
      cp -a Background.qml Background.qml.antes-topo
      install -m 644 "$1/xd-marca.png" "$1/Cabecalho.qml" .
      install -m 644 "$1/Background.qml" Background.qml
    ' bash "$pasta/previa" ;;
  *) echo "Use previa ou instalar"; exit 1 ;;
esac
