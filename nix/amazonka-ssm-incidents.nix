{
  "2.0" = {
    sha256 = "3362f14b2c6ea28c6e3a4c7f35f35884fd581e1c58b837c0d37c8e4c72e12831";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ssm-incidents-2.0-r0-701010b4e090203ee99215cebd311e04b22acf64958754e049002d40f014e347.nix;
        revNum = 0;
        sha256 = "701010b4e090203ee99215cebd311e04b22acf64958754e049002d40f014e347";
      };
      r1 = {
        nix = import ../hackage/amazonka-ssm-incidents-2.0-r1-f973d728e1a8e83aeb88ae6128c30de1115837121888338d9efcc04491892893.nix;
        revNum = 1;
        sha256 = "f973d728e1a8e83aeb88ae6128c30de1115837121888338d9efcc04491892893";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "9d0b8790fe6cfc326ef8bb1131752e108fed815e3e1a2491371ec114f92a72e7";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ssm-incidents-2.1-r0-50c38986c8ac763adaeff89603b8f0724134c3ed6c4fe9fffa2b81df3b5dd50f.nix;
        revNum = 0;
        sha256 = "50c38986c8ac763adaeff89603b8f0724134c3ed6c4fe9fffa2b81df3b5dd50f";
      };
      default = "r0";
    };
  };
}