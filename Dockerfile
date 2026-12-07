FROM archlinux:multilib-devel

# Base deps
RUN pacman -Syyu --noconfirm

RUN --mount=type=cache,target=/var/cache/pacman/pkg/ \
    "pacman" "-Sy" "--needed" "--noconfirm" \
    "acpica" "vim" "arm-none-eabi-binutils" "arm-none-eabi-gcc" "arm-none-eabi-newlib" \
    "autogen" "base-devel" "bison" "cdrtools" "cmake" "curl" "device-mapper" "doxygen" \
    "dtc" "e2fsprogs" "flex" "freetype2" "fuse2" "gawk" "gcc-ada" "gdb" "gettext" "git" \
    "help2man" "innoextract" "libftdi" "libgpiod" "libjaylink" "libpciaccess" "libusb" \
    "nasm" "ncurses" "openssl" "7zip" "less" "libx86" "pandoc" "parted" "pciutils" "perl" \
    "perl-libwww" "python" "python-setuptools" "rsync" "sharutils" "subversion" "swig" \
    "texinfo" "ttf-dejavu" "unarchiver" "unzip" "wget" "xz" "mtools" "imagemagick" "lib32-glibc" "lib32-gcc-libs"

RUN pacman -S --noconfirm rust sudo

RUN useradd -m -G wheel libre && \
    passwd -d libre
RUN sed -i '/# %wheel ALL=(ALL:ALL) ALL/s/^#//' /etc/sudoers

USER libre

WORKDIR /home/libre

RUN git clone https://aur.archlinux.org/paru.git
RUN --mount=type=cache,target=/home/libre/paru/target \
    cd paru && \
    makepkg -si --noconfirm

RUN "paru" "-Sy" --noconfirm bdf-unifont pcf-unifont psf-unifont mipsel-linux-gnu-binutils mipsel-linux-gnu-gcc
