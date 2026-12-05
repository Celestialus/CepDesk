#!/data/data/com.termux/files/usr/bin/bash

# CepDesk v0.3.0

clear

echo "================================"
echo "         CepDesk"
echo "         v0.3.0"
echo "================================"
echo ""
echo "Kurulum turunu secin:"
echo ""
echo "[1] Native Desktop (Termux XFCE)"
echo "[2] PRoot-Distro: Debian (XFCE)"
echo "[3] PRoot-Distro: Ubuntu (XFCE)"
echo "[4] PRoot-Distro: Arch Linux (XFCE)"
echo "[5] PRoot-Distro: Fedora (XFCE)"
echo "[6] PRoot-Distro: Alpine Linux (XFCE)"
echo ""

while true
do
    read -rp "Seciminiz [1-6]: " secim < /dev/tty

    case "$secim" in
        1)
            echo ""
            echo "Native Desktop kurulumu baslatiliyor..."
            break
            ;;
        2)
            DISTRO="debian"
            DISTRO_NAME="Debian"
            echo ""
            echo "PRoot-Distro (Debian XFCE) kurulumu baslatiliyor..."
            break
            ;;
        3)
            DISTRO="ubuntu"
            DISTRO_NAME="Ubuntu"
            echo ""
            echo "PRoot-Distro (Ubuntu XFCE) kurulumu baslatiliyor..."
            break
            ;;
        4)
            DISTRO="archlinux"
            DISTRO_NAME="Arch Linux"
            echo ""
            echo "PRoot-Distro (Arch Linux XFCE) kurulumu baslatiliyor..."
            break
            ;;
        5)
            DISTRO="fedora"
            DISTRO_NAME="Fedora"
            echo ""
            echo "PRoot-Distro (Fedora XFCE) kurulumu baslatiliyor..."
            break
            ;;
        6)
            DISTRO="alpine"
            DISTRO_NAME="Alpine Linux"
            echo ""
            echo "PRoot-Distro (Alpine Linux XFCE) kurulumu baslatiliyor..."
            break
            ;;
        *)
            echo "Hatali secim! 1 ile 6 arasinda bir sayi girin."
            ;;
    esac
done

# Native Desktop kurulumu
native_install() {
    echo "Gerekli dosyalar ve repolar indiriliyor..."
    pkg update -y && pkg upgrade -y -o Dpkg::Options::="--force-confold" || { echo "Paket guncelleme hatasi!"; exit 1; }
    pkg install -y x11-repo tur-repo || { echo "Repo kurulum hatasi!"; exit 1; }
    pkg update -y

    echo "Masaustu ortami ve ses sistemi kuruluyor..."
    pkg install -y git wget pulseaudio termux-x11-nightly dbus xfce4 xfce4-terminal || { echo "XFCE kurulum hatasi!"; exit 1; }

    echo "Tarayici (Chromium) kuruluyor..."
    pkg install -y chromium || echo "Uyari: Chromium kurulamadi, daha sonra elle kurabilirsiniz."

    echo "native" > "$HOME/.cepdesk_mode"
    rm -f "$HOME/.cepdesk_distro"
    echo "Native Desktop kurulumu tamamlandi!"
}

# PRoot-Distro ortak temel kurulumu
proot_base_setup() {
    echo "Gerekli Termux paketleri kuruluyor..."
    pkg update -y && pkg upgrade -y -o Dpkg::Options::="--force-confold" || { echo "Paket guncelleme hatasi!"; exit 1; }
    pkg install -y x11-repo || { echo "x11-repo kurulum hatasi!"; exit 1; }
    pkg update -y
    pkg install -y termux-x11-nightly pulseaudio proot-distro || { echo "Temel paket kurulum hatasi!"; exit 1; }

    if [ -d "$PREFIX/var/lib/proot-distro/installed-rootfs/$DISTRO" ]; then
        echo "$DISTRO_NAME zaten kurulu, mevcut kurulum uzerine devam ediliyor..."
    else
        echo ""
        echo "$DISTRO_NAME kuruluyor..."
        proot-distro install "$DISTRO" || { echo "$DISTRO_NAME kurulum hatasi!"; exit 1; }
    fi
}

# PRoot-Distro XFCE kurulumu
proot_install() {
    proot_base_setup

    echo ""
    echo "$DISTRO_NAME icine XFCE masaustu kuruluyor (bu islem biraz surebilir)..."

    case "$DISTRO" in
        debian|ubuntu)
            proot-distro login "$DISTRO" -- bash -c "
                export DEBIAN_FRONTEND=noninteractive
                apt-get update -y && apt-get upgrade -y
                apt-get install -y xfce4 xfce4-goodies dbus-x11 sudo wget curl
                apt-get clean
            " || { echo "$DISTRO_NAME XFCE kurulum hatasi!"; exit 1; }
            ;;
        archlinux)
            proot-distro login "$DISTRO" -- bash -c "
                grep -q '^DisableSandbox' /etc/pacman.conf || sed -i '/^\[options\]/a DisableSandbox' /etc/pacman.conf
                pacman -Syu --noconfirm
                pacman -S --noconfirm --needed xfce4 xfce4-goodies dbus sudo wget curl ttf-dejavu
                pacman -Scc --noconfirm
            " || { echo "$DISTRO_NAME XFCE kurulum hatasi!"; exit 1; }
            ;;
        fedora)
            proot-distro login "$DISTRO" -- bash -c "
                dnf update -y
                dnf install -y xfce4-session xfce4-panel xfwm4 xfdesktop xfce4-settings xfce4-terminal xfce4-appfinder xfce4-notifyd xfce4-screenshooter xfce4-whiskermenu-plugin thunar thunar-archive-plugin dbus-x11 sudo wget curl dejavu-sans-fonts
                dnf clean all
            " || { echo "$DISTRO_NAME XFCE kurulum hatasi!"; exit 1; }
            ;;
        alpine)
            proot-distro login "$DISTRO" -- sh -c "
                apk update && apk upgrade
                apk add --no-cache xfce4 xfce4-terminal dbus-x11 sudo wget curl bash adwaita-icon-theme font-dejavu
            " || { echo "$DISTRO_NAME XFCE kurulum hatasi!"; exit 1; }
            ;;
    esac

    echo "proot" > "$HOME/.cepdesk_mode"
    echo "$DISTRO" > "$HOME/.cepdesk_distro"
    echo ""
    echo "$DISTRO_NAME XFCE kurulumu tamamlandi!"
    echo "Terminale girmek icin: proot-distro login $DISTRO"
}

if [ "$secim" = "1" ]; then
    native_install
else
    proot_install
fi

if [ -f "./start.sh" ]; then
    chmod +x ./start.sh
fi

echo ""
echo "CepDesk kurulumu tamamlandi! Baslatmak icin: ./start.sh"
