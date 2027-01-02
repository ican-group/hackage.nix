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
      identifier = { name = "morpheus-graphql"; version = "0.28.6"; };
      license = "MIT";
      copyright = "(c) 2019 Daviti Nalchevanidze";
      maintainer = "d.nalchevanidze@gmail.com";
      author = "Daviti Nalchevanidze";
      homepage = "https://morpheusgraphql.com";
      url = "";
      synopsis = "Morpheus GraphQL";
      description = "Build GraphQL APIs with your favourite functional language!";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."attoparsec-aeson" or (errorHandler.buildDepError "attoparsec-aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."morpheus-graphql-app" or (errorHandler.buildDepError "morpheus-graphql-app"))
          (hsPkgs."morpheus-graphql-code-gen" or (errorHandler.buildDepError "morpheus-graphql-code-gen"))
          (hsPkgs."morpheus-graphql-core" or (errorHandler.buildDepError "morpheus-graphql-core"))
          (hsPkgs."morpheus-graphql-server" or (errorHandler.buildDepError "morpheus-graphql-server"))
          (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
          (hsPkgs."relude" or (errorHandler.buildDepError "relude"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "morpheus-graphql-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."attoparsec-aeson" or (errorHandler.buildDepError "attoparsec-aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."morpheus-graphql" or (errorHandler.buildDepError "morpheus-graphql"))
            (hsPkgs."morpheus-graphql-app" or (errorHandler.buildDepError "morpheus-graphql-app"))
            (hsPkgs."morpheus-graphql-code-gen" or (errorHandler.buildDepError "morpheus-graphql-code-gen"))
            (hsPkgs."morpheus-graphql-core" or (errorHandler.buildDepError "morpheus-graphql-core"))
            (hsPkgs."morpheus-graphql-server" or (errorHandler.buildDepError "morpheus-graphql-server"))
            (hsPkgs."morpheus-graphql-subscriptions" or (errorHandler.buildDepError "morpheus-graphql-subscriptions"))
            (hsPkgs."morpheus-graphql-tests" or (errorHandler.buildDepError "morpheus-graphql-tests"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."relude" or (errorHandler.buildDepError "relude"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unordered-containers" or (errorHandler.buildDepError "unordered-containers"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }