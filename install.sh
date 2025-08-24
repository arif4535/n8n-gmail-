#!/bin/bash

# ==========================
# n8n + Ollama Auto Installer
# ==========================

WORKFLOW_JSON="project.json"
OS="$(uname -s)"
echo "[INFO] İşletim sistemi: $OS"

# n8n’in hangi klasörü kullanacağı sabitleniyor
export N8N_USER_FOLDER="$HOME/.n8n"
export N8N_RUNNERS_ENABLED=true
export DB_SQLITE_POOL_SIZE=5

echo "[INFO] n8n user folder: $N8N_USER_FOLDER"
echo "[INFO] Task runners ve DB pool ayarlandı."

install_linux() {
  echo "[INFO] Linux kurulumu başlatılıyor..."
  sudo apt update -y
  sudo apt install -y curl wget unzip jq -y
  if ! command -v node &> /dev/null; then
      echo "[INFO] Node.js kuruluyor..."
      curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
      sudo apt install -y nodejs
  fi
  if ! command -v n8n &> /dev/null; then
      echo "[INFO] n8n kuruluyor..."
      sudo npm install -g n8n
  fi
  if ! command -v ollama &> /dev/null; then
      echo "[INFO] Ollama kuruluyor..."
      curl -fsSL https://ollama.com/download/OllamaSetup.sh | sh
  fi
}

install_mac() {
  echo "[INFO] macOS kurulumu başlatılıyor..."
  if ! command -v brew &> /dev/null; then
      echo "[INFO] Homebrew kuruluyor..."
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  brew install node
  if ! command -v n8n &> /dev/null; then
      echo "[INFO] n8n kuruluyor..."
      npm install -g n8n
  fi
  if ! command -v ollama &> /dev/null; then
      echo "[INFO] Ollama kuruluyor..."
      brew install ollama/tap/ollama
  fi
}

case "$OS" in
  Linux*)     install_linux ;;
  Darwin*)    install_mac ;;
  *)          echo "[HATA] Bu işletim sistemi desteklenmiyor."; exit 1 ;;
esac

# Eski n8n işlemleri kapat
echo "[INFO] Çalışan n8n işlemleri kapatılıyor..."
pkill -f "n8n" || true
sleep 2

# Workflow import (n8n kapalıyken)
if [ -f "$WORKFLOW_JSON" ]; then
  echo "[INFO] Proje import ediliyor..."
  n8n import:workflow --input="$WORKFLOW_JSON"
else
  echo "[UYARI] $WORKFLOW_JSON bulunamadı, workflow import edilmedi."
fi

# n8n başlat
echo "[INFO] n8n başlatılıyor..."
nohup n8n > n8n.log 2>&1 &

# n8n hazır olana kadar bekle
echo "[INFO] n8n’in ayağa kalkması bekleniyor..."
until curl -s http://localhost:5678 > /dev/null; do
  sleep 3
done

# Tarayıcıda aç
echo "[INFO] Tarayıcı açılıyor..."
xdg-open http://localhost:5678 2>/dev/null || open http://localhost:5678 2>/dev/null

echo "[INFO] Kurulum ve workflow import tamamlandı! 🎉"

