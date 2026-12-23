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
    flags = { use-pkg-config = false; };
    package = {
      specVersion = "3.6";
      identifier = { name = "pcre-light"; version = "0.5.0.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2007-2010. Don Stewart <dons@galois.com>";
      maintainer = "Daniel Casanueva <coding `at` danielcasanueva.eu>";
      author = "Don Stewart";
      homepage = "";
      url = "";
      synopsis = "Portable regex library for Perl 5 compatible regular expressions";
      description = "A small, efficient and portable regex library for Perl 5 compatible regular expressions.\n.\nThe PCRE2 library is a set of functions that implement regular\nexpression pattern matching using the same syntax and semantics as Perl 5.\n.\nIf installation fails with missing pcre2/pkg-config, try installing\nthe @libpcre2-dev@ package (linux) or running @brew install pcre2 pkg-config@ (macOS).";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
        ];
        libs = pkgs.lib.optional (!flags.use-pkg-config) (pkgs."pcre2-8" or (errorHandler.sysDepError "pcre2-8"));
        pkgconfig = pkgs.lib.optional (flags.use-pkg-config) (pkgconfPkgs."libpcre2-8" or (errorHandler.pkgConfDepError "libpcre2-8"));
        buildable = true;
      };
      tests = {
        "unit" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."pcre-light" or (errorHandler.buildDepError "pcre-light"))
          ];
          buildable = true;
        };
      };
    };
  }