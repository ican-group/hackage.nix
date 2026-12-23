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
      identifier = { name = "talos-aeson"; version = "0.2.0.0"; };
      license = "0BSD";
      copyright = "";
      maintainer = "Callan McGill";
      author = "Callan McGill";
      homepage = "https://github.com/boarders/talos";
      url = "";
      synopsis = "Zero-orphan interoperability bridge between talos and aeson";
      description = "Zero-orphan interoperability bridge between @talos@ and @aeson@: @DerivingVia@\nadapters (@ViaTalos@, @ViaAeson@), O(1) @Encoding@ bridges (@toAesonEncoding@,\n@fromAesonEncoding@), direct SIMD @Aeson.Value@ decoding (@decodeAesonValue@,\n@eitherDecodeAeson@), and lossless conversions between @JsonValue@ and\n@Aeson.Value@.\n\nSee <https://github.com/boarders/talos> for full documentation and benchmarks.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "talos-aeson-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
            (hsPkgs."talos" or (errorHandler.buildDepError "talos"))
            (hsPkgs."talos-aeson" or (errorHandler.buildDepError "talos-aeson"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }