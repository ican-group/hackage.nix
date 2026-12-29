{
  "0.1.0.0" = {
    sha256 = "873fb2f2dd009d2ac914f7140fe7412e269ad54d339bf6db13981c410240233b";
    revisions = {
      r0 = {
        nix = import ../hackage/exchangealgebra-einvoice-0.1.0.0-r0-b59ea19a57d0ebd9a55b4ad0fb8b9daf2a2e59619c7a0d3587dc004ad0e2f4c3.nix;
        revNum = 0;
        sha256 = "b59ea19a57d0ebd9a55b4ad0fb8b9daf2a2e59619c7a0d3587dc004ad0e2f4c3";
      };
      r1 = {
        nix = import ../hackage/exchangealgebra-einvoice-0.1.0.0-r1-4654aec4f0c3c14dfc3db022e332b265051ece14bf4e50b68c7459e99214916b.nix;
        revNum = 1;
        sha256 = "4654aec4f0c3c14dfc3db022e332b265051ece14bf4e50b68c7459e99214916b";
      };
      r2 = {
        nix = import ../hackage/exchangealgebra-einvoice-0.1.0.0-r2-c932183ce5fc1e1586a0c6fbb4d09b7d716b6c1f66fef72473f48228ecaf9c21.nix;
        revNum = 2;
        sha256 = "c932183ce5fc1e1586a0c6fbb4d09b7d716b6c1f66fef72473f48228ecaf9c21";
      };
      default = "r2";
    };
  };
}