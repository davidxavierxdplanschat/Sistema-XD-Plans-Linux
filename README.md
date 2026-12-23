# Sistema XD Plans Linux

![Logo de inicialização do Sistema XD Plans Linux](assets/logo-boot-matrix-xd.jpg)

**Sistema Operacional Linux XD** — um sistema baseado em **Debian/Kubuntu**, totalmente editável, enxuto, só com o necessário, e com o **design da XD Plans**.

Criado por **David Xavier** ([XD Plans](https://www.xdplans.com.br)) — sites, lojas virtuais, aplicativos e sistemas sob medida em São Paulo e Grande SP.

> **Gratuito e aberto.** O Sistema XD Plans Linux nasce público: qualquer pessoa pode baixar, estudar, usar e contribuir. O valor está no serviço, no suporte, na customização e no conhecimento — não em fechar o código.

---

## O que é

O Sistema XD Plans Linux é a evolução natural do PC de trabalho da XD Plans: em vez de apenas *usar* o Kubuntu, a gente *edita* o Kubuntu até ele virar um sistema próprio — leve, rápido, seguro e com identidade visual XD Plans do boot ao desktop.

Ele **não** é uma cópia de tudo que existe no Kubuntu. A proposta é o contrário:

- **Enxuto:** só o que é necessário para trabalhar bem. Menos pacotes, menos serviços rodando, menos superfície de ataque.
- **Performance:** sistema rápido é regra, não luxo. Se algo deixa o boot ou o desktop lento, esse algo precisa se justificar.
- **Segurança:** complexidade cria vulnerabilidade. Sistema simples, atualizado e auditável protege melhor.
- **Design XD Plans:** escuro/preto, vermelho XD, detalhes azul/roxo — identidade consistente na tela de boot, no login, no splash, na tela de bloqueio e no desktop.
- **Liberdade:** baseado em software livre (Debian, Ubuntu/Kubuntu, KDE Plasma). O código é seu, a máquina é sua, você pode mudar de rumo quando quiser.

## Base

| Camada | Base |
|---|---|
| Fundação | Debian |
| Distribuição | Kubuntu (Ubuntu + KDE Plasma) |
| Desktop | KDE Plasma |
| Tela de login | SDDM |
| Tela de boot | Plymouth |
| Splash e bloqueio | Plasma (ksplash / kscreenlocker) |

O Kubuntu é totalmente editável: temas, configurações e pacotes são arquivos abertos no sistema. É essa abertura que permite transformar a base em um sistema com identidade própria, sem precisar reinventar o kernel, os drivers ou o gerenciador de pacotes.

## A tela de inicialização — o que dá e o que não dá para trocar

Honestidade técnica, porque aqui mora uma confusão comum:

1. **O logo da placa-mãe (ex.: Colorful) é da BIOS/UEFI.** Ele aparece antes de qualquer sistema operacional carregar. **Não muda pelo Linux** — no máximo, algumas placas permitem trocar ou desativar essa imagem dentro das configurações da própria BIOS. Não é algo que este projeto controle.
2. **A tela de boot do Linux é exibida pelo Plymouth**. Na máquina de referência, o tema XD Plans substitui o kubuntu-logo.
3. **A tela de login é o SDDM** — fundo, tema e apresentação editáveis.
4. **O splash do Plasma e a tela de bloqueio** também são editáveis e fazem parte da identidade.

Ou seja: a placa-mãe continua se apresentando como Colorful; quem passa a se apresentar como **Sistema XD Plans Linux** é o sistema operacional, do Plymouth em diante.

## Melhorias de 23/12/2026

Na máquina de referência com Kubuntu 26.10 e Plasma 6.7.5, o sistema reiniciou com o kernel 7.3.0-23-generic. O Plymouth iniciou e o SDDM carregou o tema XD Plans, autenticou e abriu a sessão.

- **[Login sem desfoque e cabeçalho próprio](boot-login/login-kubuntu.md)** — uma cópia do tema Kubuntu mantém o fundo nítido e desloca a marca para a esquerda, deixando o centro livre para o relógio. O guia inclui prévia e reversão por etapa.
- **[Inicialização com a marca oficial](boot-login/plymouth/README.md)** — o tema usa o módulo `two-step` e a animação local do Plymouth. O instalador verifica a cópia de segurança e o conteúdo do novo initramfs antes da troca. É específico para o kernel indicado.
- **[Guia de boot e login](boot-login/passo-a-passo.md)** — reúne os procedimentos e a lista de verificação. O splash do Plasma ainda está incompleto.

Os registros confirmam a inicialização e o login. A aparência em cada monitor e a reversão em uso não foram verificadas pelos registros.

## O que já existe neste repositório

- `assets/` — artes de identidade: logo de boot estilo Matrix e fundo de login.
- `boot-login/` — pacote de customização de boot/login: passo a passo em português (um comando por bloco, backup primeiro, reversão de cada passo), tema Plymouth, splash do Plasma e artes de login/bloqueio.
- `AGENTS.md` — a configuração básica para agentes de código (Codex e outros) desenvolverem o sistema seguindo as regras da XD Plans.

## Roadmap

**Fase 1 — Identidade visual (boot e login)**
Logo de boot estilo Matrix, tema Plymouth do Sistema XD, fundo/tema do SDDM, splash do Plasma e tela de bloqueio com a mesma identidade. Tudo com backup e reversão.

**Fase 2 — Enxugar**
Auditar pacotes e serviços da base, remover o que não é necessário para o fluxo de trabalho XD Plans, medir tempo de boot e consumo antes/depois. Nada sai sem registro do porquê.

**Fase 3 — Apps padrão e fluxo de trabalho**
Definir o conjunto padrão de aplicativos (desenvolvimento, navegador, comunicação, mídia), atalhos, barra, ícones e configurações do Plasma prontas para trabalhar.

**Fase 4 — ISO própria**
Gerar uma imagem instalável do Sistema XD Plans Linux, para instalar do zero já com identidade, pacotes enxutos e configurações aplicadas — e compartilhar gratuitamente.

**Fase 5 — Comunidade e serviços**
Documentação para outros usuários, contribuições abertas e, para empresas, customização e suporte profissional pela XD Plans.

## Como contribuir

1. Abra uma *issue* descrevendo a ideia, o problema ou a melhoria.
2. Para código e temas, faça um *fork*, crie uma branch e abra um *pull request* explicando o que mudou e como testou.
3. Regras da casa: performance e segurança primeiro; nada de segredos, senhas ou dados pessoais no repositório; respeite copyright e as licenças da base; mudança em boot/login sempre com backup e caminho de reversão documentados.

## Licença

A licença do projeto será definida respeitando as licenças dos componentes da base (Debian, Kubuntu/Ubuntu, KDE Plasma e demais pacotes), que são software livre. Nenhuma parte deste projeto pretende fechar o que nasceu aberto. Artes e marca XD Plans pertencem à XD Plans; o uso da marca em distribuições derivadas deve ser combinado previamente.

## Créditos

**David Xavier — XD Plans**
Sites, lojas virtuais, aplicativos e sistemas sob medida.
🌐 https://www.xdplans.com.br
