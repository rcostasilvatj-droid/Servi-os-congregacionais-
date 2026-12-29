# Regras do projeto — Serviços Congregacionais

App de uso voluntário, código aberto (MIT), sem fins comerciais. Autor: Ricardo Silva (Rimivo).

## Como trabalhar
- Trabalhe em um branch próprio e abra Pull Request. **Nunca faça push ou merge no `main` sem autorização explícita do Ricardo** — o `main` publica o PWA no GitHub Pages automaticamente.
- Investigue antes de mudar. Não reescreva o que já funciona sem justificar.
- Teste antes de dizer que funciona (navegador automático em telas de 360 e 390 px). Diga claramente o que foi e o que não foi testado.
- Explique as mudanças em português simples: o Ricardo está aprendendo programação.

## Dados e privacidade
- Os dados ficam **só no aparelho** (localStorage, chave `relatorioGrupo.v1` — não mude a chave, senão os usuários perdem os dados).
- Toda mudança no formato dos dados passa pela função `migrar()` e precisa manter compatibilidade com backups antigos.
- Fotos dos cartões de território ficam no IndexedDB (banco `servicosCongregacionais`, store `imgs`), não no localStorage; o backup leva as fotos em `terrFotos`.
- Importar nunca apaga: sempre junta (merge).
- **Nunca coloque nomes reais de irmãos, congregações ou territórios no código.** Use exemplos genéricos.

## Versão
- A versão do app fica **1.7**. A cada APK novo aumente só o `versionCode` em `android/app/build.gradle` e o "build N" da constante `VERSAO_APP` (`www/index.html`).
- A cada mudança no `www`, mude a constante `VERSAO` em `www/sw.js`, para os aparelhos receberem a versão nova.

## Estrutura
- `www/index.html` — o app inteiro (HTML + CSS + JS num arquivo só, sem dependências externas)
- `www/sw.js`, `www/manifest.webmanifest`, `www/icons/` — PWA
- `android/` — projeto Capacitor 8; `build-apk.sh` gera o APK no Linux
