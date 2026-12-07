{
  "0.1.0.0" = {
    sha256 = "bb1ecd18f52b45bcaf4e945dae34165de46d45f919868d926e3798c9154cfacd";
    revisions = {
      r0 = {
        nix = import ../hackage/prodapi-web-0.1.0.0-r0-48c9b13f7136794b38030912b506444c6b349c5e8e1a5b3ec00c958d676066b4.nix;
        revNum = 0;
        sha256 = "48c9b13f7136794b38030912b506444c6b349c5e8e1a5b3ec00c958d676066b4";
      };
      r1 = {
        nix = import ../hackage/prodapi-web-0.1.0.0-r1-ccd789cced5c188fe10be6d6fd2029b747be735c2d9f5b2ac98dac860586b0e2.nix;
        revNum = 1;
        sha256 = "ccd789cced5c188fe10be6d6fd2029b747be735c2d9f5b2ac98dac860586b0e2";
      };
      default = "r1";
    };
  };
}