{
  "2.0" = {
    sha256 = "81262e5af496c646b7e3908531c9bbd8592ed9feb04152d02926618d576fda2f";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-2.0-r0-9db0a5fb35ca85b9e9d49f3c82604f57e4f8eedb428c5f2e5c12b7f31f798cec.nix;
        revNum = 0;
        sha256 = "9db0a5fb35ca85b9e9d49f3c82604f57e4f8eedb428c5f2e5c12b7f31f798cec";
      };
      r1 = {
        nix = import ../hackage/amazonka-chime-2.0-r1-e6956a5b35e7e5d85681aa8c94eb4a1854f926f4a9f2fe28614cdb9ead162d79.nix;
        revNum = 1;
        sha256 = "e6956a5b35e7e5d85681aa8c94eb4a1854f926f4a9f2fe28614cdb9ead162d79";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "463f36743dbb55e5980ce5bad6448aac36ece92c2606e0e550a68842fbfc942a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-2.1-r0-3988da9ec4093024dcf7728a927dda182c74754e4bb656b7dd5c141ae377e868.nix;
        revNum = 0;
        sha256 = "3988da9ec4093024dcf7728a927dda182c74754e4bb656b7dd5c141ae377e868";
      };
      default = "r0";
    };
  };
}