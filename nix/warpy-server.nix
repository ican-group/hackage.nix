{
  "0.1.0" = {
    sha256 = "fa1ecd224f4f0fcc6a4debf7b4f97f7704fa70487f92e59d34aed045abbf838a";
    revisions = {
      r0 = {
        nix = import ../hackage/warpy-server-0.1.0-r0-127f70ac11870f25b2db9f9849df6b7063a051482f801506ad51329794d7bb19.nix;
        revNum = 0;
        sha256 = "127f70ac11870f25b2db9f9849df6b7063a051482f801506ad51329794d7bb19";
      };
      default = "r0";
    };
  };
  "0.2.0" = {
    sha256 = "7ba750f00a8cabac866a36bbe76eb795edfc44b3129d13d4285875edc96f6071";
    revisions = {
      r0 = {
        nix = import ../hackage/warpy-server-0.2.0-r0-ba663141b2e630c0b26da863101769bf09c58d865f2e9987e3035f7846d45b91.nix;
        revNum = 0;
        sha256 = "ba663141b2e630c0b26da863101769bf09c58d865f2e9987e3035f7846d45b91";
      };
      default = "r0";
    };
  };
}