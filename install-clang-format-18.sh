#!/usr/bin/env bash
set -euo pipefail

# Проверка версии ОС
if [[ "$(lsb_release -cs)" != "jammy" ]]; then
    echo "Ошибка: скрипт предназначен только для Ubuntu 22.04 (Jammy)."
    exit 1
fi

echo "Установка clang-format-18 на Ubuntu 22.04..."

# Создаём каталог для ключей
sudo install -d -m 0755 /etc/apt/keyrings

# Скачиваем и добавляем GPG-ключ LLVM
echo "Добавляем GPG-ключ LLVM..."
wget -q -O - https://apt.llvm.org/llvm-snapshot.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/llvm-archive-keyring.gpg

# Добавляем репозиторий LLVM для clang-format-18
REPO_FILE="/etc/apt/sources.list.d/llvm.list"
echo "Добавляем репозиторий LLVM..."
echo "deb [signed-by=/etc/apt/keyrings/llvm-archive-keyring.gpg] http://apt.llvm.org/jammy llvm-toolchain-jammy-18 main" | sudo tee "$REPO_FILE"

# Обновляем список пакетов
echo "Обновляем списки пакетов..."
sudo apt update

# Устанавливаем clang-format-18
echo "Устанавливаем пакет clang-format-18..."
sudo apt install -y clang-format-18

# Опционально: создаём симлинк clang-format по умолчанию
read -p "Создать симлинк /usr/bin/clang-format -> clang-format-18? (y/n): " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
    sudo ln -sf /usr/bin/clang-format-18 /usr/bin/clang-format
    echo "Симлинк создан."
fi

# Проверка установки
echo "Проверяем версию:"
clang-format-18 --version

echo "Готово! clang-format-18 установлен."