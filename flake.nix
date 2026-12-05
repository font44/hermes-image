{
  description = "Nix-built CLI layer for the Hermes desktop image";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      inherit (pkgs) lib;
      tools = with pkgs; [
        bitwarden-cli
        forgejo-cli
        gh
        himalaya
        neovim
        whisper-ctranslate2
        yt-dlp
      ];
      closure = pkgs.closureInfo {
        rootPaths = tools;
      };
    in
    {
      packages.${system}.cli-layer = pkgs.runCommand "hermes-cli-layer"
        {
          nativeBuildInputs = [ pkgs.gnutar pkgs.gzip ];
        }
        ''
          mkdir -p "$out" links/usr/local/bin
          ${lib.concatMapStringsSep "\n" (tool:
            "ln -s ${lib.getExe tool} links/usr/local/bin/${tool.meta.mainProgram}"
          ) tools}

          cut -c2- ${closure}/store-paths | LC_ALL=C sort > store-paths
          tar --hard-dereference --sort=name --mtime=@1 --owner=0 --group=0 --numeric-owner \
            -czf "$out/cli-layer.tar.gz" \
            -C / --verbatim-files-from -T "$PWD/store-paths" \
            -C "$PWD/links" usr/local/bin
        '';
    };
}
