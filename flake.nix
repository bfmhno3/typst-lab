{
  description = "typst-lab: companion code for the series 用 Xuan 从零学 Typst";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      devShellsBySystem = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.mkShell {
          packages = with pkgs; [
            typst
            tinymist
            typstyle
            rustc
            cargo
            clippy
            rustfmt
            lld
            hyperfine
            poppler-utils
            gnumake
            jq
            maple-mono.NF-CN
          ];
          shellHook = ''
            export TYPST_FONT_PATHS="${pkgs.noto-fonts-cjk-serif}/share/fonts:${pkgs.noto-fonts-cjk-sans}/share/fonts:${pkgs.maple-mono.NF-CN}/share/fonts"
            export OSFONTDIR="${pkgs.maple-mono.NF-CN}/share/fonts"
            unset SOURCE_DATE_EPOCH
            export TYPST_PACKAGE_PATH="$PWD/packages"
            echo "typst-lab dev shell: $(typst --version), $(typstyle --version | sed -n "s/^Version: *//p"), $(rustc --version)"
          '';
        }
      );
    in
    {
      devShells = nixpkgs.lib.mapAttrs (_: devShell: { default = devShell; }) devShellsBySystem;
      checks = nixpkgs.lib.mapAttrs (_: devShell: { dev-shell = devShell; }) devShellsBySystem;
    };
}
