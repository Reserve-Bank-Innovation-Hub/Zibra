#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
#
# Container entry point. The first argument selects a mode, and anything else
# is passed to the analyzer unchanged.
#
#   zibra ...            the CLI (default)
#   mcp                  MCP server over stdio
#   lsp [--stdio]        language server over stdio
#   web                  browser UI on ZIBRA_PORT, bound to 0.0.0.0
#   shell                a shell inside the image
set -eu

engine=${ZIBRA_ENGINE:-/usr/local/bin/zibra}
port=${ZIBRA_PORT:-8080}
host=${ZIBRA_HOST:-0.0.0.0}

if [ "$#" -eq 0 ]; then
    set -- --help
fi

mode=$1
shift

case "$mode" in
    mcp)
        exec /usr/local/bin/zibra-mcp --engine "$engine" "$@"
        ;;
    lsp)
        # The server speaks LSP over stdio, which is what an editor wants from
        # `docker run --interactive`.
        exec /usr/local/bin/zibra-lsp --engine "$engine" "$@"
        ;;
    web)
        if [ ! -x /usr/local/bin/zibra-web ]; then
            echo "zibra: this image has no web UI" >&2
            echo "zibra: rebuild with --build-arg WITH_WEB=1" >&2
            exit 2
        fi
        exec /usr/local/bin/zibra-web \
            --host "$host" --port "$port" --engine "$engine" "$@"
        ;;
    shell|sh|bash)
        exec /bin/sh "$@"
        ;;
esac

exec "$engine" "$mode" "$@"
