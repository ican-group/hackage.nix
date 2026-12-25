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
      specVersion = "3.0";
      identifier = { name = "toolfile"; version = "0.5.0"; };
      license = "Apache-2.0";
      copyright = "";
      maintainer = "Mihai Bojin";
      author = "Mihai Bojin";
      homepage = "https://github.com/toolfile/toolfile";
      url = "";
      synopsis = "Reads the .toolfile settings for a directory, nearest file winning";
      description = "Reads the .toolfile settings that apply to a directory, as the specification at <https://github.com/toolfile/toolfile/blob/main/SPEC.md> defines them.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."toml-parser" or (errorHandler.buildDepError "toml-parser"))
        ];
        buildable = true;
      };
      tests = {
        "cases" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."toml-parser" or (errorHandler.buildDepError "toml-parser"))
            (hsPkgs."toolfile" or (errorHandler.buildDepError "toolfile"))
          ];
          buildable = true;
        };
      };
    };
  }