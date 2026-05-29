#!/bin/sh

set -e

ARCH=$(dpkg --print-architecture)

[ -f /var/lib/buildd/.ssh/id_ed25519 ] || echo | ssh-keygen -t ed25519 -N ''

# [ -f /var/lib/buildd/.ssh/known_hosts ] || ssh-keyscan -H example.com >> /var/lib/buildd/.ssh/known_hosts

if [ -f /var/lib/buildd/.cache/sbuild/jazzy-$ARCH.tar.zst ]; then
	echo "tarball already exists, skipping mmdebstrap."
else
	echo "tarball not found, running mmdebstrap."
	mmdebstrap --variant=buildd --arch=$ARCH \
		--include=ca-certificates,git \
		--customize-hook='copy-in /var/lib/buildd/conf/ros2.sources /etc/apt/sources.list.d/' \
		trixie \
		/var/lib/buildd/.cache/sbuild/jazzy-$ARCH.tar.zst \
		http://mirrors.tuna.tsinghua.edu.cn/debian
fi

sudo service cron start
exec "$@"
