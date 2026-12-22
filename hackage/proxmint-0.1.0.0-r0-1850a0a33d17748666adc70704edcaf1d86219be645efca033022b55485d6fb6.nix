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
      identifier = { name = "proxmint"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Proxmint";
      maintainer = "support@proxmint.com";
      author = "Priandhika";
      homepage = "https://proxmint.com/docs/api";
      url = "";
      synopsis = "Client for the Proxmint free proxy list and proxy price list";
      description = "A small client for two public Proxmint API endpoints that need no key and no\naccount:\n.\n* the free proxy list: HTTP, HTTPS, SOCKS4 and SOCKS5 proxies, each checked\n  with a real request through it within the last 30 minutes, filtered by\n  protocol, country and anonymity and sorted by score, latency, uptime or\n  last check;\n.\n* the list prices of the paid datacenter, residential, premium residential\n  and mobile proxy pools, per prepaid GB pack.\n.\nSee the \"Proxmint\" module to get started, and <https://proxmint.com/docs/api>\nfor the API itself.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
          (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."proxmint" or (errorHandler.buildDepError "proxmint"))
          ];
          buildable = true;
        };
      };
    };
  }