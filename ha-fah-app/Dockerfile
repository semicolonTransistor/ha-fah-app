FROM ghcr.io/home-assistant/base-ubuntu:latest

RUN apt update \
    && apt install -y ca-certificates libexpat1 libbz2-1.0 libc6>=2.17 liblz4-1>=0.0~r127 zlib1g>=1:1.1.4 polkitd bzip2 \
    && curl --fail --silent --show-error --location \
        https://download.foldingathome.org/releases/public/fah-client/debian-10-64bit/release/fah-client_8.5.6-64bit-release.tar.bz2 \
    -o fah.tar.bz2 \
    && mkdir app && tar -xavf fah.tar.bz2 -C app --strip-components=1
COPY run.sh /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]