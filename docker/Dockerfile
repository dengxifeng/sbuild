FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN sed -i 's|deb.debian.org|mirrors.tuna.tsinghua.edu.cn|' /etc/apt/sources.list.d/debian.sources && \
	apt-get update && apt-get install -y \
	sbuild buildd mmdebstrap uidmap piuparts zstd \
	&& rm -rf /var/lib/apt/lists/*

RUN adduser buildd sudo && sbuild-adduser buildd && \
	usermod --add-subuids 100000-165535 --add-subgids 100000-165535 buildd

COPY buildd-nopasswd /etc/sudoers.d/buildd-nopasswd
RUN chmod 440 /etc/sudoers.d/buildd-nopasswd

USER buildd

RUN mkdir -p /var/lib/buildd/conf && \
	mkdir -p /var/lib/buildd/.config/sbuild && \
	mkdir -p /var/lib/buildd/.cache/sbuild

COPY --chown=buildd:buildd dot.builddrc /var/lib/buildd/.builddrc
COPY --chown=buildd:buildd ros2.sources /var/lib/buildd/conf/ros2.sources
COPY --chown=buildd:buildd config.pl /var/lib/buildd/.config/sbuild/config.pl

USER root
COPY --chmod=755 entrypoint.sh /entrypoint.sh

USER buildd
WORKDIR /var/lib/buildd

HEALTHCHECK --interval=5m --timeout=10s --start-period=2m \
	CMD pgrep cron >/dev/null && [ -f /var/lib/buildd/.cache/sbuild/jazzy-amd64.tar.zst ] || exit 1

ENTRYPOINT [ "/entrypoint.sh" ]
CMD [ "sleep", "infinity" ]
