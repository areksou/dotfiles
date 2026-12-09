#!/usr/bin/env bash
set -euo pipefail

read -rp "Username: " USERNAME
read -rp "Git Username: " NAME
read -rp "Git E-mail: " EMAIL

USER_HOME="/Users/${USERNAME}"
GIT_DIR="${USER_HOME}/.config/git"
sudo mkdir -p "${GIT_DIR}"

git config --file ./gitconfig "user.name" "${NAME}"
git config --file ./gitconfig "user.email" "${EMAIL}"
git config --file ./gitconfig "core.editor" "nvim"

sudo mv ./gitconfig "${GIT_DIR}/gitconfig"

# Adjust permissions
sudo chown -R "${USERNAME}" "${GIT_DIR}"
