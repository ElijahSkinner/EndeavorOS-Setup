#!/bin/bash
set -e

echo ">>> Updating system..."
sudo pacman -Syu --noconfirm

echo ">>> Installing Flatpak and dependencies..."
sudo pacman -S --noconfirm flatpak base-devel gamemode wine winetricks

echo ">>> Adding Flathub repo..."
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

echo ">>> Installing core Flatpak apps..."
flatpak install -y flathub \
  com.valvesoftware.Steam \
  com.valvesoftware.Steam.CompatibilityTool.Proton \
  com.github.tchx84.Flatseal \
  com.discordapp.Discord \
  net.davidotek.pupgui2

echo ">>> Optional launchers (Lutris, Heroic)..."
flatpak install -y flathub \
  net.lutris.Lutris \
  com.heroicgameslauncher.hgl

echo ">>> Setting up gamemode..."
systemctl --user enable gamemoded
systemctl --user start gamemoded

echo ">>> All done!"
echo "Use ProtonUp-Qt to install Proton-GE versions."
echo "Launch Steam (Flatpak) and log in. Enable Proton for all titles in Settings."
