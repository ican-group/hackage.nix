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
      identifier = { name = "nano-ui-rgfw"; version = "0.2.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "zacharyachurchill@gmail.com";
      author = "goolord";
      homepage = "https://github.com/goolord/nano-ui";
      url = "";
      synopsis = "RGFW and OpenGL window backend for nano-ui";
      description = "Runs nano-ui views in a native window through RGFW and OpenGL 3.2, with\nthe Cozette bitmap font bundled for text.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."file-embed" or (errorHandler.buildDepError "file-embed"))
          (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
          (hsPkgs."nano-ui-emit" or (errorHandler.buildDepError "nano-ui-emit"))
          (hsPkgs."nano-ui-rgfw-bindings" or (errorHandler.buildDepError "nano-ui-rgfw-bindings"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      exes = {
        "nano-ui-rgfw-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
            (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
            (hsPkgs."nano-ui-emit" or (errorHandler.buildDepError "nano-ui-emit"))
            (hsPkgs."nano-ui-rgfw" or (errorHandler.buildDepError "nano-ui-rgfw"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "nano-ui-rgfw-profile" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
            (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
            (hsPkgs."nano-ui-emit" or (errorHandler.buildDepError "nano-ui-emit"))
            (hsPkgs."nano-ui-rgfw" or (errorHandler.buildDepError "nano-ui-rgfw"))
            (hsPkgs."nano-ui-rgfw-bindings" or (errorHandler.buildDepError "nano-ui-rgfw-bindings"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
      tests = {
        "nano-ui-rgfw-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
            (hsPkgs."nano-ui-emit" or (errorHandler.buildDepError "nano-ui-emit"))
            (hsPkgs."nano-ui-rgfw" or (errorHandler.buildDepError "nano-ui-rgfw"))
            (hsPkgs."nano-ui-rgfw-bindings" or (errorHandler.buildDepError "nano-ui-rgfw-bindings"))
            (hsPkgs."nano-ui-shader" or (errorHandler.buildDepError "nano-ui-shader"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }