#!/usr/bin/env bash
# リ研工業 全作品ランチャー（Linux版）インストーラー
# 使い方: curl -fsSL https://morinokum.github.io/my-website/install-launcher.sh | bash
set -e

APP_NAME="RikenLauncher.AppImage"
URL="https://drive.usercontent.google.com/download?id=1To5_3vn63sY4WSmO1QPExX0IVF-BTgTx&export=download&confirm=t"
INSTALL_DIR="${HOME}/.local/opt/riken-launcher"
BIN_PATH="${INSTALL_DIR}/${APP_NAME}"
DESKTOP_DIR="${HOME}/.local/share/applications"

echo "== 全作品ランチャー（Linux版）をインストールします =="
mkdir -p "${INSTALL_DIR}" "${DESKTOP_DIR}"

echo "ダウンロード中..."
curl -fL --progress-bar -o "${BIN_PATH}.tmp" "${URL}"
mv "${BIN_PATH}.tmp" "${BIN_PATH}"
chmod +x "${BIN_PATH}"

cat > "${DESKTOP_DIR}/riken-launcher.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=全作品ランチャー
Comment=リ研工業の全作品（ブラウザゲーム・アプリ）をまとめて起動できるランチャー
Exec="${BIN_PATH}" %U
Terminal=false
Categories=Game;Utility;
DESKTOP

echo ""
echo "インストール完了！"
echo "  本体: ${BIN_PATH}"
echo "  アプリメニューに「全作品ランチャー」が登録されました"
echo "  ターミナルから起動する場合: \"${BIN_PATH}\""
