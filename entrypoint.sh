#!/bin/sh

. /lib.subr

set -e

create_user

mkdir -p /var/db/zot

change_owner /var/db/zot

exec su-exec noroot zot "$@"
