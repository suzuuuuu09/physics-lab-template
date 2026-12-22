{
  description = "物理学実験レポートの Typst テンプレート";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # OS のフォントを使うと、マシンごとに字形と改行位置が変わる。
      typstEnv = pkgs: {
        TYPST_IGNORE_SYSTEM_FONTS = "true";
        TYPST_FONT_PATHS = "${pkgs.noto-fonts-cjk-serif-static}:${pkgs.noto-fonts-cjk-sans-static}";
      };
    in
    {
      templates.default = {
        path = ./template;
        description = "物理学実験レポート（1テーマ分）";
      };

      packages = forAllSystems (pkgs: {
        default = pkgs.writeShellApplication {
          name = "build-report";
          runtimeInputs = [
            pkgs.typst
            pkgs.qpdf
          ];
          runtimeEnv = typstEnv pkgs;
          text = builtins.readFile ./build-report.sh;
        };
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.typst
            pkgs.tinymist
            self.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
          env = typstEnv pkgs;
        };
      });

      checks = forAllSystems (pkgs: {
        default =
          pkgs.runCommand "build-report-test"
            {
              nativeBuildInputs = [
                pkgs.qpdf
                self.packages.${pkgs.stdenv.hostPlatform.system}.default
              ];
            }
            ''
              cp -r --no-preserve=mode ${./template} T0_2026-01-01
              cd T0_2026-01-01
              qpdf --empty scan.pdf

              if build-report missing.pdf; then
                echo "存在しないスキャンを受け付けた" >&2
                exit 1
              fi

              build-report scan.pdf
              test "$(qpdf --show-npages pdf/T0_v1.pdf)" = 1

              cp scan.pdf pdf/T0.pdf
              build-report
              build-report 9
              build-report
              test -f pdf/T0_v2.pdf
              test -f pdf/T0_v10.pdf

              cp -r pdf $out
            '';
      });
    };
}
