{
  "0.1.0.0" = {
    sha256 = "b84d8788b94f8a82323efcd3bf67eb91c74444cadcbf1c27e08e2085a442ef05";
    revisions = {
      r0 = {
        nix = import ../hackage/cronic-0.1.0.0-r0-52d968bd10012f270a939247d59c807c473d6ee59af0deaf0ac33916b15e1905.nix;
        revNum = 0;
        sha256 = "52d968bd10012f270a939247d59c807c473d6ee59af0deaf0ac33916b15e1905";
      };
      default = "r0";
    };
  };
  "0.1.1.0" = {
    sha256 = "d58f4846ee33561fe56d43042feeb4890a3159d98ce5b82a599b358507cee830";
    revisions = {
      r0 = {
        nix = import ../hackage/cronic-0.1.1.0-r0-909388d674e047bd8dc65a01872c028e7060b48eda2ac77d130b8940633ca5b7.nix;
        revNum = 0;
        sha256 = "909388d674e047bd8dc65a01872c028e7060b48eda2ac77d130b8940633ca5b7";
      };
      default = "r0";
    };
  };
}