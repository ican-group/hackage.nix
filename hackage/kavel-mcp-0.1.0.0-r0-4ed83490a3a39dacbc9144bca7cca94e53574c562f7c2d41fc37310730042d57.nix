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
      specVersion = "2.4";
      identifier = { name = "kavel-mcp"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Kavel";
      maintainer = "support@kavel.ai";
      author = "Kavel";
      homepage = "https://www.kavel.ai/";
      url = "";
      synopsis = "Zero-dependency Streamable HTTP MCP client payload builder for Kavel";
      description = "Kavel is a free AI video generator and AI image generator — 4K clips with\nsound, and images you can run without an account or a card.\n\nThis zero-dependency Haskell 2010 library provides typed model catalogs,\nstudio route helpers, and RFC 8259-escaped JSON-RPC 2.0 request builders for\nconnecting Haskell services and AI agents to Kavel's hosted Streamable HTTP\nModel Context Protocol (MCP) endpoint at <https://www.kavel.ai/api/mcp>.\n\nOfficial homepage: <https://www.kavel.ai/>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      tests = {
        "kavel-mcp-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."kavel-mcp" or (errorHandler.buildDepError "kavel-mcp"))
          ];
          buildable = true;
        };
      };
    };
  }