set -g fish_key_bindings fish_vi_key_bindings

set -gx RUSTC_WRAPPER /usr/bin/sccache
set -gx EDITOR nvim
set -gx PNPM_HOME ~/.local/share/pnpm
set -gx PATH $PNPM_HOME ~/.local/bin $PATH ~/.cargo/bin ~/.dotnet/tools

source ~/.bash_aliases

starship init fish | source
zoxide init fish | source

function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
end

