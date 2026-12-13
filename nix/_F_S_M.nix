{
  "1.0.0" = {
    sha256 = "5ad112e933ead61f931334332e4b006d1d2046794a69d8fac9299157e677593f";
    revisions = {
      r0 = {
        nix = import ../hackage/FSM-1.0.0-r0-792c647cde4996b166a374153a345a0638b705d1872488a236014ae2450461ed.nix;
        revNum = 0;
        sha256 = "792c647cde4996b166a374153a345a0638b705d1872488a236014ae2450461ed";
      };
      default = "r0";
    };
  };
  "1.0.1" = {
    sha256 = "461e9e3868f1fafb9acf07319ae5baf6aed6172bb11b041c961d51d87b98e218";
    revisions = {
      r0 = {
        nix = import ../hackage/FSM-1.0.1-r0-2c4cc28ceb7da1da606f1516a498c43262e1f95b15cdf5392c4bc88290cdfed7.nix;
        revNum = 0;
        sha256 = "2c4cc28ceb7da1da606f1516a498c43262e1f95b15cdf5392c4bc88290cdfed7";
      };
      default = "r0";
    };
  };
}