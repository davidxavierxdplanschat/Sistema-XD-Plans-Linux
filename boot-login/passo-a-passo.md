# Kubuntu XD Plans — tela de inicialização (boot), login (SDDM), splash do Plasma e tela de bloqueio

Pacote preparado para o David Xavier (XD Plans) — Kubuntu 26.10, KDE Plasma, dois monitores, tema escuro.

> **Ordem segura:** faça um passo de cada vez, na ordem 1 → 2 → 3 → 4. O passo 5 (Plymouth/boot) é **opcional e o único com risco real**; só faça depois que login e bloqueio estiverem certos, com tempo sobrando e sabendo reverter. Nada aqui apaga arquivos do sistema: tudo tem backup e reversão.

> **Sobre a arte:** o monograma "XD" vermelho foi recriado em vetor simples para este pacote (não é o arquivo oficial do logo). Se quiser, trocamos depois pelo logo oficial mantendo o mesmo fundo.

## O que tem neste pacote

| Arquivo | Uso |
|---|---|
| `login-xd-plans-1920x1080.jpg` | Fundo da tela de login (SDDM) e da tela de bloqueio — 1920×1080 |
| `login-xd-plans-2560x1440.jpg` | Mesmo fundo em 2560×1440 (monitor QHD / maior nitidez) |
| `splash-xd-plans-1920x1080.jpg` | Arte da tela de carregamento do Plasma (splash) — 1920×1080 |
| `splash-xd-plans/` | Pacote de splash do Plasma (look-and-feel mínimo, só splash) |
| `plymouth/xd-plans/` | Tema Plymouth de boot (logo + barra de progresso) — opcional |

O centro da arte de login é propositalmente limpo e escuro: é onde a caixa de login do SDDM fica. O logo fica no topo e a assinatura no rodapé, sem brigar com o formulário.

## Antes de começar

1. Baixe/copie esta pasta inteira para o seu PC, por exemplo em `~/boot-login-xd-plans`.
2. Abra o terminal (Konsole) e entre na pasta. **Todos os comandos abaixo assumem que você está dentro dela e na mesma janela de terminal** (a variável `$TEMA` do passo 2 vive só nessa janela).

```bash
cd ~/boot-login-xd-plans
```

Confirme que os arquivos estão aí:

```bash
ls -lh
```

---

## Passo 1 — Descobrir o estado atual e fazer backup (obrigatório)

Veja qual tema do SDDM está ativo hoje (anote o resultado; no Kubuntu recente costuma ser `kubuntu`, `kubuntu-dark` ou `breeze` — **depende da versão/instalação, por isso conferimos em vez de chutar**):

```bash
grep -Rhs '^Current=' /etc/sddm.conf.d/ /etc/sddm.conf 2>/dev/null
```

Se não aparecer nada, liste os temas instalados e veja qual está selecionado em **Configurações do Sistema → Tela de login (SDDM)**:

```bash
ls /usr/share/sddm/themes/
```

Confira também a versão do Plasma (para saber se é `kwriteconfig6` ou `kwriteconfig5` no passo 4):

```bash
plasmashell --version
```

Agora o backup completo das configurações que vamos tocar (SDDM, tela de bloqueio, splash e Plymouth). Ele fica em `~/backup-boot-login-AAAAMMDD-HHMMSS.tar.gz`:

```bash
tar -czf ~/backup-boot-login-$(date +%Y%m%d-%H%M%S).tar.gz --ignore-failed-read /etc/sddm.conf /etc/sddm.conf.d /usr/share/sddm/themes/*/theme.conf.user ~/.config/kscreenlockerrc ~/.config/ksplashrc /etc/alternatives/default.plymouth 2>/dev/null; ls -lh ~/backup-boot-login-*.tar.gz
```

Guarde esse arquivo. É ele que permite voltar atrás em qualquer passo.

---

## Passo 2 — Tela de login (SDDM) com fundo XD Plans

### Jeito recomendado (interface gráfica)

1. **Configurações do Sistema → Tela de login (SDDM)**.
2. No tema selecionado, clique no ícone de imagem/fundo (se o tema permitir) e escolha `login-xd-plans-2560x1440.jpg` (ou a 1920×1080).
3. **Aplicar**, digite sua senha e reinicie para ver.

Se o tema não deixar trocar o fundo pela interface, use o jeito manual abaixo — é o mesmo mecanismo que a interface usa: um arquivo `theme.conf.user` dentro da pasta do tema, que sobrescreve só o fundo sem alterar os arquivos originais do tema (sobrevive a atualizações do tema).

### Jeito manual (terminal)

Defina o nome do tema atual (troque `kubuntu-dark` pelo que você descobriu no passo 1):

```bash
TEMA=kubuntu-dark
```

Copie a arte para uma pasta do sistema legível pelo SDDM **antes** do login. Não aponte para dentro da sua pasta pessoal: em alguns sistemas a home não está montada/descriptografada na tela de login e o fundo some (tela branca/preta).

```bash
sudo install -d /usr/share/backgrounds/xd-plans
```

```bash
sudo install -m 644 login-xd-plans-2560x1440.jpg /usr/share/backgrounds/xd-plans/login.jpg
```

Se já existir um `theme.conf.user` nesse tema, faça backup dele antes (se não existir, o comando só avisa e segue):

```bash
sudo cp -n /usr/share/sddm/themes/$TEMA/theme.conf.user /usr/share/sddm/themes/$TEMA/theme.conf.user.bak-xd 2>/dev/null; echo ok
```

> ⚠️ Se esse arquivo já existia com outras configurações suas, **não** use o comando seguinte (ele substitui o conteúdo). Nesse caso, abra o arquivo e altere só as linhas `background=` e `type=` dentro de `[General]`.

Crie o `theme.conf.user` apontando para a arte XD Plans:

```bash
printf '[General]\nbackground=/usr/share/backgrounds/xd-plans/login.jpg\ntype=image\n' | sudo tee /usr/share/sddm/themes/$TEMA/theme.conf.user
```

Confira o conteúdo gravado:

```bash
cat /usr/share/sddm/themes/$TEMA/theme.conf.user
```

### Testar sem reiniciar

Pré-visualize o tema em modo de teste (fecha com Esc ou fechando a janela). O nome do executável varia por versão: tente o primeiro; se der "comando não encontrado", use o segundo.

```bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/$TEMA
```

```bash
sddm-greeter --test-mode --theme /usr/share/sddm/themes/$TEMA
```

Estando bom, reinicie e veja a tela de login de verdade nos dois monitores:

```bash
sudo reboot
```

### Reverter o login

Apague o override (volta o fundo original do tema) — ou restaure o `.bak-xd` se ele existia:

```bash
sudo rm /usr/share/sddm/themes/$TEMA/theme.conf.user
```

```bash
sudo mv /usr/share/sddm/themes/$TEMA/theme.conf.user.bak-xd /usr/share/sddm/themes/$TEMA/theme.conf.user
```

(Use só um dos dois: o primeiro se não havia arquivo antes; o segundo se havia backup.)

---

## Passo 3 — Tela de bloqueio (kscreenlocker) com o mesmo fundo

Copie a arte para a sua pasta de imagens (a tela de bloqueio roda na sua sessão, então a home funciona aqui):

```bash
install -D -m 644 login-xd-plans-2560x1440.jpg ~/Pictures/xd-plans/login.jpg
```

Grave a configuração. Plasma 6 usa `kwriteconfig6`:

```bash
kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image --group General --key Image "file://$HOME/Pictures/xd-plans/login.jpg"
```

Se der "comando não encontrado" (Plasma 5), use a versão 5:

```bash
kwriteconfig5 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image --group General --key Image "file://$HOME/Pictures/xd-plans/login.jpg"
```

Alternativa gráfica equivalente: **Configurações do Sistema → Comportamento do espaço de trabalho → Bloqueio de tela → Configurar (Aparência) → Adicionar imagem**.

Teste bloqueando a tela (desbloqueia com sua senha normal):

```bash
loginctl lock-session
```

### Reverter a tela de bloqueio

Restaure o arquivo do backup do passo 1, ou simplesmente escolha outra imagem na interface gráfica. Para apagar só a chave que criamos (Plasma 6; troque para `kwriteconfig5` se for o seu caso):

```bash
kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image --group General --key Image --delete
```

---

## Passo 4 — Splash do Plasma (carregamento depois do login) — opcional

É a tela breve entre digitar a senha e a área de trabalho aparecer. O pacote `splash-xd-plans/` é um look-and-feel mínimo só com splash. **Atenção:** a estrutura de pacotes de splash varia entre versões do Plasma (5 × 6); se não aparecer na lista ou não aplicar, desfaça com a reversão abaixo e fique só com login + bloqueio, que já dão o efeito principal.

Copie o pacote para a sua pasta de temas:

```bash
mkdir -p ~/.local/share/plasma/look-and-feel && cp -r splash-xd-plans ~/.local/share/plasma/look-and-feel/
```

Selecione o splash (Plasma 6; troque para `kwriteconfig5` no Plasma 5):

```bash
kwriteconfig6 --file ksplashrc --group KSplash --key Theme splash-xd-plans
```

Ou pela interface: **Configurações do Sistema → Cores e temas → Tema global → Tela de carregamento (Splash)** e escolha "XD Plans Splash", se aparecer.

Teste saindo e entrando de novo na sessão (ou reiniciando).

### Reverter o splash

Volte para o splash padrão do Breeze e apague o pacote:

```bash
kwriteconfig6 --file ksplashrc --group KSplash --key Theme org.kde.breeze.desktop
```

```bash
rm -rf ~/.local/share/plasma/look-and-feel/splash-xd-plans
```

---

## Passo 5 — Boot (Plymouth) — OPCIONAL, leia os riscos antes

O Plymouth é a animação logo ao ligar, antes da tela de login. No Ubuntu/Kubuntu ele é escolhido pelo sistema de alternativas (`default.plymouth`) e **precisa ser embutido no initramfs** com `update-initramfs -u`; sem isso, nada muda.

> ⚠️ **Riscos reais:** tema/script com erro pode deixar o boot sem animação ou, no pior caso, travar numa tela preta pedindo senha de disco (se você usa criptografia LUKS, o campo de senha é do Plymouth — teste com atenção redobrada). Faça só com o backup do passo 1 guardado, sem pressa, e sabendo reverter pelo passo "Reverter o Plymouth" abaixo (funciona a partir de um terminal/TTY ou do modo de recuperação). Se algo der errado no boot, aperte **Esc** para ver as mensagens de texto do sistema.

Antes, confirme que o splash gráfico está habilitado na linha de comando do kernel (precisa conter a palavra `splash`; se não contiver, o Plymouth não desenha nada e não vale mexer):

```bash
cat /proc/cmdline
```

Anote o tema Plymouth atual (é para ele que você volta na reversão):

```bash
update-alternatives --display default.plymouth
```

Instale o tema XD Plans:

```bash
sudo cp -r plymouth/xd-plans /usr/share/plymouth/themes/
```

Registre o tema no sistema de alternativas:

```bash
sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/xd-plans/xd-plans.plymouth 100
```

Selecione o tema XD Plans na lista interativa (digite o número dele e Enter):

```bash
sudo update-alternatives --config default.plymouth
```

Reconstrua o initramfs para embutir o tema (demora um pouco; não interrompa):

```bash
sudo update-initramfs -u
```

Reinicie e observe o boot:

```bash
sudo reboot
```

> Nota de versão: guias de outras distribuições mandam usar `plymouth-set-default-theme -R`. No Ubuntu/Kubuntu esse comando normalmente **não existe**; o caminho suportado é o `update-alternatives` acima. Não instale pacotes de terceiros só para obtê-lo.

### Reverter o Plymouth

Escolha de volta o tema anterior na lista:

```bash
sudo update-alternatives --config default.plymouth
```

Reconstrua o initramfs de novo:

```bash
sudo update-initramfs -u
```

E, se quiser remover o tema XD Plans do sistema:

```bash
sudo update-alternatives --remove default.plymouth /usr/share/plymouth/themes/xd-plans/xd-plans.plymouth && sudo rm -rf /usr/share/plymouth/themes/xd-plans
```

---

## Verificação final (checklist)

- [ ] Reiniciei e a tela de login mostra o fundo XD Plans, com a caixa de login legível no centro, nos dois monitores.
- [ ] Bloqueei a tela (`loginctl lock-session`) e o fundo é o mesmo; desbloqueio normal com minha senha.
- [ ] (Se fez o passo 4) O splash depois do login mostra a arte XD Plans.
- [ ] (Se fez o passo 5) O boot mostra logo XD + barra vermelha, e consigo digitar a senha de disco/login normalmente.
- [ ] O backup `~/backup-boot-login-*.tar.gz` continua guardado.

Se a tela de login ficar branca/preta: o caminho da imagem provavelmente não está legível pelo SDDM. Confira com `ls -l /usr/share/backgrounds/xd-plans/login.jpg` e o conteúdo do `theme.conf.user` (passo 2), ou reverta apagando o `theme.conf.user` a partir de um TTY (Ctrl+Alt+F3, faça login em texto e rode o comando de reversão).

## Fontes consultadas

- SDDM — configuração em `/etc/sddm.conf.d/`, temas em `/usr/share/sddm/themes/`, override `theme.conf.user` com `background=`, prévia com `sddm-greeter --test-mode`: https://wiki.archlinux.org/title/SDDM
- Manual do `sddm.conf` no Ubuntu (ordem de precedência dos arquivos de configuração, seção `[Theme]`, `Current=`): https://manpages.ubuntu.com/manpages/jammy/man5/sddm.conf.5.html
- Trocar fundo do SDDM pela interface no Ubuntu 26.10 (Configurações → Tela de login (SDDM), ícone de imagem do tema): https://discourse.ubuntu.com/t/how-do-i-change-the-sddm-login-screen-in-ubuntu-studio-26-10/92999
- Temas do Kubuntu (`kubuntu` / `kubuntu-dark`, `theme.conf` com imagem de fundo): https://www.mail-archive.com/ubuntu-bugs%40lists.ubuntu.com/msg6262018.html
- Plymouth no Ubuntu: tema via `update-alternatives --config default.plymouth` + `update-initramfs -u`, parâmetro `splash` do kernel, ausência do `plymouth-set-default-theme` no Ubuntu: https://projects.halit.org/haltos/blog/plymouth-themes.html
- Estrutura de tema Plymouth com módulo `script` (`ImageDir`, `ScriptFile`): https://wiki.ubuntu.com/Plymouth
- Tela de bloqueio do KDE: fundo via `kscreenlockerrc` (`Greeter/Wallpaper/org.kde.image/General`, chave `Image`) e pela interface em Bloqueio de tela → Aparência: https://linuxconfig.org/lock-screen-on-local-or-remote-linux-kde4-system-from-command-line
- Splash do Plasma selecionado em `~/.config/ksplashrc` (`[KSplash] Theme=`): https://forum.manjaro.org/t/splash-screen-always-reverts/189403
