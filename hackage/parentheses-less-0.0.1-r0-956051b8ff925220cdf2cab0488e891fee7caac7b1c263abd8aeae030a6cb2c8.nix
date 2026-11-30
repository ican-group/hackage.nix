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
      identifier = { name = "parentheses-less"; version = "0.0.1"; };
      license = "BSD-3-Clause";
      copyright = "Daniil Iaitkov 2026";
      maintainer = "dyaitskov@gmail.com";
      author = "Daniil Iaitskov";
      homepage = "http://github.com/yaitskov/parentheses-less";
      url = "";
      synopsis = "left associative dollar operator";
      description = "Built-in\n<https://hackage-content.haskell.org/package/base-4.22.0.0/docs/Prelude.html#v:-36- $>\n(dollar operator) in Haskell has the lowest priotity possible - 0 and\nthis requires using parentheses in situations like follows, because even\na custom comparison operator cannot go lower than 0.\n\n> tests =\n>   [ pure (3 + 2) == Just 5\n>   , runReader (pure 3) 0 == 3\n>   , runReader ask (1 + 2) == 3\n>   , runReader ((+4) <$> ask) 1 + 2 == 7\n>   , s3 (8 `div` 3) (2 * 2) (2 + 2) == 10\n>   , s4 (11 `mod` 3) (8 `div` 3) (2 * 2) (2 + 2) == 12\n>   ]\n\nFlipping associativity of the operator from right to left helps with\nreducing parentheses:\n\n> import ParenthesesLess\n>\n> go = (==)\n> infixl 0 go\n>\n> tests =\n>   [ s3 % 8 `div` 3 % 2 * 2 % 2 + 2 `go` 10\n>   , s3 % 8 `div` 3 + 1 % 2 * 2 % 2 + 2 `go` 11\n>   , s4 % 11 `mod` 3 % 8 `div` 3 % 2 * 2 % 2 + 2 `go` 12 \n>   ]\n\n=== Unicode comma-like operator\n#unicode-comma-like-operator#\n\nPercent is easy to type, but it mixes with arithmetic expressions it is\ncoined to separate. A Unicode comma-like symbol, such as cedilla, offers\nbetter visual perception.\n\n> import ParenthesesLess\n>\n> go = (==)\n> infixl 1 go\n>\n> tests =\n>   [ s3 ¸ 8 `div` 3 ¸ 2 * 2 ¸ 2 + 2 `go` 10\n>   , s3 ¸ 8 `div` 3 + 1 ¸ 2 * 2 ¸ 2 + 2 `go` 11\n>   , s4 ¸ 11 `mod` 3 ¸ 8 `div` 3 ¸ 2 * 2 ¸ 2 + 2 `go` 12\n>   \n>   , runExcept ¸ when ¸¸ 3 < 4 ¸¸ throwE () `go` Left ()\n>   , runExcept ¸ when ¸¸ 3 > 4 ¸¸ throwE () `go` Right ()\n>   , runWriter ¸ tell [True] >> tell [False] `go` ((), [True, False])\n>   , runReader ¸ runWriterT ¸¸ tell [True] >>> lift ask ¸ 3 `go` (3, [True])\n>   \n>   ]\n\n== Development environment\n#development-environment#\n\nHLS should be available inside the default dev shell.\n\n> $ nix develop\n> $ cabal build\n> $ cabal test";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."parentheses-less" or (errorHandler.buildDepError "parentheses-less"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
          ];
          buildable = true;
        };
      };
    };
  }