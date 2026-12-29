#!/usr/bin/env bash
# Gera o APK do "Serviços Congregacionais" no Linux (Xubuntu/Ubuntu).
# Uso:  bash build-apk.sh
set -euo pipefail
cd "$(dirname "$0")"
RAIZ="$PWD"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"

echo ""
echo "== 1/5  Verificando programas (Java 21, unzip, curl) =="
precisa=()
command -v unzip >/dev/null 2>&1 || precisa+=(unzip)
command -v curl  >/dev/null 2>&1 || precisa+=(curl)
ls -d /usr/lib/jvm/java-21-openjdk-* >/dev/null 2>&1 || precisa+=(openjdk-21-jdk)
if [ ${#precisa[@]} -gt 0 ]; then
  echo "Instalando: ${precisa[*]}  (vai pedir a sua senha)"
  sudo apt-get update
  sudo apt-get install -y "${precisa[@]}"
fi
JAVA_HOME="$(ls -d /usr/lib/jvm/java-21-openjdk-* | head -1)"
export JAVA_HOME PATH="$JAVA_HOME/bin:$PATH"
echo "Java: $JAVA_HOME"

echo ""
echo "== 2/5  Android SDK em $SDK =="
SM="$SDK/cmdline-tools/latest/bin/sdkmanager"
if [ ! -x "$SM" ]; then
  mkdir -p "$SDK/cmdline-tools"
  tmp="$(mktemp -d)"
  ok=0
  for v in 13114758 11076708; do
    if curl -fL -o "$tmp/ct.zip" "https://dl.google.com/android/repository/commandlinetools-linux-${v}_latest.zip"; then ok=1; break; fi
  done
  [ "$ok" = 1 ] || { echo "ERRO: não consegui baixar as ferramentas do Android. Verifique a internet."; exit 1; }
  unzip -q "$tmp/ct.zip" -d "$tmp"
  rm -rf "$SDK/cmdline-tools/latest"
  mv "$tmp/cmdline-tools" "$SDK/cmdline-tools/latest"
  rm -rf "$tmp"
fi

echo ""
echo "== 3/5  Aceitando licenças e instalando plataforma Android 36 (pode demorar) =="
yes | "$SM" --sdk_root="$SDK" --licenses >/dev/null || true
"$SM" --sdk_root="$SDK" "platform-tools" "platforms;android-36" "build-tools;35.0.0"

echo ""
echo "== 4/5  Copiando o app (pasta www) para dentro do projeto Android =="
# Num clone novo do GitHub faltam as dependências e os arquivos gerados do Capacitor: instala e gera.
if [ ! -d node_modules/@capacitor/android ] || [ ! -f android/app/src/main/assets/capacitor.config.json ]; then
  command -v npm >/dev/null 2>&1 || { echo "Instalando Node.js e npm (vai pedir a sua senha)"; sudo apt-get update; sudo apt-get install -y nodejs npm; }
  npm install
  npx cap sync android
fi
mkdir -p android/app/src/main/assets/public
cp -r www/. android/app/src/main/assets/public/
cp capacitor.config.json android/app/src/main/assets/capacitor.config.json
# Formulário S-21 (opcional): se houver um PDF na pasta "privado", ele vai dentro do APK. Essa pasta não vai para o GitHub.
DEST_S21="android/app/src/main/assets/public/formulario"
rm -rf "$DEST_S21"
S21="$(find privado -maxdepth 1 -type f -iname '*s*21*.pdf' 2>/dev/null | sort | head -1 || true)"
if [ -n "$S21" ]; then
  mkdir -p "$DEST_S21"
  cp "$S21" "$DEST_S21/s21.pdf"
  echo "Formulário S-21 incluído no APK: $S21"
else
  echo "Sem formulário S-21 na pasta privado: o secretário escolhe o PDF dentro do app."
fi
echo "sdk.dir=$SDK" > android/local.properties

echo ""
echo "== 5/5  Compilando o APK (a 1ª vez baixa o Gradle e demora alguns minutos) =="
cd android
chmod +x gradlew
./gradlew assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk "$RAIZ/ServicosCongregacionais.apk"

echo ""
echo "PRONTO!  APK gerado em:  $RAIZ/ServicosCongregacionais.apk"
