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
    flags = {
      embed-core-libs = true;
      hackage = true;
      pretty-ui = true;
      fuzz = true;
    };
    package = {
      specVersion = "3.8";
      identifier = { name = "aihc"; version = "1.3.0"; };
      license = "Unlicense";
      copyright = "";
      maintainer = "lemmih@gmail.com";
      author = "David Himmelstrup";
      homepage = "https://github.com/ai-haskell-compiler/aihc";
      url = "";
      synopsis = "The AIHC compiler and its command-line tool";
      description = "The AIHC package contains the compiler and its command-line tool.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = (([
          (hsPkgs."aihc".components.sublibs.doc or (errorHandler.buildDepError "aihc:doc"))
          (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
          (hsPkgs."aihc".components.sublibs.package-plan or (errorHandler.buildDepError "aihc:package-plan"))
          (hsPkgs."aihc-cabal-syntax" or (errorHandler.buildDepError "aihc-cabal-syntax"))
          (hsPkgs."aihc-cpp" or (errorHandler.buildDepError "aihc-cpp"))
          (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
          (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
          (hsPkgs."aihc-parser".components.sublibs.flat or (errorHandler.buildDepError "aihc-parser:flat"))
          (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
          (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
          (hsPkgs."aihc-resolve" or (errorHandler.buildDepError "aihc-resolve"))
          (hsPkgs."aihc-tc" or (errorHandler.buildDepError "aihc-tc"))
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."async" or (errorHandler.buildDepError "async"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."cryptohash-sha256" or (errorHandler.buildDepError "cryptohash-sha256"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"))
          (hsPkgs."megaparsec" or (errorHandler.buildDepError "megaparsec"))
          (hsPkgs."monoidmap" or (errorHandler.buildDepError "monoidmap"))
          (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
          (hsPkgs."prettyprinter" or (errorHandler.buildDepError "prettyprinter"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."zstd" or (errorHandler.buildDepError "zstd"))
        ] ++ pkgs.lib.optionals (flags.hackage) [
          (hsPkgs."aihc".components.sublibs.hackage-fetch or (errorHandler.buildDepError "aihc:hackage-fetch"))
          (hsPkgs."aihc".components.sublibs.http or (errorHandler.buildDepError "aihc:http"))
        ]) ++ pkgs.lib.optional (flags.pretty-ui) (hsPkgs."terminal-size" or (errorHandler.buildDepError "terminal-size"))) ++ pkgs.lib.optional (flags.fuzz && !system.isWasi) (hsPkgs."aihc".components.sublibs.fuzz or (errorHandler.buildDepError "aihc:fuzz"));
        buildable = true;
      };
      sublibs = {
        "hackage" = {
          depends = [
            (hsPkgs."aihc-cabal-syntax" or (errorHandler.buildDepError "aihc-cabal-syntax"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "doc" = {
          depends = [
            (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."monoidmap" or (errorHandler.buildDepError "monoidmap"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          buildable = true;
        };
        "json" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "hackage-fetch" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc".components.sublibs.http or (errorHandler.buildDepError "aihc:http"))
            (hsPkgs."aihc".components.sublibs.json or (errorHandler.buildDepError "aihc:json"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cryptohash-sha256" or (errorHandler.buildDepError "cryptohash-sha256"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."tar" or (errorHandler.buildDepError "tar"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
          ];
          buildable = if !flags.hackage then false else true;
        };
        "http" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          ] ++ pkgs.lib.optionals (!system.isWasi) [
            (hsPkgs."crypton-connection" or (errorHandler.buildDepError "crypton-connection"))
            (hsPkgs."crypton-x509-system" or (errorHandler.buildDepError "crypton-x509-system"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          buildable = if !flags.hackage then false else true;
        };
        "package-plan" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc-cabal-syntax" or (errorHandler.buildDepError "aihc-cabal-syntax"))
            (hsPkgs."aihc-cpp" or (errorHandler.buildDepError "aihc-cpp"))
            (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
            (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
            (hsPkgs."aihc-parser".components.sublibs.flat or (errorHandler.buildDepError "aihc-parser:flat"))
            (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
            (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cryptohash-sha256" or (errorHandler.buildDepError "cryptohash-sha256"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."megaparsec" or (errorHandler.buildDepError "megaparsec"))
            (hsPkgs."monoidmap" or (errorHandler.buildDepError "monoidmap"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ] ++ pkgs.lib.optional (flags.embed-core-libs) (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"));
          buildable = true;
        };
        "fuzz" = {
          depends = [
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cryptohash-sha256" or (errorHandler.buildDepError "cryptohash-sha256"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ];
          buildable = true;
        };
      };
      exes = {
        "aihc" = {
          depends = [
            (hsPkgs."aihc" or (errorHandler.buildDepError "aihc"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
          ];
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."aihc" or (errorHandler.buildDepError "aihc"))
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc".components.sublibs.json or (errorHandler.buildDepError "aihc:json"))
            (hsPkgs."aihc".components.sublibs.package-plan or (errorHandler.buildDepError "aihc:package-plan"))
            (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
            (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
            (hsPkgs."aihc-parser".components.sublibs.flat or (errorHandler.buildDepError "aihc-parser:flat"))
            (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
            (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
            (hsPkgs."aihc-resolve" or (errorHandler.buildDepError "aihc-resolve"))
            (hsPkgs."aihc-tc" or (errorHandler.buildDepError "aihc-tc"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."prettyprinter" or (errorHandler.buildDepError "prettyprinter"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ] ++ pkgs.lib.optional (flags.fuzz) (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"));
          libs = [ (pkgs."ffi" or (errorHandler.sysDepError "ffi")) ];
          buildable = true;
        };
        "hackage-spec" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc-cabal-syntax" or (errorHandler.buildDepError "aihc-cabal-syntax"))
            (hsPkgs."aihc-cpp" or (errorHandler.buildDepError "aihc-cpp"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "hackage-fetch-spec" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc".components.sublibs.hackage-fetch or (errorHandler.buildDepError "aihc:hackage-fetch"))
            (hsPkgs."aihc".components.sublibs.http or (errorHandler.buildDepError "aihc:http"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."crypton-connection" or (errorHandler.buildDepError "crypton-connection"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."tar" or (errorHandler.buildDepError "tar"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
            (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
          ];
          buildable = if !flags.hackage then false else true;
        };
        "package-plan-spec" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.hackage or (errorHandler.buildDepError "aihc:hackage"))
            (hsPkgs."aihc".components.sublibs.hackage-fetch or (errorHandler.buildDepError "aihc:hackage-fetch"))
            (hsPkgs."aihc".components.sublibs.package-plan or (errorHandler.buildDepError "aihc:package-plan"))
            (hsPkgs."aihc-cabal-syntax" or (errorHandler.buildDepError "aihc-cabal-syntax"))
            (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
            (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
            (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
            (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = if !flags.hackage then false else true;
        };
        "fuzz-spec" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.fuzz or (errorHandler.buildDepError "aihc:fuzz"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = if !flags.fuzz then false else true;
        };
        "json-spec" = {
          depends = [
            (hsPkgs."aihc".components.sublibs.json or (errorHandler.buildDepError "aihc:json"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }