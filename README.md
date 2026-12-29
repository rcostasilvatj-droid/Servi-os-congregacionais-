# Serviços Congregacionais

Aplicativo para organizar e apoiar as atividades da congregação. Funciona sem internet e guarda os dados **só no aparelho** de quem usa.

**Uso voluntário · código aberto (MIT) · sem fins comerciais · para as congregações que quiserem usar.**

## Módulos

| Módulo | O que faz |
|---|---|
| 👥 **Grupo de Campo** | Relatório mensal do grupo (publicadores e pioneiros), pastoreio por família, histórico, envio do relatório ao secretário por arquivo |
| 🗂️ **Secretário** | Junta os relatórios de todos os grupos, relatório da congregação, cadastro de grupos e irmãos, **assistência às reuniões** (por semana, com médias), **cartão S-21** de cada publicador em PDF um por um ou todos de uma vez (o secretário importa o formulário original; ele não vem no app), resumo do ano de serviço |
| 📚 **Publicações** | Pedidos de publicações dos irmãos e lista para fazer o pedido |
| 📍 **Territórios** | Cadastro com a foto do cartão e o link do mapa, saídas de campo (dia, período, dirigente), mensagem pronta para o WhatsApp, mapa da congregação, alerta de território parado e registro em PDF |

Relatórios saem em **PDF ou imagem**. Os dados são trocados entre irmãos por **arquivo** (ex.: pelo WhatsApp) — não existe servidor e nenhum dado dos irmãos vai para a internet.

## Como usar

- **Android:** instale o APK (gerado com o `build-apk.sh`, veja abaixo).
- **Computador, iPhone e Android pelo navegador (PWA):** https://rcostasilvatj-droid.github.io/Servi-os-congregacionais-/ (publicado da pasta `www` pelo branch `gh-pages`).
  No iPhone, abra no Safari e toque em **Compartilhar › Adicionar à Tela de Início** — sem isso o iOS pode apagar os dados salvos depois de alguns dias sem uso.

> ⚠️ Os dados ficam só no aparelho. Use **Config › Exportar backup** com frequência e sempre antes de atualizar o app.

Também tem: lembrete de backup, senha opcional para abrir o app, lembrete de relatório pelo WhatsApp e transferência de irmão entre congregações por arquivo.

## Estrutura

```
www/                  o app inteiro (index.html, manifest, service worker, ícones)
android/              projeto Android (Capacitor 8)
build-apk.sh          gera o APK no Linux (Ubuntu/Xubuntu)
capacitor.config.json
```

## Gerar o APK (Linux)

```bash
bash build-apk.sh
```

Para o APK já sair com o formulário S-21, coloque o PDF original na pasta `privado/` antes de gerar (ela não vai para o GitHub).

Na primeira vez o script instala o Java 21, o Android SDK e as dependências (`npm install`). O APK sai como `ServicosCongregacionais.apk`.

Versão: **1.7**. A cada APK novo só o número do *build* (`versionCode` em `android/app/build.gradle`) aumenta.

## Licença

[MIT](LICENSE) — by Ricardo Silva · Rimivo
