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
    flags = { llvm = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "mssmt-lmdb"; version = "0.1.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "jared@jtobin.io";
      author = "Jared Tobin";
      homepage = "";
      url = "";
      synopsis = "An LMDB-backed Merkle-Sum Sparse Merkle Tree.";
      description = "A Merkle-Sum Sparse Merkle Tree (MS-SMT) held in an LMDB environment,\nvia mssmt and ppad-lmdb.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."mssmt" or (errorHandler.buildDepError "mssmt"))
          (hsPkgs."ppad-lmdb" or (errorHandler.buildDepError "ppad-lmdb"))
        ];
        buildable = true;
      };
      tests = {
        "mssmt-lmdb-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."mssmt" or (errorHandler.buildDepError "mssmt"))
            (hsPkgs."mssmt-lmdb" or (errorHandler.buildDepError "mssmt-lmdb"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "mssmt-lmdb-bench" = {
          depends = [
            (hsPkgs."array" or (errorHandler.buildDepError "array"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."criterion" or (errorHandler.buildDepError "criterion"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."mssmt" or (errorHandler.buildDepError "mssmt"))
            (hsPkgs."mssmt-lmdb" or (errorHandler.buildDepError "mssmt-lmdb"))
            (hsPkgs."ppad-lmdb" or (errorHandler.buildDepError "ppad-lmdb"))
            (hsPkgs."ppad-sha256" or (errorHandler.buildDepError "ppad-sha256"))
          ];
          buildable = true;
        };
      };
    };
  }