set -g fish_key_bindings fish_vi_key_bindings

set -gx RUSTC_WRAPPER /usr/bin/sccache
set -gx EDITOR nvim
set -gx PNPM_HOME ~/.local/share/pnpm
set -gx PATH $PNPM_HOME ~/.local/bin $PATH ~/.cargo/bin

source ~/.bash_aliases

starship init fish | source
zoxide init fish | source

