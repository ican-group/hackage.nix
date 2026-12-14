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
    flags = { dev = false; };
    package = {
      specVersion = "1.18";
      identifier = { name = "packstream-bolt"; version = "0.2.0.0"; };
      license = "Apache-2.0";
      copyright = "(c) 2023-2026 philippedev101";
      maintainer = "philippedev101@gmail.com";
      author = "philippedev101";
      homepage = "https://github.com/philippedev101/packstream#readme";
      url = "";
      synopsis = "PackStream v1 binary serialization format";
      description = "Pure Haskell implementation of the PackStream v1 binary serialization format,\nused as the wire format by Neo4j's Bolt protocol.\n\nProvides a strict AST covering all nine PackStream v1 value types with\nconstruction-time structure arity safety (0 to 15 fields), typed decoding\nerrors (@PackStreamError@ in \"Data.PackStream.Error\"), configurable container\nnesting depth limits (@DecodeLimits@ in \"Data.PackStream\"), and direct\n@Data.ByteString.Builder@ encoding with minimal dependencies.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "packstream-bolt-test" = {
          depends = [
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."packstream-bolt" or (errorHandler.buildDepError "packstream-bolt"))
            (hsPkgs."sandwich" or (errorHandler.buildDepError "sandwich"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }