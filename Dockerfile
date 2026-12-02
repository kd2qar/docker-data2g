## Data2G docker container
# run either the ddata2g-hosts or data2g-web
# the gui stuff is removed to save space
#
#	currently configured to run on a Raspberry Pi 4 64 bit
FROM debian:trixie-slim AS install

## Raspberrypi 64 bit version of Data2G
#ADD data2g-0.5.3-linux-aarch64.tar.gz .

## Version 0.6.0 (Not compatable with previous versions)
#ADD --unpack=true https://github.com/arodland/Data2G/releases/download/v0.6.0/data2g-0.6.0-linux-aarch64.tar.gz .
## Version 0.5.3 is compatable with most of the current RMS stations (12/2/2026)
ADD --unpack=true https://github.com/arodland/Data2G/releases/download/v0.5.3/data2g-0.5.3-linux-aarch64.tar.gz .

WORKDIR /data2g/
# remove GUI binaries that are not needed in docker containerS
RUN rm -f bin/data2g-gui bin/data2g-audio-check bin/data2g-monitor lib/libQt*

COPY dot.bashrc /root/.bashrc

RUN DEBIAN_FRONTEND="noninteractive" apt-get update && apt-get install -y libglib2.0-0 libasound2 libpulse0 libhamlib4 libdbus-1-3  libbrotli1 alsa-utils && \
	rm -rf /var/lib/apt/lists/*   && \
	rm -rf /var/cache/apt/archives/*

FROM scratch
COPY --from=install / /

WORKDIR /data2g
#COPY deps ./deps

#ENTRYPOINT  [ "/bin/bash" ]
# ./data2g web --web-port 8041 --web-listen 0.0.0.0
ENTRYPOINT ["/data2g/data2g","web","--web-port","8041","--web-listen","0.0.0.0"]
