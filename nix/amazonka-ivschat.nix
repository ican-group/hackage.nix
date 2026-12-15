{
  "2.0" = {
    sha256 = "f1830ca97d698588cea54aed2038dd565765ef7523465002e761de3064a4b9b0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ivschat-2.0-r0-d68b0684361f0528f0469bdead34c7cde0ef843e440650e187cb9bd09eab897d.nix;
        revNum = 0;
        sha256 = "d68b0684361f0528f0469bdead34c7cde0ef843e440650e187cb9bd09eab897d";
      };
      r1 = {
        nix = import ../hackage/amazonka-ivschat-2.0-r1-d994124cc926fc789472c7de94cf950933b4824f7b68d263c4d96b6a2d5eb378.nix;
        revNum = 1;
        sha256 = "d994124cc926fc789472c7de94cf950933b4824f7b68d263c4d96b6a2d5eb378";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "9568e10cbb102cc85ff0e04639f71b7bd83eb78509bb204040e55943bf7970b1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ivschat-2.1-r0-71ca2128c292bfde30dce2cbe4037d1ba25a6dba5bfcbb549b6c23c79b2a7eea.nix;
        revNum = 0;
        sha256 = "71ca2128c292bfde30dce2cbe4037d1ba25a6dba5bfcbb549b6c23c79b2a7eea";
      };
      default = "r0";
    };
  };
}