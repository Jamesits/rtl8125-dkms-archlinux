# RTL8125 Upstream DKMS package for Arch Linux

This version auto blocks in-tree `r8169` driver.

## Usage

Download the driver from [Realtek](https://www.realtek.com/Download/List?cate_id=584).

```shell
tar -xvf r8125-9.016.01.tar.bz2
sudo pacman -S linux-headers
makepkg -si
```

## Notes

- Licence in this repo only covers the files in this repo
