# AGENTS.md — Sistema XD Plans Linux

Configuração básica para agentes de código (Codex e outros) desenvolverem o **Sistema XD Plans Linux** junto com o David Xavier.

Leia este arquivo inteiro e o `README.md` antes de qualquer alteração.

## Contexto do projeto

- Sistema operacional baseado em **Debian/Kubuntu** (Ubuntu + KDE Plasma), totalmente editável.
- Proposta: enxuto, só com o necessário, rápido, seguro e com o **design da XD Plans** (escuro/preto, vermelho XD, detalhes azul/roxo).
- **Gratuito e público.** O repositório é aberto; o valor está em serviço, suporte, customização e conhecimento.
- Criador: **David Xavier (XD Plans)** — créditos sempre em nome dele.
- Máquina de referência do David: Kubuntu 26.10, KDE Plasma, dois monitores, tema escuro, placa-mãe Colorful, i5-12400F, RX 6600 8 GB, Samsung 9100 Pro 1 TB, 24 GB RAM.
- Frentes atuais: identidade de boot/login (Plymouth, SDDM, splash, bloqueio), depois enxugar pacotes, apps padrão e, no futuro, ISO própria.

## Verdades técnicas que não se negociam

- O logo da placa-mãe (Colorful) é da **BIOS/UEFI**: não muda pelo Linux. Nunca prometa trocar isso pelo sistema.
- O que se troca pelo sistema: **Plymouth** (boot, tema XD Plans na máquina de referência), **SDDM** (login), **splash do Plasma** e **tela de bloqueio** (kscreenlocker).
- Plymouth é o passo de maior risco (tela preta, LUKS, initramfs). Só com backup, tema atual anotado e reversão testável.

## Regras do David

1. **Performance e segurança primeiro.** Sistema lento ou complexo sem justificativa não entra. Complexidade cria vulnerabilidade.
2. **Não invente dados.** Nada de números, resultados, compatibilidades ou promessas sem verificação. Se não sabe, diga que não sabe e como conferir.
3. **Copyright e licenças:** respeite as licenças da base (Debian/Kubuntu/KDE). Não copie arte, logo ou texto de terceiros sem direito de uso. A marca XD Plans é da XD Plans.
4. **Código e configuração limpos e legíveis**, comentados em português quando ajudar quem lê.
5. **Backup e reversão antes de mexer no boot/login.** Toda alteração em Plymouth, SDDM, splash ou bloqueio precisa de: estado atual registrado, backup, passo de aplicação e passo de reversão documentados.
6. **Nunca segredos no repositório:** senhas, chaves, tokens, dados pessoais ou de clientes jamais entram em commit. `.gitignore` bem feito desde o início.
7. **Comandos prontos para copiar e colar**, um por bloco de código, completos, sem placeholders. O David executa no PC dele e reporta a saída.
8. **Um passo de cada vez.** Não empilhe alterações de boot: aplique, reinicie/teste, confirme, só então avance.
9. **Nada destrutivo sem confirmação explícita** (remover pacotes, apagar configurações, mexer em partição/initramfs).
10. **Não publique nada** (release, ISO, post) sem aprovação explícita do David.

## Arquitetura

| Frente | Onde vive | Observações |
|---|---|---|
| Boot (Plymouth) | temas em `/usr/share/plymouth/themes/`, seleção via `update-alternatives` no Ubuntu/Kubuntu, `update-initramfs -u` | Maior risco; conferir `splash` em `/proc/cmdline`; Esc mostra mensagens de boot |
| Login (SDDM) | temas em `/usr/share/sddm/themes/`, config em `/etc/sddm.conf.d/` | Fundo precisa ser legível antes do login (fora da home, ex.: `/usr/share/backgrounds/`) |
| Splash do Plasma | `~/.local/share/plasma/look-and-feel/`, `ksplashrc` | Depende da versão do Plasma (5 × 6) |
| Tela de bloqueio | `kscreenlockerrc` (Greeter/Wallpaper) via `kwriteconfig6`/`kwriteconfig5` | Testar com `loginctl lock-session` |
| Pacotes | `apt`/`.deb`, listas documentadas no repo | Registrar o porquê de cada remoção/adição |
| Artes | `assets/` neste repositório | Logo de boot Matrix, fundos de login; dimensões documentadas |

Estrutura do repositório:

- `README.md` — apresentação pública do sistema.
- `AGENTS.md` — este arquivo.
- `assets/` — artes de identidade (logo de boot, fundos).
- `boot-login/` — pacote de customização de boot/login com passo a passo, tema Plymouth e splash.
- Novas frentes ganham pasta própria com README curto explicando objetivo, estado e reversão.

## Como trabalhar

1. Leia `README.md` e este `AGENTS.md` por completo.
2. Confirme o estado real da máquina antes de propor comandos (versão do Kubuntu/Plasma, tema SDDM atual, tema Plymouth atual). Não chute caminhos que dependem de versão.
3. Proponha a menor alteração que resolve o passo atual, com backup e reversão.
4. Entregue comandos exatos, um por bloco, dizendo o que o sucesso parece (saída esperada, tela esperada).
5. Aguarde o David executar e reportar; só avance com a confirmação dele.
6. Documente no repositório o que foi aplicado e como reverter. Commits claros, em português.
7. Nunca afirme que algo funcionou sem o teste real (reiniciar, bloquear a tela, abrir o login). "Aplicado" e "testado" são coisas diferentes.

## Formato de relatório

Ao concluir uma etapa, reporte neste formato:

```
Etapa: <nome>
O que foi alterado: <arquivos/configurações>
Backup: <onde ficou>
Como reverter: <comando ou passo>
Teste realizado: <o que foi testado e resultado>
Pendências/riscos: <o que falta ou pode dar errado>
Próximo passo sugerido: <um passo só>
```

## Prompt pronto para o Codex

Copie e cole no Codex, na pasta do repositório clonado no PC:

```text
Leia o AGENTS.md e o README.md deste repositório por completo antes de qualquer alteração.
Você vai me ajudar a desenvolver o Sistema XD Plans Linux: sistema baseado em Debian/Kubuntu,
enxuto, rápido, seguro, gratuito, público e com design XD Plans (escuro/preto, vermelho XD).
Regras: performance e segurança primeiro; não invente dados; respeite copyright e as licenças
da base; nunca segredos no repositório; backup e reversão documentados antes de mexer em
Plymouth, SDDM, splash ou tela de bloqueio; um passo de cada vez, com comandos exatos prontos
para eu copiar e colar, dizendo o que o sucesso parece; nada destrutivo sem minha confirmação;
não publique nada sem minha aprovação. Lembre: o logo da placa-mãe é da BIOS/UEFI e não muda
pelo Linux; o que trocamos é Plymouth, SDDM, splash e bloqueio. Ao concluir cada etapa,
reporte no formato do AGENTS.md e nunca afirme sucesso sem teste real.
Comece confirmando o estado atual da minha máquina (versões e temas ativos) antes de propor
qualquer alteração.
```

## Registro e envio à main

Comente em português as decisões e precauções no código de cada atualização. Resuma as melhorias no README.md principal. Para procedimentos detalhados, crie arquivos Markdown na pasta correspondente e inclua links relativos no README.md principal.

Documente cada etapa neste repositório, incluindo tentativas, resultados e pendências. Só envie as alterações à branch `main` depois do teste real da etapa e da aprovação explícita do David. Mantenha backups e dados pessoais fora do Git.
