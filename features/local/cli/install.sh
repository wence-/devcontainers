#! /usr/bin/env bash
set -ev

sudo DEBIAN_FRONTEND=noninteractive apt update -y
sudo DEBIAN_FRONTEND=noninteractive apt install -y bubblewrap socat file

CODEX_VERSION=0.177.4
DEVIN_VERSION=3000.17.16
CLAUDE_VERSION=2.1.336

echo "Installing codex ${CODEX_VERSION}"
curl -L -O "https://github.com/openai/codex/releases/download/rust-v${CODEX_VERSION}/openai_codex_cli_bin-${CODEX_VERSION}-py3-none-manylinux_2_17_x86_64.whl"
unzip openai_codex_cli_bin-${CODEX_VERSION}-py3-none-manylinux_2_17_x86_64.whl
rm codex_cli_bin/__init__.py
sudo mv ./codex_cli_bin /usr/bin/
sudo ln -s /usr/bin/codex_cli_bin/bin/codex /usr/bin/codex
rm -rf ./openai_codex_cli_bin-${CODEX_VERSION}-py3-none-manylinux_2_17_x86_64.whl ./openai_codex_cli_bin-${CODEX_VERSION}.dist-info/
codex completion bash | sudo tee /etc/bash_completion.d/codex

echo "Installing devin ${DEVIN_VERSION}"
curl -L "https://static.devin.ai/cli/3000.17.16/devin-${DEVIN_VERSION}-x86_64-unknown-linux.tar.gz" | sudo tar zxvC /usr
devin completion bash | sudo tee /etc/bash_completion.d/devin

# echo "Installing claude ${CLAUDE_VERSION}"
# curl -L -O "https://downloads.claude.ai/claude-code-releases/${CLAUDE_VERSION}/linux-x64/claude.zst"
# zstd -d -q -c claude.zst -o claude
# chmod 755 claude
# sudo mv claude /usr/bin/claude
# rm -f ./claude.zst
