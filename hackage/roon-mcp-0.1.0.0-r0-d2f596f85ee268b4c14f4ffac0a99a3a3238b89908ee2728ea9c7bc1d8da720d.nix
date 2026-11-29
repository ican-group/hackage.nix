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
      specVersion = "3.12";
      identifier = { name = "roon-mcp"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Xavier Dectot <xavier@wheredoibegin.fr>";
      author = "Xavier Dectot";
      homepage = "https://github.com/GuillaumedeVolpiano/roon_mcp";
      url = "";
      synopsis = "An MCP server that plays music on Roon";
      description = "A Model Context Protocol server, over stdio, that lets an assistant play\nmusic on a Roon system: list the zones and their queues, search and\nbrowse the library, queue or play tracks, albums, playlists and radios,\ncontrol playback, volume and playback options, move what plays to\nanother zone, and fetch images such as covers. Built on roon-api and\neffectful-mcp. Not affiliated with Roon Labs.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-core" or (errorHandler.buildDepError "effectful-core"))
          (hsPkgs."effectful-mcp" or (errorHandler.buildDepError "effectful-mcp"))
          (hsPkgs."roon-api" or (errorHandler.buildDepError "roon-api"))
          (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      exes = {
        "roon-mcp" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."effectful-mcp" or (errorHandler.buildDepError "effectful-mcp"))
            (hsPkgs."roon-api" or (errorHandler.buildDepError "roon-api"))
            (hsPkgs."roon-mcp" or (errorHandler.buildDepError "roon-mcp"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
      tests = {
        "roon-mcp-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."effectful-core" or (errorHandler.buildDepError "effectful-core"))
            (hsPkgs."effectful-mcp" or (errorHandler.buildDepError "effectful-mcp"))
            (hsPkgs."roon-api" or (errorHandler.buildDepError "roon-api"))
            (hsPkgs."roon-mcp" or (errorHandler.buildDepError "roon-mcp"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }