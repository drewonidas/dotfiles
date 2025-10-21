# /bin/sh
# work in progress
C_white='\033[0;37m'
C_off='\033[0m'

# I ONLY USE ARCH AND MANJARO
install_packages() {
	if [[ `cat /etc/*release | grep -w ID | awk -F= '{print $2}'` == 'manjaro' ]]; then
		echo -e "${C_white}Proceeding with Manjaro install...${C_off}"
		echo ""
		cat ./packages.txt | xargs pamac install --no-confirm
	else
		echo -e "${C_white}Proceeding with Arch install...${C_off}"
		echo ""
		cat ./packages.txt | xargs sudo pacman -S --noconfirm
	fi
	echo ""
	echo "===== done ====="
	echo ""
}

# SET UP CONFIGS
setup_configs() {
	echo -e "${C_white}Linking neovim${C_off}"
	ln -sf "${HOME}/dotfiles/neovim" "${HOME}/.config/nvim"
	echo -e "${C_white}Linking tmux${C_off}"
	ln -sf "${HOME}/dotfiles/tmux/tmux.conf" "${HOME}/.tmux.conf"
	echo ""
	echo "===== done ====="
	echo ""
}

run() {
	echo "1) Install packages..."
	echo "2) Setup config files..."
	echo "3) Exit program"
	echo ""

	while read -p 'choice: ' choice; do
		echo ""
		case $choice in
			1)
				install_packages;;
			2)
				setup_configs;;
			3)
				exit;;
		esac
	done

	echo ":P k-bye."
}

run
