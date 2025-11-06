FROM archlinux:base-devel AS archiso-builder
RUN mkdir /build
WORKDIR /build

# Clear cache
RUN echo $(date)

# Install deps
RUN yes | pacman -Sy
RUN yes | pacman -S git
RUN yes | pacman -S pcre2  # Git dependency
RUN yes | pacman -S archiso
RUN yes | pacman -S grub

# Clone baseline profile to profile
RUN mkdir profile
WORKDIR /build/profile
RUN git init
RUN git remote add origin https://github.com/archlinux/archiso.git
RUN git config core.sparseCheckout true
RUN git sparse-checkout set configs/baseline
RUN git pull origin master
WORKDIR /build
RUN mv profile/configs/baseline/* profile/
RUN rm -rf profile/configs
RUN ls

# Apply my chagnes
COPY my-iso-config/ profile

# Build the image
CMD ["sudo", "mkarchiso", "-v", "-w", "/tmp/archiso-tmp", "-o", "/iso_output/", "profile/"]
