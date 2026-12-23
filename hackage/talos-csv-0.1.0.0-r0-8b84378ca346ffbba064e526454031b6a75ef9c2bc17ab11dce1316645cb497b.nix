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
    flags = { simd = true; c-simd = false; build-examples = false; };
    package = {
      specVersion = "3.4";
      identifier = { name = "talos-csv"; version = "0.1.0.0"; };
      license = "0BSD";
      copyright = "";
      maintainer = "Callan McGill";
      author = "Callan McGill";
      homepage = "https://github.com/boarders/talos-csv";
      url = "";
      synopsis = "SIMD-accelerated RFC 4180 CSV/DSV parser, streaming folds, and encoder";
      description = "An RFC 4180 CSV\\/DSV parser, O(1) column-projection engine, composable\nstreaming fold library, and encoder built on @talos-simd@ (GHC 10 native\n128-bit SIMD primops, with a portable SWAR fallback).\n\n== QuickStart\n\n@\n{-# LANGUAGE DataKinds, DeriveGeneric, DerivingStrategies, DerivingVia, OverloadedStrings, TypeApplications #-}\n\nimport Data.Int (Int64)\nimport Data.Talos.Csv.Prelude\nimport Data.Text (Text)\n\ndata Trade = Trade\n  { ticker :: !(Col \"symbol\" Text)\n  , price  :: !Double\n  , qty    :: !Int64\n  , note   :: !(ColOpt \"comment\" Text)\n  } deriving stock (Show, Eq, Generic)\n    deriving (FromNamedRecord, ToNamedRecord) via (Generically Trade)\n\nmain :: IO ()\nmain = do\n  let csv = \"id,symbol,exchange,price,qty,extra\\\\n1,AAPL,NASDAQ,189.5,100,ignored\\\\n2,NVDA,NYSE,132.25,250,ignored\\\\n\"\n  print (decodeNamed \\@Trade csv)\n  print (foldCsvNamedF \\@Trade csv ((,) \\<$\\> lengthF \\<*\\> sumByF price))\n  print (encodeNamed [Trade (Col \\\"AAPL\\\") 189.5 100 (ColOpt (Just \"fill, partial\"))])\n@\n\nFor benchmarks, column selection (@Col@, @ColOpt@, @ColAt@, @Cols@,\n@RowQuery@), streaming folds (@Data.Talos.Csv.Fold@), effectful @DecoderT@,\nerror diagnostics, dirty-CSV partitioning, and SIMD backend flags\n(@-f-simd@, @-f+c-simd@), see the full README on GitHub:\n<https://github.com/boarders/talos-csv>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
          (hsPkgs."hashable" or (errorHandler.buildDepError "hashable"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."talos-simd" or (errorHandler.buildDepError "talos-simd"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ] ++ (if flags.simd
          then [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."ghc-prim" or (errorHandler.buildDepError "ghc-prim"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          ]
          else [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          ]);
        buildable = true;
      };
      exes = {
        "talos-csv-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = if flags.build-examples then true else false;
        };
      };
      tests = {
        "talos-csv-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."cassava" or (errorHandler.buildDepError "cassava"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "talos-csv-readme-examples" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
        "talos-csv-doctest" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "talos-csv-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."cassava" or (errorHandler.buildDepError "cassava"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."talos-csv" or (errorHandler.buildDepError "talos-csv"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }