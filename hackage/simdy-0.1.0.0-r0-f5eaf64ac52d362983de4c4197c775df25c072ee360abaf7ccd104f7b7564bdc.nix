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
    flags = { no-simd = false; haswell = false; avx512 = false; llvm = true; };
    package = {
      specVersion = "3.4";
      identifier = { name = "simdy"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 ARATA Mizuki";
      maintainer = "minorinoki@gmail.com";
      author = "ARATA Mizuki";
      homepage = "";
      url = "";
      synopsis = "Wrappers around GHC's SIMD primitives.";
      description = "Please see the README on GitHub at <https://github.com/minoki/haskell-simdy#readme>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = (([
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
          (hsPkgs."simdy".components.sublibs.no-simd or (errorHandler.buildDepError "simdy:no-simd"))
        ] ++ pkgs.lib.optional (!flags.no-simd && (flags.llvm || compiler.isGhc && compiler.version.ge "9.12" && system.isX86_64 || compiler.isGhc && compiler.version.ge "9.15" && system.isAarch64)) (hsPkgs."simdy".components.sublibs.vl128 or (errorHandler.buildDepError "simdy:vl128"))) ++ pkgs.lib.optional (!flags.no-simd && (flags.haswell || flags.avx512) && flags.llvm) (hsPkgs."simdy".components.sublibs.vl256 or (errorHandler.buildDepError "simdy:vl256"))) ++ pkgs.lib.optional (!flags.no-simd && flags.avx512 && flags.llvm) (hsPkgs."simdy".components.sublibs.vl512 or (errorHandler.buildDepError "simdy:vl512"));
        buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
          then false
          else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
          then false
          else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
          then false
          else true);
      };
      sublibs = {
        "common" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          ];
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true);
        };
        "no-simd" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
          ];
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true);
        };
        "vl128-c" = { buildable = true; };
        "vl128" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
            (hsPkgs."simdy".components.sublibs.vl128-c or (errorHandler.buildDepError "simdy:vl128-c"))
          ] ++ pkgs.lib.optional (compiler.isGhc && compiler.version.ge "9.12") (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"));
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true) && (if system.isX86_64 && !flags.llvm && (compiler.isGhc && compiler.version.lt "9.12")
            then false
            else true) && (if system.isAarch64 && (flags.llvm && (compiler.isGhc && compiler.version.lt "9.12") || !flags.llvm && (compiler.isGhc && compiler.version.lt "9.15"))
            then false
            else true);
        };
        "vl256-c" = {
          buildable = if !(system.isI386 || system.isX86_64)
            then false
            else true;
        };
        "vl256" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
            (hsPkgs."simdy".components.sublibs.vl128 or (errorHandler.buildDepError "simdy:vl128"))
            (hsPkgs."simdy".components.sublibs.vl256-c or (errorHandler.buildDepError "simdy:vl256-c"))
          ] ++ pkgs.lib.optional (compiler.isGhc && compiler.version.ge "9.12") (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"));
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true) && (if !flags.llvm || !(flags.haswell || flags.avx512)
            then false
            else true);
        };
        "vl512-c" = {
          buildable = if !(system.isI386 || system.isX86_64)
            then false
            else true;
        };
        "vl512" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
            (hsPkgs."simdy".components.sublibs.vl128 or (errorHandler.buildDepError "simdy:vl128"))
            (hsPkgs."simdy".components.sublibs.vl256 or (errorHandler.buildDepError "simdy:vl256"))
            (hsPkgs."simdy".components.sublibs.vl512-c or (errorHandler.buildDepError "simdy:vl512-c"))
          ] ++ pkgs.lib.optional (compiler.isGhc && compiler.version.ge "9.12") (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"));
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true) && (if flags.avx512 && system.isWindows && (compiler.isGhc && compiler.version.eq "9.10.2" || compiler.isGhc && compiler.version.eq "9.10.3" || compiler.isGhc && compiler.version.eq "9.12.4")
            then false
            else true) && (if !flags.llvm || !flags.avx512
            then false
            else true);
        };
        "plugin" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."simdy".components.sublibs.common or (errorHandler.buildDepError "simdy:common"))
            (hsPkgs."ghc" or (errorHandler.buildDepError "ghc"))
            (hsPkgs."ghc-tcplugin-api" or (errorHandler.buildDepError "ghc-tcplugin-api"))
          ] ++ pkgs.lib.optional (compiler.isGhc && compiler.version.ge "9.12") (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"));
          buildable = (if compiler.isGhc && compiler.version.eq "9.10.1"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.12.1" || compiler.isGhc && compiler.version.eq "9.12.2" || compiler.isGhc && compiler.version.eq "9.12.3"
            then false
            else true) && (if compiler.isGhc && compiler.version.eq "9.14.1"
            then false
            else true);
        };
      };
      tests = {
        "simdy-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."simdy" or (errorHandler.buildDepError "simdy"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
        "shuffle-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."simdy" or (errorHandler.buildDepError "simdy"))
            (hsPkgs."simdy".components.sublibs.plugin or (errorHandler.buildDepError "simdy:plugin"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
        "float-minmax-test" = {
          depends = [
            (hsPkgs."simdy" or (errorHandler.buildDepError "simdy"))
            (hsPkgs."simdy".components.sublibs.vl128-c or (errorHandler.buildDepError "simdy:vl128-c"))
          ] ++ pkgs.lib.optionals (system.isI386 || system.isX86_64) [
            (hsPkgs."simdy".components.sublibs.vl256-c or (errorHandler.buildDepError "simdy:vl256-c"))
            (hsPkgs."simdy".components.sublibs.vl512-c or (errorHandler.buildDepError "simdy:vl512-c"))
          ];
          buildable = true;
        };
        "double-minmax-test" = {
          depends = [
            (hsPkgs."simdy" or (errorHandler.buildDepError "simdy"))
            (hsPkgs."simdy".components.sublibs.vl128-c or (errorHandler.buildDepError "simdy:vl128-c"))
          ] ++ pkgs.lib.optionals (system.isI386 || system.isX86_64) [
            (hsPkgs."simdy".components.sublibs.vl256-c or (errorHandler.buildDepError "simdy:vl256-c"))
            (hsPkgs."simdy".components.sublibs.vl512-c or (errorHandler.buildDepError "simdy:vl512-c"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "simdy-benchmark" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."simdy" or (errorHandler.buildDepError "simdy"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
          ];
          buildable = true;
        };
      };
    };
  }