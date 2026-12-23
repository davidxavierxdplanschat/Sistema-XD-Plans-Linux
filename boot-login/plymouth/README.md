# Plymouth XD Plans — David Xavier

Em 23/12/2026, Kubuntu 26.10, kernel 7.3.0-23-generic, raiz ext4, splash presente, kubuntu-logo em modo automático. David autorizou alterar somente o initramfs desse kernel. O protótipo xd-plans.script não tem logo.png, bar.png nem bar-track.png. O instalador usa two-step e os recursos locais de spinner com o PNG oficial como marca. O logo da BIOS permanece independente. O splash do Plasma não muda.

Na raiz do projeto, para esta configuração inicial específica, com autorização e espaço para duas cópias:

```bash
pkexec /bin/bash "$PWD/boot-login/plymouth/boot.sh" instalar
```

O script salva o estado e o initrd em /root/xd-boot-7.3.0-23-generic, compara os bytes, registra SHA-256 e mantém o tema original. Gera com mkinitramfs em arquivo separado, verifica o conteúdo e só então substitui o initrd. A seleção do Plymouth é global e valerá para futuras gerações. Os initrds dos kernels antigos ficam intactos.

Após salvar o trabalho, reinicie e confira a marca, o indicador e o login. A marca em tamanho nativo pode sofrer cortes em resolução baixa. Esc mostra mensagens. Se necessário, selecione o kernel 7.3.0-15-generic nas opções avançadas do GRUB. Para reverter, na raiz do projeto:

```bash
sudo bash boot-login/plymouth/boot.sh reverter
```

A reversão exige que os hashes ainda correspondam, restaura a seleção automática e o initrd anterior. Os arquivos do tema ficam inativos. Se o kernel tiver recebido outra atualização, não force a cópia antiga.

## Resultado local

Instalação concluída. Comparação e hash do backup passaram. lsinitramfs confirmou o link default.plymouth para xd-plans, o módulo two-step, o PNG da marca, o primeiro quadro e módulos do kernel. SHA-256 do arquivo instalado conferido. Após a instalação, a máquina reiniciou no kernel 7.3.0-23-generic e o serviço plymouth-start iniciou. A marca instalada corresponde ao PNG oficial. O [login no SDDM](../login-kubuntu.md) abriu a sessão. David Xavier aprovou o envio à main. Os registros não confirmam a aparência da animação. A reversão não foi testada em uso.
