#!/usr/bin/env bash
set -euo pipefail

npm install --global pnpm@9.15.9
pnpm install --frozen-lockfile

# Vue CLI 4 uses Webpack 4, which needs the legacy provider on OpenSSL 3.
NODE_OPTIONS="${NODE_OPTIONS:+$NODE_OPTIONS }--openssl-legacy-provider" npm run build
