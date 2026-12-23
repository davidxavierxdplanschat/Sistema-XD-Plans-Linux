# Kubuntu XD Plans — tela de inicialização (boot), login (SDDM), splash do Plasma e tela de bloqueio

Para o tema `kubuntu` sem `theme.conf.user`, use [o procedimento para Kubuntu 26.10](login-kubuntu.md) no lugar dos passos 1 e 2.

Pacote preparado para o David Xavier (XD Plans) — Kubuntu 26.10, KDE Plasma, dois monitores, tema escuro.

Faça uma etapa por vez. Guarde o backup e confirme o resultado antes de avançar. Uma falha no SDDM pode impedir o login gráfico. O Plymouth exige cuidados adicionais com o initramfs.

Para os passos gerais, abra um terminal na raiz do repositório e entre na pasta do guia. Os guias específicos de [login](login-kubuntu.md) e [boot](plymouth/README.md) usam a raiz do repositório.

```bash
cd boot-login
```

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
2. No tema selecionado, clique no ícone de imagem/fundo (se o tema permitir) e escolha `../assets/login-xd-plans-1920x1080.jpg`.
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
sudo install -m 644 ../assets/login-xd-plans-1920x1080.jpg /usr/share/backgrounds/xd-plans/login.jpg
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
install -D -m 644 ../assets/login-xd-plans-1920x1080.jpg ~/Pictures/xd-plans/login.jpg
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

O splash aparece entre o login e a área de trabalho. O [protótipo](splash-xd-plans/contents/splash/Splash.qml) depende de `images/background.jpg`, ausente neste pacote. Mantenha o splash atual até que a imagem esteja disponível e o tema seja testado.

## Passo 5 — Boot (Plymouth) — OPCIONAL, leia os riscos antes

Consulte o [procedimento com backup e reversão](plymouth/README.md). Não instale o protótipo script, pois faltam imagens.

## Verificação final (checklist)

- [ ] Reiniciei e a tela de login mostra o fundo XD Plans, com a caixa de login legível no centro, nos dois monitores.
- [ ] Bloqueei a tela (`loginctl lock-session`) e o fundo é o mesmo; desbloqueio normal com minha senha.
- [ ] (Se fez o passo 4) O splash depois do login mostra a arte XD Plans.
- [ ] (Se fez o passo 5) O boot mostra a marca XD e o indicador de atividade, e consigo digitar a senha de disco/login normalmente.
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
