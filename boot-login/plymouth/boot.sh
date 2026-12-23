#!/bin/bash
# Sistema XD Plans Linux — David Xavier. Somente a máquina de referência.
set -euo pipefail
export PATH=/usr/sbin:/usr/bin:/sbin:/bin LC_ALL=C
k=7.3.0-23-generic
img=/boot/initrd.img-$k
b=/root/xd-boot-$k
base=/usr/share/plymouth/themes
dest=$base/xd-plans
tema=$dest/xd-plans.plymouth
original=$base/kubuntu-logo/kubuntu-logo.plymouth
test "$EUID" = 0
test -f "$img"
test ! -L "$img"
umask 077

restaurar_selecao() {
    update-alternatives --remove default.plymouth "$tema"
    update-alternatives --auto default.plymouth
    test "$(readlink -f "$base/default.plymouth")" = "$original"
}
case ${1:-} in
  reverter)
    test "$(readlink -f "$base/default.plymouth")" = "$tema"
    cd "$b"
    sha256sum -c backup.sha256
    # Interrompe se outra atualização já substituiu o initramfs instalado.
    sha256sum -c instalado.sha256
    temp=$(mktemp /boot/.xd-restaurar.XXXXXXXX)
    cp -p initrd "$temp"
    cmp initrd "$temp"
    restaurar_selecao
    mv -T "$temp" "$img"
    echo "Initramfs original restaurado"
    exit ;;
  instalar) ;;
  *) exit 2 ;;
esac
test "$(uname -r)" = "$k"
test "$(readlink -f /boot/initrd.img)" = "$img"
test "$(readlink -f "$base/default.plymouth")" = "$original"
test ! -e "$dest"
test ! -L "$dest"
grep -qw splash /proc/cmdline
mkdir -m 700 "$b"
update-alternatives --query default.plymouth > "$b/estado"
grep -qx 'Status: auto' "$b/estado"
cp -p "$img" "$b/initrd"
cmp "$img" "$b/initrd"
(cd "$b"; sha256sum initrd > backup.sha256; sha256sum -c backup.sha256)
lsinitramfs "$b/initrd" > "$b/antes"
grep -q 'kubuntu-logo/kubuntu-logo.plymouth$' "$b/antes"
install -d -m 755 "$dest"
for f in "$base"/spinner/*.png; do
    [[ ${f##*/} == watermark.png ]] || install -m 644 "$f" "$dest/"
done
install -m 644 "$(dirname "$0")/../../assets/logo-xd-oficial-original.png" "$dest/watermark.png"
sed -n '/^ModuleName=/,$p' "$base/spinner/spinner.plymouth" |
    sed "1i[Plymouth Theme]\nName=XD Plans
    s|^ImageDir=.*|ImageDir=$dest|
    s/^WatermarkVerticalAlignment=.*/WatermarkVerticalAlignment=.30/
    s/^DialogVerticalAlignment=.*/DialogVerticalAlignment=.75/
    s/^ProgressBarForegroundColor=.*/ProgressBarForegroundColor=0xdc1e2d/" > "$tema"
chmod 644 "$tema"
umask 022
update-alternatives --install "$base/default.plymouth" default.plymouth "$tema" 100 \
    --slave "$base/default.grub" default.plymouth.grub "$base/kubuntu-logo/kubuntu-logo.grub"
# Se a geração ou a validação falhar, desfaz a seleção do tema.
trap restaurar_selecao EXIT
update-alternatives --set default.plymouth "$tema"
# Mantém o temporário em /boot para trocar o arquivo por renomeação.
temp=$(mktemp /boot/.xd-novo.XXXXXXXX)
mkinitramfs -o "$temp" "$k"
lsinitramfs -l "$temp" > "$b/depois"
for item in 'xd-plans/xd-plans.plymouth' 'xd-plans/watermark.png' 'xd-plans/throbber-0001.png' 'plymouth/two-step.so' '/init'; do
    grep -Fq "$item" "$b/depois" || { echo "Ausente: $item"; exit 1; }
done
grep -F 'default.plymouth ->' "$b/depois" | grep -F "$tema"
grep -Fq "modules/$k/" "$b/depois"
cmp "$img" "$b/initrd"
chmod 600 "$temp"
sha256sum "$temp" | sed "s|$temp|$img|" > "$b/instalado.sha256"
mv -T "$temp" "$img"
trap - EXIT
sync "$img"
sha256sum -c "$b/instalado.sha256"
echo "XD instalado em $k"
