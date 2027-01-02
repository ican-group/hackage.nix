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
    flags = { check-bounds = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "fast-xml"; version = "0.3.1.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Lorenzo";
      author = "Lorenzo";
      homepage = "https://github.com/lorenzo/fast-xml";
      url = "";
      synopsis = "A fast, complete, well-formedness-checking XML 1.0 parser built on flatparse";
      description = "A fast, complete, non-validating XML 1.0 parser for strict 'ByteString'\ninput, built on @flatparse@. It checks well-formedness fully, handles\nDTD entities and attribute defaults, and passes the applicable W3C XML\nConformance Test Suite.\n\nInterfaces:\n\n* \"Text.XML.Fast\": an ordinary DOM, with query helpers and rendering.\n\n* \"Text.XML.Fast.Compact\": a read-only DOM in one flat array, the fastest\n  way to read data out of a large document.\n\n* \"Text.XML.Fast.SAX\": a fold over events, and over selected elements one\n  at a time.\n\n* \"Text.XML.Fast.File\": memory-mapped files, for documents larger than\n  memory.\n\n* \"Text.XML.Fast.Stream\": an incremental parser for input that arrives in\n  chunks, with adapters in @fast-xml-conduit@ and @fast-xml-streamly@.\n\n* \"Text.XML.Fast.Namespace\": namespace resolution.\n\n* \"Text.XML.Fast.XHTML\": XHTML with the named entities of HTML, and\n  rendering as HTML.\n\nSafe by default: no external entities, and capped entity expansion.\nAccepts UTF-8, UTF-16, US-ASCII and ISO-8859-1.\n\n__Strings you keep keep the whole input in memory.__ Names, attribute\nvalues and text are slices of the input, not copies, so one short string\nkept from a large document keeps all of it alive. Copy what outlives the\ndocument, with 'Data.ByteString.copy' or 'Text.XML.Fast.Types.copyElement'.\n\nSee the README for examples and benchmarks.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."flatparse" or (errorHandler.buildDepError "flatparse"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."text-builder-linear" or (errorHandler.buildDepError "text-builder-linear"))
        ] ++ pkgs.lib.optional (!system.isWindows && !system.isWasi && !system.isWasm32) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
        buildable = true;
      };
      tests = {
        "fast-xml-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
        "fast-xml-inspection" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."flatparse" or (errorHandler.buildDepError "flatparse"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."inspection-testing" or (errorHandler.buildDepError "inspection-testing"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "fast-xml-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
            (hsPkgs."hexml" or (errorHandler.buildDepError "hexml"))
            (hsPkgs."xeno" or (errorHandler.buildDepError "xeno"))
            (hsPkgs."xml" or (errorHandler.buildDepError "xml"))
            (hsPkgs."xml-conduit" or (errorHandler.buildDepError "xml-conduit"))
          ];
          buildable = true;
        };
      };
    };
  }