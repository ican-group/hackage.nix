{ system
  , compiler
  , flags
  , pkgs
  , hsPkgs
  , pkgconfPkgs
  , errorHandler
  , config
  , ... }:
  {
    flags = { windows-resources = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "nova-nix"; version = "0.27.0.0"; };
      license = "Apache-2.0";
      copyright = "2026 Novavero AI Inc.";
      maintainer = "devon.tomlin@novavero.ai";
      author = "Devon Tomlin";
      homepage = "https://github.com/Novavero-AI/nova-nix";
      url = "";
      synopsis = "Windows-native Nix implementation in Haskell and C99";
      description = "An implementation of Nix for Windows, written in Haskell with a C99\ndata layer that keeps evaluation data off the GHC heap.  It also runs\non macOS and Linux.  It has its own parser, lazy evaluator, store,\nderivation builder and binary-cache substituter, and does not need an\nexisting Nix installation.\n\nOn the derivations its CI checks, over pinned pairs of Nix and nixpkgs,\nthe derivation paths it computes match upstream's.  On Windows it builds\n<https://github.com/Novavero-AI/nova-pkgs nova-pkgs>, a Windows package\nset that builds its own toolchain from source, starting from\n<https://github.com/Novavero-AI/stage0-pe32 stage0-pe32>'s seed.  The\nproject is experimental; see the README for what is not implemented.\n\nEvaluation runs in a session (@Nix.Eval.IO.withEvalSession@), which sets\nup the C data layer it needs and tears it down as the session ends.\n\nBuilt on @nova-cache@ for NAR serialization, narinfo handling, and\nEd25519-signed binary substitution.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."bzip2-clib" or (errorHandler.buildDepError "bzip2-clib"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."crypton" or (errorHandler.buildDepError "crypton"))
          (hsPkgs."crypton-connection" or (errorHandler.buildDepError "crypton-connection"))
          (hsPkgs."crypton-x509-system" or (errorHandler.buildDepError "crypton-x509-system"))
          (hsPkgs."data-default-class" or (errorHandler.buildDepError "data-default-class"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
          (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
          (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
          (hsPkgs."ram" or (errorHandler.buildDepError "ram"))
          (hsPkgs."filelock" or (errorHandler.buildDepError "filelock"))
          (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."nova-cache" or (errorHandler.buildDepError "nova-cache"))
          (hsPkgs."nova-cache".components.sublibs.bzip2 or (errorHandler.buildDepError "nova-cache:bzip2"))
          (hsPkgs."nova-cache".components.sublibs.xz or (errorHandler.buildDepError "nova-cache:xz"))
          (hsPkgs."nova-cache".components.sublibs.zstandard or (errorHandler.buildDepError "nova-cache:zstandard"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."random" or (errorHandler.buildDepError "random"))
          (hsPkgs."regex-tdfa" or (errorHandler.buildDepError "regex-tdfa"))
          (hsPkgs."sqlite-simple" or (errorHandler.buildDepError "sqlite-simple"))
          (hsPkgs."direct-sqlite" or (errorHandler.buildDepError "direct-sqlite"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."tar" or (errorHandler.buildDepError "tar"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          (hsPkgs."xz" or (errorHandler.buildDepError "xz"))
          (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
          (hsPkgs."zstd" or (errorHandler.buildDepError "zstd"))
        ] ++ (if system.isWindows
          then [
            (hsPkgs."Win32" or (errorHandler.buildDepError "Win32"))
            (hsPkgs."crypton-x509" or (errorHandler.buildDepError "crypton-x509"))
            (hsPkgs."crypton-x509-validation" or (errorHandler.buildDepError "crypton-x509-validation"))
          ]
          else [ (hsPkgs."unix" or (errorHandler.buildDepError "unix")) ]);
        libs = pkgs.lib.optionals (system.isWindows) [
          (pkgs."advapi32" or (errorHandler.sysDepError "advapi32"))
          (pkgs."authz" or (errorHandler.sysDepError "authz"))
          (pkgs."bcrypt" or (errorHandler.sysDepError "bcrypt"))
          (pkgs."crypt32" or (errorHandler.sysDepError "crypt32"))
          (pkgs."fwpuclnt" or (errorHandler.sysDepError "fwpuclnt"))
          (pkgs."netapi32" or (errorHandler.sysDepError "netapi32"))
          (pkgs."ole32" or (errorHandler.sysDepError "ole32"))
          (pkgs."secur32" or (errorHandler.sysDepError "secur32"))
          (pkgs."shell32" or (errorHandler.sysDepError "shell32"))
          (pkgs."user32" or (errorHandler.sysDepError "user32"))
        ];
        buildable = true;
      };
      sublibs = {
        "cli" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filelock" or (errorHandler.buildDepError "filelock"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."nova-nix" or (errorHandler.buildDepError "nova-nix"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ] ++ (if system.isWindows
            then [ (hsPkgs."Win32" or (errorHandler.buildDepError "Win32")) ]
            else [
              (hsPkgs."crypton" or (errorHandler.buildDepError "crypton"))
              (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            ]);
          libs = pkgs.lib.optionals (system.isWindows) [
            (pkgs."ole32" or (errorHandler.sysDepError "ole32"))
            (pkgs."shell32" or (errorHandler.sysDepError "shell32"))
          ];
          buildable = true;
        };
      };
      exes = {
        "nova-nix" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."file-io" or (errorHandler.buildDepError "file-io"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."nova-cache" or (errorHandler.buildDepError "nova-cache"))
            (hsPkgs."nova-nix" or (errorHandler.buildDepError "nova-nix"))
            (hsPkgs."nova-nix".components.sublibs.cli or (errorHandler.buildDepError "nova-nix:cli"))
            (hsPkgs."sqlite-simple" or (errorHandler.buildDepError "sqlite-simple"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "nova-nix-sandbox" = {
          depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
          libs = pkgs.lib.optionals (!system.isLinux) (pkgs.lib.optionals (!system.isOsx) (pkgs.lib.optionals (system.isWindows) [
            (pkgs."advapi32" or (errorHandler.sysDepError "advapi32"))
            (pkgs."user32" or (errorHandler.sysDepError "user32"))
          ]));
          buildable = if system.isLinux
            then true
            else if system.isOsx
              then true
              else if system.isWindows then true else false;
        };
      };
      tests = {
        "nova-nix-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."bzip2-clib" or (errorHandler.buildDepError "bzip2-clib"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filelock" or (errorHandler.buildDepError "filelock"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."nova-cache" or (errorHandler.buildDepError "nova-cache"))
            (hsPkgs."nova-cache".components.sublibs.zstandard or (errorHandler.buildDepError "nova-cache:zstandard"))
            (hsPkgs."nova-nix" or (errorHandler.buildDepError "nova-nix"))
            (hsPkgs."nova-nix".components.sublibs.cli or (errorHandler.buildDepError "nova-nix:cli"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."sqlite-simple" or (errorHandler.buildDepError "sqlite-simple"))
            (hsPkgs."tar" or (errorHandler.buildDepError "tar"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
            (hsPkgs."data-default-class" or (errorHandler.buildDepError "data-default-class"))
            (hsPkgs."xz" or (errorHandler.buildDepError "xz"))
            (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
            (hsPkgs."zstd" or (errorHandler.buildDepError "zstd"))
          ] ++ (if system.isWindows
            then [
              (hsPkgs."crypton-x509" or (errorHandler.buildDepError "crypton-x509"))
              (hsPkgs."crypton-x509-store" or (errorHandler.buildDepError "crypton-x509-store"))
              (hsPkgs."crypton-x509-validation" or (errorHandler.buildDepError "crypton-x509-validation"))
              (hsPkgs."Win32" or (errorHandler.buildDepError "Win32"))
            ]
            else [ (hsPkgs."unix" or (errorHandler.buildDepError "unix")) ]);
          libs = pkgs.lib.optionals (system.isWindows) [
            (pkgs."advapi32" or (errorHandler.sysDepError "advapi32"))
            (pkgs."bcrypt" or (errorHandler.sysDepError "bcrypt"))
            (pkgs."netapi32" or (errorHandler.sysDepError "netapi32"))
            (pkgs."ole32" or (errorHandler.sysDepError "ole32"))
            (pkgs."oleaut32" or (errorHandler.sysDepError "oleaut32"))
            (pkgs."user32" or (errorHandler.sysDepError "user32"))
            (pkgs."ws2_32" or (errorHandler.sysDepError "ws2_32"))
            (pkgs."iphlpapi" or (errorHandler.sysDepError "iphlpapi"))
            (pkgs."fwpuclnt" or (errorHandler.sysDepError "fwpuclnt"))
            (pkgs."secur32" or (errorHandler.sysDepError "secur32"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "attrset-memory" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."nova-nix" or (errorHandler.buildDepError "nova-nix"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }