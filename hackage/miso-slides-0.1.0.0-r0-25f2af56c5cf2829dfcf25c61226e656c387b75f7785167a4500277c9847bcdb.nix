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
      specVersion = "2.2";
      identifier = { name = "miso-slides"; version = "0.1.0.0"; };
      license = "Apache-2.0";
      copyright = "2026 Lennart Augustsson";
      maintainer = "lennart@augustsson.net";
      author = "Lennart Augustsson";
      homepage = "https://github.com/augustss/miso-slides";
      url = "";
      synopsis = "Write presentation slides in Haskell with miso";
      description = "Minimal library for writing presentation slides in Haskell and showing them\nin a browser with miso.  Includes 16:9 responsive slide layouts, keyboard and\ntouch navigation, bookmarks, a laser pointer with drawing, and simple\ndiagrams (flow charts, bit-field layouts, and SVG application graphs).";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."miso" or (errorHandler.buildDepError "miso"))
        ] ++ [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
    };
  }