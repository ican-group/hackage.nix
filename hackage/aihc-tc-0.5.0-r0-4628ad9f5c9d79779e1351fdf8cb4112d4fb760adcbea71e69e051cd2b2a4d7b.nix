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
      specVersion = "3.8";
      identifier = { name = "aihc-tc"; version = "0.5.0"; };
      license = "Unlicense";
      copyright = "";
      maintainer = "lemmih@gmail.com";
      author = "David Himmelstrup";
      homepage = "https://github.com/ai-haskell-compiler/aihc";
      url = "";
      synopsis = "OutsideIn(X) type checker for parsed Haskell modules";
      description = "This library does the type checks of the AIHC compiler. Its input is a\nHaskell module that aihc-resolve resolved. Its output is the same module\nwith types, kinds, and evidence.\nVersion 0.1.0.0 is an early release.\nThe interface can change before version 1.0.0.0.\nA change that breaks the interface increases the second version number.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
          (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
          (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
          (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
          (hsPkgs."aihc-resolve" or (errorHandler.buildDepError "aihc-resolve"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."monoidmap" or (errorHandler.buildDepError "monoidmap"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."aihc-parser" or (errorHandler.buildDepError "aihc-parser"))
            (hsPkgs."aihc-parser".components.sublibs.data or (errorHandler.buildDepError "aihc-parser:data"))
            (hsPkgs."aihc-parser".components.sublibs.flat or (errorHandler.buildDepError "aihc-parser:flat"))
            (hsPkgs."aihc-parser".components.sublibs.generic or (errorHandler.buildDepError "aihc-parser:generic"))
            (hsPkgs."aihc-parser".components.sublibs.nfdata or (errorHandler.buildDepError "aihc-parser:nfdata"))
            (hsPkgs."aihc-resolve" or (errorHandler.buildDepError "aihc-resolve"))
            (hsPkgs."aihc-tc" or (errorHandler.buildDepError "aihc-tc"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."prettyprinter" or (errorHandler.buildDepError "prettyprinter"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."yaml" or (errorHandler.buildDepError "yaml"))
          ];
          buildable = true;
        };
      };
    };
  }