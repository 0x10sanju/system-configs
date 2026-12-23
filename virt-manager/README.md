# QEMU / virt-manager Setup

## Step 1
Install the packages listed in packages.txt

## Step 2
```bash
# Add the $USER to the libvirt group
sudo usermod -aG libvirt $USER
```

## Step 3
```bash
echo 'export LIBVIRT_DEFAULT_URI="qemu:///system"' >> ~/.bashrc
# Start a new shell session or run source ~/.bashrc
```