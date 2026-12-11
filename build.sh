#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

INIT_ENV_SCRIPT="${SCRIPT_DIR}/bitbake-builds/yocto-assignments-wrynose/build/init-build-env"
if [ ! -e ${INIT_ENV_SCRIPT} ]; then
    ${SCRIPT_DIR}/setup.sh
fi

source "${INIT_ENV_SCRIPT}"


if ! grep -q "^BB_NUMBER_THREADS" conf/local.conf; then
    cat >> conf/local.conf <<CONF
BB_NUMBER_THREADS = "2"
PARALLEL_MAKE = "-j 2"
CONF
fi

bitbake -c clean aesd-assignments
bitbake core-image-aesd
