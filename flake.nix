{
  description = "rawz — cleanroom camera RAW parsing and validation in Zig with a C FFI";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    # Measurement-only tool used by ./corruption-coverage. It is intentionally
    # absent from the shipped rawz derivation and production closure.
    corruption-reader = {
      url = "git+ssh://git@github.com/pmarreck/corruption_reader?ref=yolo&rev=fe464b1c78c60702406b9329e582e300879f2d63";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Private transitive dependency (rawz -> tiffz -> jpegz -> libjxlz).
    # Nix fetches it through the caller's SSH credentials, then seeds Zig's
    # cache. The revision must match jpegz's build.zig.zon pin.
    libjxlz-src = {
      url = "git+ssh://git@github.com/pmarreck/libjxlz?ref=yolo&rev=ded591efe06173ac26f5d4e52eade003e3832a50";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, libjxlz-src, corruption-reader }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ] (system:
      let
        pkgs = import nixpkgs { inherit system; };
        pname = "rawz";
        version = "0.1.0";
        zigPkg = pkgs.zig;
        isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
        isLinux = pkgs.stdenv.hostPlatform.isLinux;
        forbiddenCodecRequisites = [
          pkgs.zlib
          pkgs.openjpeg
          pkgs.libjpeg
          pkgs.libjxl
          pkgs.zstd
          pkgs.lerc
        ];
        # Limit build steps to Nix's allocation; zero means all available cores.
        zigJobs = ''
          zig_jobs=()
          if [ "''${NIX_BUILD_CORES:-0}" -gt 0 ]; then
            zig_jobs=(-j"$NIX_BUILD_CORES")
          fi
        '';

        # Fixed-output derivation for the Zig dependency graph rooted at tiffz.
        # To regenerate: set to pkgs.lib.fakeHash, `nix build`, use printed hash.
        zigDepsHash = "sha256-zO70O4UOjU72mHObAA6OaN9APefD/oPeepxMkBY8/bI=";
        zigDeps = pkgs.stdenv.mkDerivation {
          pname = "${pname}-zig-deps";
          inherit version;
          src = ./.;
          nativeBuildInputs = [ zigPkg pkgs.git pkgs.cacert ];
          outputHashMode = "recursive";
          outputHashAlgo = "sha256";
          outputHash = zigDepsHash;
          dontFixup = true;
          dontPatchShebangs = true;
          buildPhase = ''
            export HOME=$TMPDIR
            export ZIG_GLOBAL_CACHE_DIR=$TMPDIR/zig-cache
            mkdir -p $ZIG_GLOBAL_CACHE_DIR
            export SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
            export GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
            zig fetch ${libjxlz-src}
            ${zigJobs}
            zig build "''${zig_jobs[@]}" --fetch=all
            bash ./scripts/check-libjxlz-seed $ZIG_GLOBAL_CACHE_DIR/p ${libjxlz-src.rev}
          '';
          installPhase = ''
            mkdir -p $out
            cp -r $ZIG_GLOBAL_CACHE_DIR/p $out/p
          '';
        };

        depSetup = ''
          export ZIG_GLOBAL_CACHE_DIR=$TMPDIR/zig-cache
          mkdir -p $ZIG_GLOBAL_CACHE_DIR
          cp -r ${zigDeps}/* $ZIG_GLOBAL_CACHE_DIR/
          chmod -R u+w $ZIG_GLOBAL_CACHE_DIR
        '';
      in {
        packages.default = pkgs.stdenv.mkDerivation {
          inherit pname version;
          src = ./.;
          nativeBuildInputs = [ zigPkg pkgs.file ]
            ++ pkgs.lib.optionals isLinux [ pkgs.binutils ]
            ++ pkgs.lib.optionals isDarwin [ pkgs.darwin.cctools ];
          # Keep build-tool source paths out of release artifacts, then reject
          # codec references both directly and anywhere in the runtime closure.
          disallowedReferences = [ zigPkg ] ++ forbiddenCodecRequisites;
          disallowedRequisites = forbiddenCodecRequisites;
          dontConfigure = true;
          buildPhase = ''
            export HOME=$TMPDIR
            ${depSetup}
            ${pkgs.lib.optionalString isDarwin "unset NIX_CFLAGS_COMPILE NIX_LDFLAGS"}
            ${zigJobs}
            if ! zig build "''${zig_jobs[@]}" --verbose -Doptimize=ReleaseFast --prefix $out \
              > zig-build.log 2>&1; then
              cat zig-build.log
              exit 1
            fi
            ${pkgs.bash}/bin/bash tests/production_closure_test \
              $out/bin/rawz zig-build.log
          '';
          dontInstall = true;
        };

        # Measurement prerequisite, not part of the shipped rawz product.
        # Campaigns and CLI checks use the same safety-checked C ABI consumer.
        packages.coverage-probe = pkgs.stdenv.mkDerivation {
          pname = "${pname}-coverage-probe";
          inherit version;
          src = ./.;
          nativeBuildInputs = [ zigPkg ];
          dontConfigure = true;
          buildPhase = ''
            export HOME=$TMPDIR
            ${depSetup}
            ${pkgs.lib.optionalString isDarwin "unset NIX_CFLAGS_COMPILE NIX_LDFLAGS"}
            ${zigJobs}
            zig build "''${zig_jobs[@]}" coverage-probe -Doptimize=ReleaseSafe --prefix $out
          '';
          dontInstall = true;
        };

        checks = {
          build = self.packages.${system}.default;
          production-closure = self.packages.${system}.default;
          coverage-cli = pkgs.stdenv.mkDerivation {
            pname = "${pname}-coverage-cli-test";
            inherit version;
            src = ./.;
            nativeBuildInputs = [
              pkgs.bash pkgs.jq pkgs.ripgrep pkgs.coreutils pkgs.gawk
              corruption-reader.packages.${system}.release-safe
            ];
            dontConfigure = true;
            dontFixup = true;
            buildPhase = ''
              export HOME=$TMPDIR
              patchShebangs corruption-coverage tests/cli/coverage_probe tests/cli/corruption_coverage
              export RAWZ_COVERAGE_PROBE_UNDER_TEST=${self.packages.${system}.coverage-probe}/bin/rawz-coverage-probe
              export RAWZ_CORRUPTION_CAMPAIGN_UNDER_TEST=$PWD/corruption-coverage
              failures=0
              if tests/cli/coverage_probe; then :; else failures=$((failures + 1)); fi
              if tests/cli/corruption_coverage; then :; else failures=$((failures + 1)); fi
              if CORRUPTION_READER_UNDER_TEST=${corruption-reader.packages.${system}.release-safe}/bin/corruption-reader \
                ${pkgs.bash}/bin/bash tests/cli/corruption-reader-contract; then :; else failures=$((failures + 1)); fi
              [ "$failures" -eq 0 ] || exit 1
            '';
            installPhase = ''
              mkdir -p $out
              echo "coverage CLI tests passed" > $out/result
            '';
          };
          test = pkgs.stdenv.mkDerivation {
            pname = "${pname}-test";
            inherit version;
            src = ./.;
            nativeBuildInputs = [ zigPkg ];
            dontConfigure = true;
            dontFixup = true;
            buildPhase = ''
              export HOME=$TMPDIR
              ${depSetup}
              ${pkgs.lib.optionalString isDarwin "unset NIX_CFLAGS_COMPILE NIX_LDFLAGS"}
              # FLEET FLOOR — tests run ReleaseSafe (fleet finding 2026-07-01,
              # adopted fleet-wide 2026-07-29). ReleaseFast compiles OUT the
              # runtime safety checks, so a green ReleaseFast suite cannot see
              # UB — it passes *because* the check that would have failed it is
              # gone. rarz was carrying three real crashers behind a green
              # ReleaseFast suite; tiffz hid a u32 underflow the same way.
              #
              # Set HERE, not as a per-module .optimize in build.zig: Zig
              # honours per-module optimize, so pinning only the test module
              # would leave imported library code at ReleaseFast.
              #
              # Shipped artifact and benchmarks stay ReleaseFast.
              ${zigJobs}
              timeout 600 zig build "''${zig_jobs[@]}" test -Doptimize=ReleaseSafe \
                || { echo "Tests failed"; exit 1; }
            '';
            installPhase = ''
              mkdir -p $out
              echo "tests passed" > $out/result
            '';
          };
        };

        devShells.default = pkgs.mkShell {
          packages = [
            zigPkg
            pkgs.hyperfine
            pkgs.jq
            pkgs.coreutils
            corruption-reader.packages.${system}.default
          ];
        };
      });
}
