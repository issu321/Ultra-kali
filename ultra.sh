#!/bin/bash

echo "🔥 ULTRA MAHA KALI + AI FINAL BUILD STARTING..."

# -------------------------------
# SYSTEM UPDATE
# -------------------------------
apt update && apt full-upgrade -y

# -------------------------------
# BASE SYSTEM + DEV TOOLS
# -------------------------------
apt install -y \
git curl wget unzip neovim htop tree net-tools \
build-essential python3 python3-pip python3-venv \
nodejs npm golang openjdk-17-jdk \
zsh tmux flameshot ranger neofetch \
figlet lolcat cmatrix hollywood

# -------------------------------
# SECURITY STACK (FULL)
# -------------------------------
apt install -y \
nmap wireshark burpsuite metasploit-framework \
sqlmap gobuster dirsearch nikto hydra \
aircrack-ng john hashcat responder \
tcpdump bettercap enum4linux smbclient \
whatweb dnsenum fierce masscan \
exploitdb crackmapexec bloodhound \
autopsy sleuthkit volatility yara \
chkrootkit clamav rkhunter seclists wordlists

# -------------------------------
# OSINT + RECON TOOLS
# -------------------------------
mkdir -p ~/tools && cd ~/tools

git clone https://github.com/sherlock-project/sherlock.git
git clone https://github.com/thewhiteh4t/FinalRecon.git
git clone https://github.com/lanmaster53/recon-ng.git
git clone https://github.com/aboul3la/Sublist3r.git

# -------------------------------
# FUZZING TOOL
# -------------------------------
go install github.com/ffuf/ffuf@latest
cp ~/go/bin/ffuf /usr/local/bin/

# -------------------------------
# OFFICE + PRODUCTIVITY
# -------------------------------
apt install -y \
libreoffice okular evince obsidian \
vlc gimp inkscape

# -------------------------------
# VIRTUALIZATION + DOCKER
# -------------------------------
apt install -y virtualbox virtualbox-ext-pack docker.io docker-compose
systemctl enable docker
systemctl start docker
usermod -aG docker $USER

# -------------------------------
# DESKTOP ENVIRONMENTS
# -------------------------------
apt install -y kali-desktop-kde kali-desktop-cinnamon kali-desktop-gnome

# -------------------------------
# TERMINAL SETUP (DEVIL MODE)
# -------------------------------
chsh -s /bin/zsh
RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting

cat << 'EOF' >> ~/.zshrc

# ===== ULTRA DEVIL TERMINAL =====
clear

figlet "USSUROYAL" | lolcat
echo "☠ SYSTEM ARMED ☠" | lolcat

neofetch

# 5 sec animation (no freeze)
RANDOM_EFFECT=$((RANDOM % 2))

if [ $RANDOM_EFFECT -eq 0 ]; then
    timeout 5s cmatrix -b -C red
else
    timeout 5s hollywood
fi

# Show conda envs
echo "🐍 ENVIRONMENTS:"
conda env list

EOF

# -------------------------------
# COOL UI + NETWORK VISUAL
# -------------------------------
apt install -y cool-retro-term ttymap etherape

# -------------------------------
# DRIVERS
# -------------------------------
apt install -y \
firmware-linux firmware-linux-nonfree \
mesa-utils xserver-xorg-video-all

# -------------------------------
# PYTHON AI STACK (ISOLATED)
# -------------------------------
cd /opt

wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh
bash miniconda.sh -b -p /opt/miniconda
rm miniconda.sh

/opt/miniconda/bin/conda init bash
source ~/.bashrc

/opt/miniconda/bin/conda update -y conda

# AI ENV
/opt/miniconda/bin/conda create -y -n ai_env python=3.10
source /opt/miniconda/bin/activate ai_env
pip install --upgrade pip setuptools wheel

pip install \
numpy pandas scipy matplotlib seaborn \
scikit-learn tensorflow torch torchvision torchaudio \
xgboost lightgbm opencv-python pillow tqdm \
jupyterlab notebook transformers datasets \
flask fastapi uvicorn \
requests beautifulsoup4 lxml \
sqlalchemy psycopg2-binary

deactivate

# DATA ENV
/opt/miniconda/bin/conda create -y -n data_env python=3.10
source /opt/miniconda/bin/activate data_env
pip install numpy pandas matplotlib seaborn plotly jupyterlab statsmodels sympy
deactivate

# SECURITY ENV
/opt/miniconda/bin/conda create -y -n sec_env python=3.10
source /opt/miniconda/bin/activate sec_env
pip install requests scapy paramiko pwntools impacket dnspython pycryptodome flask
deactivate

# -------------------------------
# INSTALL VS CODE
# -------------------------------
apt install -y code

# -------------------------------
# CLEANUP
# -------------------------------
apt autoremove -y
apt clean

echo "🔥 ULTRA MAHA KALI + AI BUILD COMPLETE!"
echo "👉 Reboot your system now!"
