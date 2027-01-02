{
  "0.1.0" = {
    sha256 = "ef6d68b4baac6bd2ce8801b0912ace8d82faf891a289250d951542c1899abf1d";
    revisions = {
      r0 = {
        nix = import ../hackage/warpy-0.1.0-r0-0e234a496e132aa82bda385287ec06a5886a62f238748236fd4f2f84a43830e3.nix;
        revNum = 0;
        sha256 = "0e234a496e132aa82bda385287ec06a5886a62f238748236fd4f2f84a43830e3";
      };
      r1 = {
        nix = import ../hackage/warpy-0.1.0-r1-22747b27be7c0c96b1f634064a57617fb15dace452dda7a6ee8c22d08aa65886.nix;
        revNum = 1;
        sha256 = "22747b27be7c0c96b1f634064a57617fb15dace452dda7a6ee8c22d08aa65886";
      };
      default = "r1";
    };
  };
  "0.2.0" = {
    sha256 = "b386c66c9fdfc50b8afc1cb50a25a3220a00dc9da56b519f7fa6f78259252801";
    revisions = {
      r0 = {
        nix = import ../hackage/warpy-0.2.0-r0-3531cbdac3b0e53ddb90193e6ecc6d71e145113e2adc5a071b5f4c7a7b5bb062.nix;
        revNum = 0;
        sha256 = "3531cbdac3b0e53ddb90193e6ecc6d71e145113e2adc5a071b5f4c7a7b5bb062";
      };
      default = "r0";
    };
  };
}