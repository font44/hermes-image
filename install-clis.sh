set -eu

if [ "$(uname -m)" != x86_64 ]; then
    echo 'This image only supports Linux AMD64.' >&2
    exit 1
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

fetch() {
    curl -fsSL --retry 3 --connect-timeout 15 "$@"
}

sources=/etc/apt/sources.list.d/hermes-extra-clis.list
gh_key=/etc/apt/keyrings/hermes-extra-githubcli.gpg
himalaya_key=/etc/apt/keyrings/hermes-extra-pimalaya.asc

set --
if ! command -v gh >/dev/null 2>&1; then
    mkdir -p /etc/apt/keyrings
    fetch https://cli.github.com/packages/githubcli-archive-keyring.gpg -o "$gh_key"
    printf 'deb [signed-by=%s] https://cli.github.com/packages stable main\n' "$gh_key" >> "$sources"
    set -- "$@" gh
fi

if ! command -v himalaya >/dev/null 2>&1; then
    mkdir -p /etc/apt/keyrings
    fetch https://pkg.pimalaya.org/pimalaya.asc -o "$himalaya_key"
    printf 'deb [signed-by=%s] https://pkg.pimalaya.org/apt stable main\n' "$himalaya_key" >> "$sources"
    set -- "$@" himalaya
fi

if [ "$#" -gt 0 ]; then
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$@"
    apt-get clean
    rm -f "$sources" "$gh_key" "$himalaya_key"
    rm -rf /var/lib/apt/lists/*
fi

if ! command -v bw >/dev/null 2>&1; then
    npm_config_cache="$work/npm-cache" npm install --global --prefix /usr/local --no-audit --no-fund @bitwarden/cli@latest
fi

if ! command -v fj >/dev/null 2>&1; then
    fetch https://codeberg.org/api/v1/repos/forgejo-contrib/forgejo-cli/releases/latest -o "$work/release.json"
    release_url=$(python3 -c '
import json
import sys
with open(sys.argv[1]) as release:
    print(next(asset["browser_download_url"] for asset in json.load(release)["assets"]
               if asset["name"] == "forgejo-cli-x86_64-linux.tar.gz"))
' "$work/release.json")
    fetch "$release_url" -o "$work/forgejo.tar.gz"
    tar -xzOf "$work/forgejo.tar.gz" fj > "$work/fj"
    install -m 0755 "$work/fj" /usr/local/bin/fj
fi
