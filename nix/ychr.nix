{
  "0.1.0.0" = {
    sha256 = "3a52c99330dd39de861fea7c678d05d8f17f3f8da895205352bc8e404cc1eafe";
    revisions = {
      r0 = {
        nix = import ../hackage/ychr-0.1.0.0-r0-5715accd0cdf7c6cf77124df070064df77c9c1790918fb5217edb2788de647da.nix;
        revNum = 0;
        sha256 = "5715accd0cdf7c6cf77124df070064df77c9c1790918fb5217edb2788de647da";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "dcc3dadd94a861a63fb99abbd0b0f944c03c231a88ddbc8fbfe8d5d1399d5bf3";
    revisions = {
      r0 = {
        nix = import ../hackage/ychr-0.2.0.0-r0-56a2bc4c72b70a408d6cb475470779b1547db5bc2c5553018c1a31f098826de2.nix;
        revNum = 0;
        sha256 = "56a2bc4c72b70a408d6cb475470779b1547db5bc2c5553018c1a31f098826de2";
      };
      default = "r0";
    };
  };
}