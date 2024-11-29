#! /usr/bin/env bash
set -ev

cat <<\EOF >> /home/coder/.bashrc
install_atuin() {
    echo "Setup for atuin"
    source /usr/local/share/blesh/ble.sh --noattach
    [[ ! ${BLE_VERSION-} ]] || ble-attach
    [[ ! ${BLE_VERSION-} ]] || eval "$(atuin init bash)"
}
EOF
cat <<\EOF >> /home/coder/.bashrc
# disable sccache for rust
unset RUSTC_WRAPPER
EOF


RG_VERSION=15.2.0
FD_VERSION=10.5.0
ATUIN_VERSION=18.23.0

echo "Installing ripgrep ${RG_VERSION}"
curl -L -O https://github.com/BurntSushi/ripgrep/releases/download/${RG_VERSION}/ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz
curl -L -O https://github.com/BurntSushi/ripgrep/releases/download/${RG_VERSION}/ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz.sha256
sha256sum --check ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz.sha256
tar zxvf ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz
sudo mv ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl/rg /usr/bin/rg
rm -rf ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz.sha256 ripgrep-${RG_VERSION}-x86_64-unknown-linux-musl.tar.gz
rg --generate=complete-bash | sudo tee /etc/bash_completion.d/rg

echo "Installing fd ${FD_VERSION}"
curl -L -O https://github.com/sharkdp/fd/releases/download/v${FD_VERSION}/fd-v${FD_VERSION}-x86_64-unknown-linux-gnu.tar.gz
tar zxvf fd-v${FD_VERSION}-x86_64-unknown-linux-gnu.tar.gz
sudo mv fd-v${FD_VERSION}-x86_64-unknown-linux-gnu/fd /usr/bin/fd
rm -rf fd-v${FD_VERSION}-x86_64-unknown-linux-gnu fd-v${FD_VERSION}-x86_64-unknown-linux-gnu.tar.gz
fd --gen-completions bash | sudo tee /etc/bash_completion.d/fd

echo "Installing atuin ${ATUIN_VERSION}"
curl -L -O https://github.com/atuinsh/atuin/releases/download/v${ATUIN_VERSION}/atuin-x86_64-unknown-linux-gnu.tar.gz
curl -L -O https://github.com/atuinsh/atuin/releases/download/v${ATUIN_VERSION}/atuin-x86_64-unknown-linux-gnu.tar.gz.sha256
sha256sum --check atuin-x86_64-unknown-linux-gnu.tar.gz.sha256
tar zxvf ./atuin-x86_64-unknown-linux-gnu.tar.gz
sudo mv atuin-x86_64-unknown-linux-gnu/atuin /usr/bin/atuin
rm -rf ./atuin-x86_64-unknown-linux-gnu.tar.gz ./atuin-x86_64-unknown-linux-gnu.tar.gz.sha256 atuin-x86_64-unknown-linux-gnu
atuin gen-completions --shell bash | sudo tee /etc/bash_completion.d/atuin

echo "Installing ble.sh"
curl -fL https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly-20250321+d56c7d2.tar.xz | tar xJf -
rm -rf /usr/local/share/blesh
mkdir -p /usr/local/share/blesh
cp -Rf ble-nightly-20250321+d56c7d2/. /usr/local/share/blesh/
rm -rf ble-nightly-20250321+d56c7d2
