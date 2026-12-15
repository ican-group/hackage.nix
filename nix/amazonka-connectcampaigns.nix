{
  "2.0" = {
    sha256 = "1a6119babce4647dea479773bcd81227369008629c49e822286b9afe5b1aa503";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connectcampaigns-2.0-r0-0c09ce03613549e2b720fc871d25b4e000e5744fc5434d5f71b0fbb60d721546.nix;
        revNum = 0;
        sha256 = "0c09ce03613549e2b720fc871d25b4e000e5744fc5434d5f71b0fbb60d721546";
      };
      r1 = {
        nix = import ../hackage/amazonka-connectcampaigns-2.0-r1-c31cc767a3af62623b77cfe6133b2ff4b730f986da5274a1d2dd03af59242c10.nix;
        revNum = 1;
        sha256 = "c31cc767a3af62623b77cfe6133b2ff4b730f986da5274a1d2dd03af59242c10";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "5f9dc1942dab7170165e2f60d352b985a536dc82e54619310319ec9a33a1b332";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connectcampaigns-2.1-r0-f3431f0d08721a31d00788151daa84a8693dbd6a31bf90b38c01baca430ae4c8.nix;
        revNum = 0;
        sha256 = "f3431f0d08721a31d00788151daa84a8693dbd6a31bf90b38c01baca430ae4c8";
      };
      default = "r0";
    };
  };
}