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
      identifier = { name = "fixfold"; version = "0.1.0.0"; };
      license = "Apache-2.0";
      copyright = "2026 Ole Roel";
      maintainer = "Ole Roel (https://github.com/OleRoel/fixfold/issues)";
      author = "Ole Roel";
      homepage = "https://github.com/OleRoel/fixfold";
      url = "";
      synopsis = "Compile ONNX models to bit-exact fixed-point hardware (Clash) and C";
      description = "fixfold reads a float ONNX neural network, quantizes it to fixed point (Q8.8\nby default) and compiles that one integer model to two targets: a Clash\nstreaming pipeline (one folded block per operator, then VHDL/Verilog) and a\ndependency-free C11 file. Both compute exactly the same integers as the\ngenerator's own reference model.\n.\nThe hardware blocks are in the package fixfold-blocks. A research project for\nsmall networks (MLPs, small CNNs); see the README for scope and limits.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      exes = {
        "fixfold" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."fixfold" or (errorHandler.buildDepError "fixfold"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
          ];
          buildable = true;
        };
      };
    };
  }