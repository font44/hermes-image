set -eu

if [ "$(uname -m)" != x86_64 ]; then
    echo 'This image only supports Linux AMD64.' >&2
    exit 1
fi

for cli in bw fj gh himalaya nvim whisper-ctranslate2 yt-dlp; do
    if command -v "$cli" >/dev/null 2>&1; then
        printf 'Cannot install extra tools: %s is already on PATH.\n' "$cli" >&2
        exit 1
    fi
done

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

fetch() {
    curl -fsSL --retry 3 --connect-timeout 15 "$@"
}

sources=/etc/apt/sources.list.d/hermes-extra-clis.list
gh_key=/etc/apt/keyrings/hermes-extra-githubcli.gpg
himalaya_key=/etc/apt/keyrings/hermes-extra-pimalaya.asc

mkdir -p /etc/apt/keyrings
fetch https://cli.github.com/packages/githubcli-archive-keyring.gpg -o "$gh_key"
fetch https://pkg.pimalaya.org/pimalaya.asc -o "$himalaya_key"
{
    printf 'deb [signed-by=%s] https://cli.github.com/packages stable main\n' "$gh_key"
    printf 'deb [signed-by=%s] https://pkg.pimalaya.org/apt stable main\n' "$himalaya_key"
} > "$sources"

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    gh himalaya neovim libportaudio2 python3-venv
apt-get clean
rm -f "$sources" "$gh_key" "$himalaya_key"
rm -rf /var/lib/apt/lists/*

npm_config_cache="$work/npm-cache" npm install --global --prefix /usr/local --no-audit --no-fund @bitwarden/cli@latest

fetch https://codeberg.org/forgejo-contrib/forgejo-cli/releases/download/latest/forgejo-cli-x86_64-linux.tar.gz \
    -o "$work/forgejo.tar.gz"
tar -xzOf "$work/forgejo.tar.gz" fj > "$work/fj"
install -m 0755 "$work/fj" /usr/local/bin/fj

whisper_env=/opt/whisper-ctranslate2
/usr/bin/python3 -m venv "$whisper_env"
"$whisper_env/bin/python" -m pip install --no-cache-dir whisper-ctranslate2
ln -s "$whisper_env/bin/whisper-ctranslate2" /usr/local/bin/whisper-ctranslate2

fetch https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp_linux -o "$work/yt-dlp"
install -m 0755 "$work/yt-dlp" /usr/local/bin/yt-dlp
