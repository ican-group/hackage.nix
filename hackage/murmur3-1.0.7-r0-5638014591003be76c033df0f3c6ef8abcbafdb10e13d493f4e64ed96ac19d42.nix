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
      specVersion = "1.12";
      identifier = { name = "murmur3"; version = "1.0.7"; };
      license = "MIT";
      copyright = "";
      maintainer = "jprupp@protonmail.ch";
      author = "JP Rupp";
      homepage = "https://github.com/jprupp/murmur3#readme";
      url = "";
      synopsis = "Pure Haskell implementation of the MurmurHash3 x86 algorithm";
      description = "MurmurHash3 is a non-cryptographic hash function suitable for general\nhash-based lookup. This package provides the 32-bit x86 variant, which\nclosely follows the reference implementation:\n<https://github.com/aappleby/smhasher/blob/master/src/MurmurHash3.cpp>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."cereal" or (errorHandler.buildDepError "cereal"))
        ];
        buildable = true;
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."murmur3" or (errorHandler.buildDepError "murmur3"))
          ];
          buildable = true;
        };
      };
    };
  }