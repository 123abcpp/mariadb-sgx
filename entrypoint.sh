#!/bin/bash

case "$MODE" in
    sync)
        GRAMINE="gramine-sgx"
        ;;
    async)
        GRAMINE="gramine-sgx"
        ;;
    direct)
        GRAMINE="gramine-direct"
        ;;
    *)
        echo "Invalid MODE: $MODE"
        echo "Valid MODE: sync | async | direct"
        exit 1
        ;;
esac

gramine-sgx-get-token --output mariadb.token --sig mariadb.sig
exec ${GRAMINE} mariadb
