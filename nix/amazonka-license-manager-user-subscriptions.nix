{
  "2.0" = {
    sha256 = "9658e8b9793e2f4c7f32da7d45e415560d9e5d575604fe5fe62b598dd1b08b2a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-license-manager-user-subscriptions-2.0-r0-9432f507e2827576ac5abfa33fe127431fec2dfcb772760225c7b03341a5e1f0.nix;
        revNum = 0;
        sha256 = "9432f507e2827576ac5abfa33fe127431fec2dfcb772760225c7b03341a5e1f0";
      };
      r1 = {
        nix = import ../hackage/amazonka-license-manager-user-subscriptions-2.0-r1-59b8af043602230e1a8221a8a06eda7f648778328d207a8ecdf7566879abdf35.nix;
        revNum = 1;
        sha256 = "59b8af043602230e1a8221a8a06eda7f648778328d207a8ecdf7566879abdf35";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "cbacb0d33e1dc6818d190e0b9ea5879591c1bbae0b04f97a65e39b97a93fda3d";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-license-manager-user-subscriptions-2.1-r0-2ff0ef535c44909bfad49e85a8302e59d1a53d9dad0e67360bb8ab455f7d7eb5.nix;
        revNum = 0;
        sha256 = "2ff0ef535c44909bfad49e85a8302e59d1a53d9dad0e67360bb8ab455f7d7eb5";
      };
      default = "r0";
    };
  };
}