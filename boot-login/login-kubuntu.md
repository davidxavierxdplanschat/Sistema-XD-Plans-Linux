# Fundo XD Plans no SDDM do Kubuntu 26.10

Na máquina de referência, o Plasma é 6.7.5 e o SDDM usa kubuntu com type=image, fundo kubuntu_2604-gear-dark-horiz.png e sem theme.conf.user. A arte disponível é a de 1920×1080. Este procedimento substitui os passos 1 e 2 do guia para esse estado inicial.

**Procedimento atual** — faça o backup abaixo e siga para [login sem desfoque](#login-sem-desfoque). Teste o login antes de adicionar o [cabeçalho](#cabeçalho). Os comandos partem da raiz do repositório.

Na raiz do projeto, salve uma cópia privada. Guarde o caminho exibido. Se algum comando falhar, pare.

```bash
( set -eu; umask 077; b=$(mktemp -d "$HOME/xd-sddm-XXXXXXXX"); cp -a /etc/sddm.conf /etc/sddm.conf.d /usr/share/sddm/themes/kubuntu "$b/"; diff -qr /usr/share/sddm/themes/kubuntu "$b/kubuntu"; echo "$b" )
```

## Tentativa inicial arquivada

Não combine esta opção com o tema sem desfoque. Ela cria um arquivo que impede a instalação da cópia.

Instale a imagem e acrescente apenas a chave de fundo. O comando exige privilégios administrativos e recusa destinos existentes.

```bash
sudo bash -eu -c 'cd /usr/share/sddm/themes/kubuntu; for f in xd-login.jpg theme.conf.user; do if [[ -e $f || -L $f ]]; then echo "Destino ocupado: $f"; exit 1; fi; done; install -m 644 "$1" xd-login.jpg; umask 022; printf "[General]\nbackground=/usr/share/sddm/themes/kubuntu/xd-login.jpg\n" > theme.conf.user' bash "$PWD/assets/login-xd-plans-1920x1080.jpg"
```

Confira o fundo e a legibilidade nos dois monitores em modo de teste. Feche a prévia sem digitar senha.

```bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/kubuntu
```

Após salvar o trabalho, confira a tela de login real no próximo encerramento de sessão.

## Reversão

Se o arquivo ainda tiver apenas a alteração acima, mova-o para uma pasta privada do administrador. O tema volta a usar o fundo original na próxima inicialização do SDDM. A imagem XD fica sem uso.

```bash
sudo bash -eu -c 'cd /usr/share/sddm/themes/kubuntu; printf "[General]\nbackground=/usr/share/sddm/themes/kubuntu/xd-login.jpg\n" | cmp - theme.conf.user; d=$(mktemp -d /root/xd-sddm-XXXXXXXX); mv theme.conf.user "$d/"; echo "$d"'
```

## Registro de 23/12/2026

- Diagnóstico em KDE Wayland. Plymouth configurado como kubuntu-logo, com splash na linha do kernel. Splash do Plasma com tema org.kubuntudark.desktop.
- Backup local em pasta privada xd-sddm-XXXXXXXX na home. A comparação recursiva do tema com a cópia não encontrou diferenças.
- Prévia em cópia separada com a imagem XD. O greeter carregou Main.qml em modo offscreen e abriu uma visualização virtual de 800×800. Houve avisos de socket e integração gráfica. O teste foi encerrado por temporizador e não confirma a aparência.
- Instalação bloqueada pela autenticação interativa do sudo antes da gravação. Login, bloqueio e inicialização permanecem inalterados.
- Pendentes a conferência visual, instalação, teste real e aprovação de David Xavier antes do envio à main.
- Prévia gráfica iniciada em modo de teste. O SDDM registrou uma visualização em DP-1 a 1920×1080. Falta confirmar o resultado nos dois monitores.

## Login sem desfoque

David relatou desfoque excessivo. Para esta revisão, use **somente este procedimento** após o backup inicial, sem instalar o fundo no tema original. O componente WallpaperFader usa FastBlur com raio 50 quando o formulário aparece. O script oculta essa camada numa cópia local, preserva os créditos e mantém o tema kubuntu intacto. A cópia precisa ser revisada após atualizações do tema.

Na raiz do projeto, confira a prévia e feche sem digitar senha.

```bash
bash boot-login/login-nitido.sh previa
```

Para instalar a cópia e selecionar xd-plans no próximo login, autentique na janela do sistema.

```bash
bash boot-login/login-nitido.sh instalar
```

Salve o trabalho e encerre a sessão pelo menu do Plasma. Verifique nitidez, leitura do formulário e entrada na sessão. Bloquear a tela não testa o SDDM.

Para reverter a seleção, inclusive em terminal de texto com Ctrl+Alt+F3, desative a configuração adicional. A cópia fica instalada sem uso. A seleção original volta na próxima inicialização do SDDM.

```bash
sudo mv -n /etc/sddm.conf.d/90-xd-plans.conf /etc/sddm.conf.d/90-xd-plans.conf.disabled
```

**Estado atualizado em 23/12/2026.** Prévia gráfica aberta em DP-1 e encerrada sem erro de saída. No teste virtual isolado houve aviso de sessão nula em SessionButton.qml. Instalação autenticada concluída. Verificados Current=xd-plans em /etc/sddm.conf.d/90-xd-plans.conf, camada oculta em Main.qml, imagem idêntica à do repositório e tema original idêntico ao backup. Nenhuma sessão foi encerrada pelo instalador. Aguardando teste real nos dois monitores e aprovação. Sem envio à main.

## Cabeçalho

A captura do login sem desfoque mostrou o logo atrás do relógio. No tema xd-plans, Background.qml ainda era idêntico ao do kubuntu. O componente Cabecalho.qml cobre a marca embutida e a barra vermelha com um degradê, usa o PNG oficial à esquerda e inclui uma mensagem à direita. A imagem de fundo passa a preencher a tela inteira e pode ficar esticada fora de 16:9. A arte original permanece intacta.

Prévia na raiz do projeto, sem informar senha no greeter:

```bash
bash boot-login/cabecalho.sh previa
```

Feche com Alt+F4. Para salvar Background.qml.antes-topo e instalar o cabeçalho no tema xd-plans, autentique no diálogo do sistema:

```bash
bash boot-login/cabecalho.sh instalar
```

Confira hora, data, mensagem e login nos dois monitores após salvar o trabalho e encerrar a sessão. Para restaurar a versão sem desfoque e com logo central no próximo login, recoloque o componente anterior. Os dois arquivos adicionais ficam sem uso.

```bash
sudo install -m 644 /usr/share/sddm/themes/xd-plans/Background.qml.antes-topo /usr/share/sddm/themes/xd-plans/Background.qml
```
Prévia aberta em DP-1 (1920×1080). Instalação concluída. Backup comparado com o original e componentes instalados comparados com a prévia e os arquivos do projeto. Naquele momento, faltava testar o login real.

## Resultado após reiniciar

Em 23/12/2026, o SDDM carregou a configuração de xd-plans, autenticou e abriu a sessão. O Cabecalho.qml instalado corresponde ao do projeto. David Xavier aprovou o envio à main. Os registros não permitem avaliar o enquadramento nos dois monitores.
