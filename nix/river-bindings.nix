{
  "0.1.0.0" = {
    sha256 = "be8f51100ff7552f282661c539c326c35efa1ec0258c7f981596d7dda753f7b4";
    revisions = {
      r0 = {
        nix = import ../hackage/river-bindings-0.1.0.0-r0-8efa78e49a20135ba098e3786b9c99c123d36ebef305a05b70fb47cc137dbc76.nix;
        revNum = 0;
        sha256 = "8efa78e49a20135ba098e3786b9c99c123d36ebef305a05b70fb47cc137dbc76";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "1413ee457fe15fc97996bf7d5e6063f546212b353c7fe266da46b9025fbe34c1";
    revisions = {
      r0 = {
        nix = import ../hackage/river-bindings-0.2.0.0-r0-3a15579dd932367fc3ccf7831e562dc186901ca6b1fb238b17663db5e36e8160.nix;
        revNum = 0;
        sha256 = "3a15579dd932367fc3ccf7831e562dc186901ca6b1fb238b17663db5e36e8160";
      };
      default = "r0";
    };
  };
}