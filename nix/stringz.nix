{
  "0.0.1" = {
    sha256 = "2e3579f6d227a412c322db0e45d0278bdd158e323021201e8790c03f5b10c793";
    revisions = {
      r0 = {
        nix = import ../hackage/stringz-0.0.1-r0-fbe026596829ca4f972941069d21da5df9b623ff9302c07a093b7ad2d8cc89f9.nix;
        revNum = 0;
        sha256 = "fbe026596829ca4f972941069d21da5df9b623ff9302c07a093b7ad2d8cc89f9";
      };
      default = "r0";
    };
  };
  "0.1.0.0" = {
    sha256 = "dc9c2b7b8e72ae736d39b466bf0a27754873a444a5f9c30227c5adeec7b9c292";
    revisions = {
      r0 = {
        nix = import ../hackage/stringz-0.1.0.0-r0-32b1eda54a57d66334bcaea3a1125372c3fe9fb541702c1db8ba6967d37806b0.nix;
        revNum = 0;
        sha256 = "32b1eda54a57d66334bcaea3a1125372c3fe9fb541702c1db8ba6967d37806b0";
      };
      default = "r0";
    };
  };
}