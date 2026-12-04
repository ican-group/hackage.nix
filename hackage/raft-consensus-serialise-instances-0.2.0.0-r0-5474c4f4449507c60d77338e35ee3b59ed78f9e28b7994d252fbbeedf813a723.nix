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
      identifier = {
        name = "raft-consensus-serialise-instances";
        version = "0.2.0.0";
      };
      license = "BSD-3-Clause";
      copyright = "Laurent P. René de Cotret";
      maintainer = "laurent.decotret@outlook.com";
      author = "Laurent P. René de Cotret";
      homepage = "https://github.com/LaurentRDC/distributed-consensus";
      url = "";
      synopsis = "Serialise instances for the raft-consensus library";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."raft-consensus" or (errorHandler.buildDepError "raft-consensus"))
          (hsPkgs."serialise" or (errorHandler.buildDepError "serialise"))
        ];
        buildable = true;
      };
      tests = {
        "rcsi-interface-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."raft-consensus" or (errorHandler.buildDepError "raft-consensus"))
            (hsPkgs."raft-consensus-serialise-instances" or (errorHandler.buildDepError "raft-consensus-serialise-instances"))
            (hsPkgs."serialise" or (errorHandler.buildDepError "serialise"))
          ];
          buildable = true;
        };
        "rcsi-roundtrip-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."raft-consensus" or (errorHandler.buildDepError "raft-consensus"))
            (hsPkgs."raft-consensus-serialise-instances" or (errorHandler.buildDepError "raft-consensus-serialise-instances"))
            (hsPkgs."serialise" or (errorHandler.buildDepError "serialise"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
          ];
          buildable = true;
        };
      };
    };
  }