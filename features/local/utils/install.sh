#! /usr/bin/env bash
set -ev

UV_VERSION=0.13.16
RUFF_VERSION=0.17.7
TY_VERSION=1.4.0
PIXI_VERSION=0.85.0

echo "Installing uv/uvx ${UV_VERSION}"
curl -L -O https://github.com/astral-sh/uv/releases/download/${UV_VERSION}/uv-x86_64-unknown-linux-gnu.tar.gz
curl -L -O https://github.com/astral-sh/uv/releases/download/${UV_VERSION}/uv-x86_64-unknown-linux-gnu.tar.gz.sha256
sha256sum --check uv-x86_64-unknown-linux-gnu.tar.gz.sha256
tar zxvf ./uv-x86_64-unknown-linux-gnu.tar.gz
sudo mv uv-x86_64-unknown-linux-gnu/{uv,uvx} /usr/bin/
rm -rf ./uv-x86_64-unknown-linux-gnu ./uv-x86_64-unknown-linux-gnu.tar.gz.sha256 ./uv-x86_64-unknown-linux-gnu.tar.gz
uv generate-shell-completion bash | sudo tee /etc/bash_completion.d/uv
uvx --generate-shell-completion bash | sudo tee /etc/bash_completion.d/uvx

echo "Installing ruff ${RUFF_VERSION}"
curl -L -O https://github.com/astral-sh/ruff/releases/download/${RUFF_VERSION}/ruff-x86_64-unknown-linux-gnu.tar.gz
curl -L -O https://github.com/astral-sh/ruff/releases/download/${RUFF_VERSION}/ruff-x86_64-unknown-linux-gnu.tar.gz.sha256
sha256sum --check ruff-x86_64-unknown-linux-gnu.tar.gz.sha256
tar zxvf ./ruff-x86_64-unknown-linux-gnu.tar.gz
sudo mv ruff-x86_64-unknown-linux-gnu/ruff /usr/bin
rm -rf ./ruff-x86_64-unknown-linux-gnu ./ruff-x86_64-unknown-linux-gnu.tar.gz ./ruff-x86_64-unknown-linux-gnu.tar.gz.sha256
ruff generate-shell-completion bash | sudo tee /etc/bash_completion.d/ruff

echo "Installing ty ${TY_VERSION}"
curl -L -O https://github.com/astral-sh/ty/releases/download/${TY_VERSION}/ty-x86_64-unknown-linux-gnu.tar.gz
curl -L -O https://github.com/astral-sh/ty/releases/download/${TY_VERSION}/ty-x86_64-unknown-linux-gnu.tar.gz.sha256
sha256sum --check ty-x86_64-unknown-linux-gnu.tar.gz.sha256
tar zxvf ./ty-x86_64-unknown-linux-gnu.tar.gz
sudo mv ty-x86_64-unknown-linux-gnu/ty /usr/bin
rm -rf ./ty-x86_64-unknown-linux-gnu ./ty-x86_64-unknown-linux-gnu.tar.gz ./ty-x86_64-unknown-linux-gnu.tar.gz.sha256
ty generate-shell-completion bash | sudo tee /etc/bash_completion.d/ty

echo "Installing pixi ${PIXI_VERSION}"
curl -L -O https://github.com/prefix-dev/pixi/releases/download/v${PIXI_VERSION}/pixi-x86_64-unknown-linux-musl.tar.gz
curl -L -O https://github.com/prefix-dev/pixi/releases/download/v${PIXI_VERSION}/pixi-x86_64-unknown-linux-musl.tar.gz.sha256
sha256sum --check pixi-x86_64-unknown-linux-musl.tar.gz.sha256
tar zxvf ./pixi-x86_64-unknown-linux-musl.tar.gz
sudo mv ./pixi /usr/bin
rm -rf ./pixi-x86_64-unknown-linux-musl.tar.gz ./pixi-x86_64-unknown-linux-musl.tar.gz.sha256
pixi completion --shell bash | sudo tee /etc/bash_completion.d/pixi
