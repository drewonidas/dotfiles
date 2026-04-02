link_all: link_neovim link_tmux

link_kickstarter_neovim:
	ln -sf "${HOME}/dotfiles/neovim/kickstarter" "${HOME}/.config/nvim"

link_lazyvim_neovim:
	ln -sf "${HOME}/dotfiles/neovim/lazyVim" "${HOME}/.config/nvim"

link_tmux:
	ln -sf "${HOME}/dotfiles/tmux/tmux.conf" "${HOME}/.tmux.conf"
