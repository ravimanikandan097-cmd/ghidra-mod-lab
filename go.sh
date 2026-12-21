sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y openjdk-21-jdk xfce4 dbus-x11 novnc websockify tightvncserver wget unzip curl
GHIDRA_URL=$(curl -s https://api.github.com/repos/NationalSecurityAgency/ghidra/releases/latest | grep -o 'https://[^"]*PUBLIC[^"]*\.zip' | head -n 1)
wget --show-progress "$GHIDRA_URL" -O ~/ghidra.zip
unzip -q ~/ghidra.zip -d ~
rm -f ~/ghidra.zip
rm -rf ~/ghidra
mv ~/ghidra_* ~/ghidra
echo "DONE - GHIDRA READY!"
