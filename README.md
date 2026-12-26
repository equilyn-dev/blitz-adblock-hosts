# blitz-adblock-hosts

Lista de domínios de anúncios usados pelo app de desktop do Blitz (Windows), para bloquear pelo arquivo `hosts`.

> **Projeto não oficial**, sem ligação com o Blitz. Bloquear anúncios pode contrariar os termos de uso do app. Se quiser apoiar os desenvolvedores, a forma oficial de remover anúncios é o Blitz Premium.

## Por que uma lista própria?

O Blitz carrega os anúncios por um sistema de leilão (Aditude + Prebid) que chama **centenas de empresas de propaganda**. Listas genéricas costumam deixar passar parte delas. Esta lista foi levantada a partir dos endereços que o próprio app acessou.

O ponto principal é o `aditude.io`, que carrega o sistema de anúncios.

## Tem vírus?

**Não.** O projeto é só texto: não tem `.exe` nem nada escondido. Dá para abrir qualquer arquivo aqui no GitHub ou no Bloco de Notas e ler o que ele faz.

- `instalar.ps1` cria um backup do arquivo hosts, adiciona os domínios de propaganda apontando para `0.0.0.0` (ou seja, para lugar nenhum) e limpa o cache de DNS.
- `desinstalar.ps1` restaura o backup.
- Nenhum dos scripts baixa nada da internet, instala programas ou envia dados.

O Windows pode mostrar um aviso de segurança ao rodar o script, como faz com qualquer script baixado. Alguns antivírus também desconfiam de programas que mexem no arquivo hosts. Os dois avisos são normais: aqui o hosts só é usado para bloquear propaganda, sem redirecionar nenhum site.

## Como usar

1. Baixe o repositório (**Code → Download ZIP**) e extraia.
2. Abra o **Terminal (Administrador)** na pasta extraída.
3. Rode:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\instalar.ps1
   ```
4. Feche o Blitz **por completo** (inclusive o ícone perto do relógio) e abra de novo.

O script faz um backup em `C:\Windows\System32\drivers\etc\hosts.backup-antes-blitz` antes de mexer, e não duplica domínios que já estão no seu hosts.

## Como desfazer

```powershell
powershell -ExecutionPolicy Bypass -File .\desinstalar.ps1
```

## Quer bloquear ainda mais?

Junte com a lista do [StevenBlack/hosts](https://github.com/StevenBlack/hosts), que tem cerca de 90 mil domínios de anúncios e malware. Logo depois de instalar, o Windows pode demorar alguns minutos para carregar uma lista desse tamanho.

## Observações

- O bloqueio vale para o computador inteiro, então esses anúncios também somem nos navegadores.
- Podem sobrar espaços vazios onde os anúncios ficavam.
- Se aparecer um anúncio novo, abra uma *issue* com o domínio.
