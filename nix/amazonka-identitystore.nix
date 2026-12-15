{
  "2.0" = {
    sha256 = "51863614f85db4feea00c021e8f8c172d0af87d3cccf841b57318ddfcfb4830a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-identitystore-2.0-r0-659001cb7acfd41307916dbb29f44c9b7703ba82ce020a6a2be5cc06e9bba03b.nix;
        revNum = 0;
        sha256 = "659001cb7acfd41307916dbb29f44c9b7703ba82ce020a6a2be5cc06e9bba03b";
      };
      r1 = {
        nix = import ../hackage/amazonka-identitystore-2.0-r1-c7e7b1759cd03859676de33401a5f00237f83940f84e7e76f0d35ee7bf9181d7.nix;
        revNum = 1;
        sha256 = "c7e7b1759cd03859676de33401a5f00237f83940f84e7e76f0d35ee7bf9181d7";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "9291a1287dcde8eeb70bdf5bb069e4a85a15ad6e382bdd2a744f00b8451e6bc4";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-identitystore-2.1-r0-4ffc7bf1ebe0333044c097a733867f3953b0377dfd3bd10b2767a33feb10fd4f.nix;
        revNum = 0;
        sha256 = "4ffc7bf1ebe0333044c097a733867f3953b0377dfd3bd10b2767a33feb10fd4f";
      };
      default = "r0";
    };
  };
}