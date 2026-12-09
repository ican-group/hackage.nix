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
      identifier = { name = "mitchell-gravity-set"; version = "0.2.2.2"; };
      license = "MIT";
      copyright = "2020-2026 Fred Mitchell";
      maintainer = "fred.mitchell@atomlogik.de";
      author = "Fred Mitchell";
      homepage = "https://github.com/flajann2/mitchell-gravity-set-hs#readme";
      url = "";
      synopsis = "The Mitchell Gravity Set, a 3D fractal from Newtonian gravity";
      description = "Computes and interactively explores the Mitchell Gravity Set. Particles\nreleased at rest among a few stars (arranged on the Platonic solids, or\nplaced by hand, with negative masses allowed) move under Newtonian\ngravity, one Euler step at a time; how long each takes to escape, and\nwhich star it passes closest to, form a fractal field over 3D space.\n\nThe library (the MGS modules) is the pure compute core: vectors, gravity, the\nEuler step, fractional escape times, closest-star basins, the field\ngrid with Gaussian smoothing, and iso-surfaces by marching tetrahedra.\n\nThe @mgs@ executable is an interactive explorer built on h-raylib: a\nconfig window with a live 3D view of the stars and moving point masses,\nand a second window drawing the set itself as a glowing volume or\nnested surfaces, computed on the GPU, recomputed live as you change\nthe stars. It needs OpenGL 3.3 and X11 (or XWayland), and runs on\nLinux.\n\nSee the README on GitHub for pictures and a full guide:\n<https://github.com/flajann2/mitchell-gravity-set-hs#readme>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."parallel" or (errorHandler.buildDepError "parallel"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."yaml" or (errorHandler.buildDepError "yaml"))
        ];
        buildable = true;
      };
      exes = {
        "mgs" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."h-raylib" or (errorHandler.buildDepError "h-raylib"))
            (hsPkgs."mitchell-gravity-set" or (errorHandler.buildDepError "mitchell-gravity-set"))
            (hsPkgs."parallel" or (errorHandler.buildDepError "parallel"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."mitchell-gravity-set" or (errorHandler.buildDepError "mitchell-gravity-set"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }