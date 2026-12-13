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
    flags = {};
    package = {
      specVersion = "3.4";
      identifier = { name = "zstd-hs"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "(c) 2026 Michael Chavinda";
      maintainer = "mschavinda@gmail.com";
      author = "Michael Chavinda";
      homepage = "https://github.com/mchav/zstd-hs";
      url = "";
      synopsis = "Pure Haskell implementation of Zstandard (RFC 8878)";
      description = "A pure Haskell implementation of the Zstandard (zstd) compression and\ndecompression algorithm (RFC 8878), depending only on @base@ and @bytestring@\nfor fast compile times and portability across GHC backends. Supports\nmulti-frame streams, skippable frames, xxHash64 content checksums, raw and\nformatted dictionaries, lazy @ByteString@, and pure incremental streaming.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
        ];
        buildable = true;
      };
      tests = {
        "zstd-hs-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."zstd-hs" or (errorHandler.buildDepError "zstd-hs"))
          ];
          buildable = true;
        };
      };
    };
  }