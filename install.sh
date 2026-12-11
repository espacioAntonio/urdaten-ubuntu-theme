sudo cp -r urdaten_spinner /usr/share/plymouth/themes/
sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/urdaten_spinner/urdaten_spinner.plymouth 100
sudo update-alternatives --config default.plymouth
sudo update-initramfs -u

