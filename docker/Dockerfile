# syntax=docker/dockerfile:1
#
# Zibra in a container: the CLI, the auxiliary checkers, the language server and
# the MCP server. The web UI is optional (`--build-arg WITH_WEB=1`).
#
#   docker build -t zibra .
#   docker run --rm -v "$PWD:/work" -w /work zibra -n -c 'm int; p' src/main.c
#
# The build stage uses the pinned Zig toolchain from ziglang.org, the same
# release the source tree and the CI workflows use. The runtime stage is alpine
# and carries only stripped, static musl binaries.

ARG ZIG_VERSION=0.17.1

FROM debian:bookworm-slim AS build
ARG ZIG_VERSION
ARG WITH_WEB=0
RUN apt-get update \
 && apt-get install --yes --no-install-recommends binutils ca-certificates curl xz-utils \
 && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL \
      "https://ziglang.org/download/${ZIG_VERSION}/zig-x86_64-linux-${ZIG_VERSION}.tar.xz" \
      -o /tmp/zig.tar.xz \
 && tar -C /opt -xf /tmp/zig.tar.xz \
 && ln -s "/opt/zig-x86_64-linux-${ZIG_VERSION}/zig" /usr/local/bin/zig
WORKDIR /src
COPY . .
# `distribution` installs the analyzer, the checkers, the language server, the
# rule library and the license files. `src` adds the MCP server, and `web` adds
# the browser UI. They share one prefix.
RUN steps="distribution src" \
 && if [ "$WITH_WEB" = "1" ]; then steps="distribution src web"; fi \
 && zig build $steps --release=safe -j1 --prefix /out \
 && test -x /out/bin/zibra \
 && test -x /out/bin/zibra-lsp \
 && test -x /out/bin/zibra-mcp
# ReleaseSafe keeps debug information, and a container never reads it. Strip
# every binary, then drop the duplicate `cobra`-style names so the image holds
# one copy of each program and a hard link for each alias.
RUN for file in /out/bin/*; do \
      if [ "$(head -c 4 "$file" | od -An -tx1 | tr -d ' \n')" = "7f454c46" ]; then \
          strip --strip-all "$file" || exit 1; \
      fi; \
    done \
 && cd /out/bin \
 && for name in *; do \
      case "$name" in zibra|zibra-*) continue ;; esac; \
      if [ -f "zibra-$name" ]; then rm -f "$name"; ln "zibra-$name" "$name"; fi; \
    done \
 && mkdir -p /opt/zibra \
 && printf 'int main(void) { return 0; }\n' > /opt/zibra/example.c

FROM alpine:3.21
RUN addgroup -g 10001 zibra \
 && adduser -D -u 10001 -G zibra zibra
COPY --from=build /out/bin/ /usr/local/bin/
COPY --from=build /out/share/zibra/ /usr/local/share/zibra/
COPY --from=build /opt/zibra/ /opt/zibra/
COPY docker/entrypoint.sh /usr/local/bin/entrypoint
RUN chmod 0755 /usr/local/bin/entrypoint \
 && mkdir -p /work \
 && chown 10001:10001 /work

# C_BASE is where the rule library lives, so a rule can be named instead of
# given as a path. ZIBRA_ENGINE is the analyzer the LSP, MCP and web servers
# call; the entrypoint passes it to each of them.
ENV C_BASE=/usr/local/share/zibra/upstream/rules \
    ZIBRA_ENGINE=/usr/local/bin/zibra \
    ZIBRA_PORT=8080

USER 10001:10001
WORKDIR /work
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s \
    CMD ["/usr/local/bin/zibra", "-version"]

ENTRYPOINT ["/usr/local/bin/entrypoint"]
CMD ["--help"]
