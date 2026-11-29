FROM debian:trixie

RUN DEBIAN_FRONTEND=noninteractive apt update && apt install -y patchelf desktop-file-utils debhelper libleptonica-dev automake libtool libarchive-dev libpango1.0-dev libcairo2-dev libicu-dev libpng-dev libjpeg-dev libtiff-dev zlib1g-dev git asciidoctor ruby-asciidoctor-pdf wget libfuse2 fuse devscripts
RUN DEBIAN_FRONTEND=noninteractive apt update && apt install -y pinentry-curses pinentry-tty pinentry-qt sudo
RUN DEBIAN_FRONTEND=noninteractive apt update && apt install -y python3-pip python3-setuptools patchelf desktop-file-utils libgdk-pixbuf-xlib-2.0-dev fakeroot wget libgif-dev libopenjp2-7-dev gnuplot-nox
RUN wget https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage -O /usr/local/bin/appimagetool
RUN chmod +x /usr/local/bin/appimagetool

#RUN pip3 install appimage-builder

RUN adduser user #&& echo "user:dockerdocker" | chpasswd
RUN echo 'user    ALL=(ALL:ALL) SETENV: NOPASSWD: ALL' >> /etc/sudoers
RUN echo 'export HISTCONTROL=ignoredups:erasedups' >> /home/user/.bashrc && chown user:user /home/user/.bashrc
RUN echo 'gpg-agent --daemon' >> /home/user/.bashrc

RUN mkdir /build && chown user:user /build
RUN mkdir -p /home/user/.gnupg && chown user:user /home/user/.gnupg
USER user:user

WORKDIR /build
VOLUME ["/build"]
