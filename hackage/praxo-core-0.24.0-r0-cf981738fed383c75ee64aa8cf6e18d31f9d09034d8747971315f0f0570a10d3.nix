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
      specVersion = "2.4";
      identifier = { name = "praxo-core"; version = "0.24.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "AxisVela <han.hhuiwen@gmail.com>";
      author = "AxisVela";
      homepage = "https://axisvela.github.io/praxo-core/";
      url = "";
      synopsis = "Embeddable MIT-licensed AI agent framework for Haskell";
      description = "PRAXO-CORE (praxocore) is a native Haskell agent framework with tools, policy hooks, typed events, memory,\ncheckpoints, context budgets, middleware, JSON Schema validation,\nand plugin manifest parsing for the PRAXO-CORE agent framework.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        libs = pkgs.lib.optional (system.isWindows) (pkgs."advapi32" or (errorHandler.sysDepError "advapi32"));
        buildable = true;
      };
      exes = {
        "praxo-haskell-conformance" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."praxo-core" or (errorHandler.buildDepError "praxo-core"))
          ];
          buildable = true;
        };
      };
      tests = {
        "wire-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."praxo-core" or (errorHandler.buildDepError "praxo-core"))
          ];
          buildable = true;
        };
      };
    };
  }