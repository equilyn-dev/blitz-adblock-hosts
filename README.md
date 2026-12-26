# blitz-adblock-hosts

Lista de domínios de anúncios usados pelo app de desktop do Blitz (Windows), para bloquear pelo arquivo `hosts`.

> **Projeto não oficial**, sem ligação com o Blitz. Bloquear anúncios pode contrariar os termos de uso do app. Se quiser apoiar os desenvolvedores, a forma oficial de remover anúncios é o Blitz Premium.

## Por que uma lista própria?

O Blitz carrega os anúncios por um sistema de leilão (Aditude + Prebid) que chama **centenas de empresas de propaganda**. Listas genéricas costumam deixar passar parte delas. Esta lista foi levantada a partir dos endereços que o próprio app acessou.

O ponto principal é o `aditude.io`, que carrega o sistema de anúncios.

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
