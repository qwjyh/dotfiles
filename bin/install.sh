#!/usr/bin/bash
set -eu

# =========================================================
# check executing location
# =========================================================
# if [ ! -d "bin" -a ! -d "dotfiles" ]; then
# 	echo "Wrong execution location"
# 	echo "Please run this script on dotfiles root folder."
# 	exit 1
# fi
# TODO: check git in path
cd "$(git rev-parse --show-toplevel)"

config_dir=${XDG_CONFIG_HOME:-~/.config}

# =========================================================
# links
# =========================================================
mkdir -p "$config_dir"/fish
ln -sf "$(pwd)/dotfiles/fish/config.fish" "$config_dir"/fish/config.fish
ln -sf "$(pwd)/dotfiles/fish/functions/zmx-select.fish" "$config_dir"/fish/functions/zmx-select.fish
ln -sf "$(pwd)/dotfiles/starship/starship.toml" "$config_dir"/starship.toml
ln -sf "$(pwd)/dotfiles/tmux.conf" ~/.tmux.conf

[ -f ~/.bashrc -a ! -h ~/.bashrc ] && mv ~/.bashrc{,.orig}
[ -f ~/.bash_profile -a ! -h ~/.bash_profile ] && mv ~/.bash_profile{,.orig}
ln -sf "$(pwd)/dotfiles/bash/bashrc" ~/.bashrc
ln -sf "$(pwd)/dotfiles/bash/bash_profile" ~/.bash_profile

# ln -s $(pwd)/dotfiles/neovim "$config_dir"/nvim
mkdir -p "$config_dir"/nvim
ln -sf "$(pwd)/dotfiles/neovim/init.lua" "$config_dir"/nvim/init.lua
mkdir -p "$config_dir"/nvim/lua
ln -sf "$(pwd)/dotfiles/neovim/lua/lualine_setup.lua" "$config_dir"/nvim/lua/lualine_setup.lua
ln -sf "$(pwd)/dotfiles/neovim/lua/term_powershell.lua" "$config_dir"/nvim/lua/term_powershell.lua
ln -sf "$(pwd)/dotfiles/neovim/lua/lsp_config.lua" "$config_dir"/nvim/lua/lsp_config.lua
ln -sf "$(pwd)/dotfiles/neovim/lua/pluto_nvim.lua" "$config_dir"/nvim/lua/pluto_nvim.lua
ln -sf "$(pwd)/dotfiles/neovim/lua/tinymist_status.lua" "$config_dir"/nvim/lua/tinymist_status.lua
touch "$(pwd)/dotfiles/neovim/lua/local_settings.lua"
ln -sf "$(pwd)/dotfiles/neovim/lua/local_settings.lua" "$config_dir"/nvim/lua/local_settings.lua
mkdir -p "$config_dir"/nvim/after/lsp
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/lua_ls.lua" "$config_dir"/nvim/after/lsp/lua_ls.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/julials.lua" "$config_dir"/nvim/after/lsp/julials.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/powershell_es.lua" "$config_dir"/nvim/after/lsp/powershell_es.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/rust_analyzer.lua" "$config_dir"/nvim/after/lsp/rust_analyzer.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/tinymist.lua" "$config_dir"/nvim/after/lsp/tinymist.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/satysfi_ls.lua" "$config_dir"/nvim/after/lsp/satysfi_ls.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/jetls.lua" "$config_dir"/nvim/after/lsp/jetls.lua
ln -sf "$(pwd)/dotfiles/neovim/after/lsp/clangd.lua" "$config_dir"/nvim/after/lsp/clangd.lua
mkdir -p "$config_dir"/nvim/after/ftplugin
ln -sf "$(pwd)/dotfiles/neovim/after/ftplugin/satysfi.lua" "$config_dir"/nvim/after/ftplugin/satysfi.lua
ln -sf "$(pwd)/dotfiles/neovim/after/ftplugin/tex.lua" "$config_dir"/nvim/after/ftplugin/tex.lua
ln -sf "$(pwd)/dotfiles/neovim/after/ftplugin/typst.lua" "$config_dir"/nvim/after/ftplugin/typst.lua
ln -sf "$(pwd)/dotfiles/neovim/after/ftplugin/org.lua" "$config_dir"/nvim/after/ftplugin/org.lua
mkdir -p "$config_dir"/nvim/after/queries/satysfi
curl -o "$config_dir"/nvim/after/queries/satysfi/highlights.scm https://raw.githubusercontent.com/monaqa/tree-sitter-satysfi/master/queries/highlights.scm
curl -o "$config_dir"/nvim/after/queries/satysfi/indents.scm https://raw.githubusercontent.com/monaqa/tree-sitter-satysfi/master/queries/indents.scm
curl -o "$config_dir"/nvim/after/queries/satysfi/matchup.scm https://raw.githubusercontent.com/monaqa/tree-sitter-satysfi/master/queries/matchup.scm
mkdir -p "$config_dir"/nvim/after/queries/julia
ln -sf "$(pwd)/dotfiles/neovim/after/queries/julia/injections.scm" "$config_dir"/nvim/after/queries/julia/injections.scm
mkdir -p "$config_dir"/nvim/luasnippets
ln -sf "$(pwd)/dotfiles/neovim/luasnippets/all.lua" "$config_dir"/nvim/luasnippets/all.lua
mkdir -p "$config_dir"/nvim/luasnippets/satysfi
ln -sf "$(pwd)/dotfiles/neovim/luasnippets/satysfi/math.lua" "$config_dir"/nvim/luasnippets/satysfi/math.lua

mkdir -p ~/.julia/config
ln -sf "$(pwd)/dotfiles/startup_linux.jl" ~/.julia/config/startup.jl
curl -o ~/.julia/config/catppuccin.jl https://raw.githubusercontent.com/catppuccin/ohmyrepl/refs/heads/main/catppuccin.jl

mkdir -p "$config_dir"/lf
ln -sf "$(pwd)/dotfiles/lf/lfrc" "$config_dir"/lf/lfrc

if command -v bat; then
    mkdir -p "$config_dir"/bat
    ln -sf "$(pwd)/dotfiles/bat/config" "$(bat --config-file)"
fi

mkdir -p "$config_dir"/yazi/
ln -sf "$(pwd)/dotfiles/yazi/init.lua" "$config_dir"/yazi/init.lua
ln -sf "$(pwd)/dotfiles/yazi/yazi.toml" "$config_dir"/yazi/yazi.toml
ln -sf "$(pwd)/dotfiles/yazi/package.toml" "$config_dir"/yazi/package.toml
ln -sf "$(pwd)/dotfiles/yazi/keymap.toml" "$config_dir"/yazi/keymap.toml
ln -sf "$(pwd)/dotfiles/yazi/theme.toml" "$config_dir"/yazi/theme.toml

mkdir -p "$config_dir"/wezterm/
ln -sf "$(pwd)/dotfiles/wezterm/wezterm.lua" "$config_dir"/wezterm/wezterm.lua
