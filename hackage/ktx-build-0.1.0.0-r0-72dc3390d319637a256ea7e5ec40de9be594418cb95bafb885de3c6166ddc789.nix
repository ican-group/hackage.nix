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
    flags = { executables = false; };
    package = {
      specVersion = "2.2";
      identifier = { name = "ktx-build"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 IC Rainbow";
      maintainer = "aenor.realm@gmail.com";
      author = "IC Rainbow";
      homepage = "";
      url = "";
      synopsis = "Shake builder for KTX";
      description = "";
      buildType = "Simple";
    };
    components = {
      exes = {
        "ktx-build" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
            (hsPkgs."ktx-font" or (errorHandler.buildDepError "ktx-font"))
            (hsPkgs."msdf-atlas" or (errorHandler.buildDepError "msdf-atlas"))
            (hsPkgs."shake" or (errorHandler.buildDepError "shake"))
            (hsPkgs."shower" or (errorHandler.buildDepError "shower"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."ttf-reader" or (errorHandler.buildDepError "ttf-reader"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."yaml" or (errorHandler.buildDepError "yaml"))
          ];
          buildable = if !flags.executables then false else true;
        };
      };
    };
  }