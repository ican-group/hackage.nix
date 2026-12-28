{
  "0.1.0.0" = {
    sha256 = "651f715b97e3ea2a6738c93cf1ecf9edabfdbe4240a0ce6bd8492e5acb57df04";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-0.1.0.0-r0-460e33e9fcf0d39fb08e360b733374e26c6b48b1c0b803a196e1db3f23486653.nix;
        revNum = 0;
        sha256 = "460e33e9fcf0d39fb08e360b733374e26c6b48b1c0b803a196e1db3f23486653";
      };
      r1 = {
        nix = import ../hackage/acme-not-a-joke-0.1.0.0-r1-980a82a0ec228969af2f17a0443bdf1861855e94bab76814b18595349dd67ecc.nix;
        revNum = 1;
        sha256 = "980a82a0ec228969af2f17a0443bdf1861855e94bab76814b18595349dd67ecc";
      };
      r2 = {
        nix = import ../hackage/acme-not-a-joke-0.1.0.0-r2-57fbd99c6ed98416d558652cca4d6bec4786f763dc8145b36090376afe4e3fc8.nix;
        revNum = 2;
        sha256 = "57fbd99c6ed98416d558652cca4d6bec4786f763dc8145b36090376afe4e3fc8";
      };
      default = "r2";
    };
  };
  "0.2.0.0" = {
    sha256 = "46656b7bee08b4f455e0b3a20366e39259c434c923dda6f39c1053ac356a9562";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-0.2.0.0-r0-8b65c076fa1b406a255912104f0e20f3c3cfdba9975b20880031d8b67c115eb8.nix;
        revNum = 0;
        sha256 = "8b65c076fa1b406a255912104f0e20f3c3cfdba9975b20880031d8b67c115eb8";
      };
      r1 = {
        nix = import ../hackage/acme-not-a-joke-0.2.0.0-r1-cf2bea4f1ac4a3a220344bfe1daf02bc118de9a9d3cb312c8698cd3fbd2820a9.nix;
        revNum = 1;
        sha256 = "cf2bea4f1ac4a3a220344bfe1daf02bc118de9a9d3cb312c8698cd3fbd2820a9";
      };
      default = "r1";
    };
  };
  "0.3.0.0" = {
    sha256 = "f8563d542ab0044011713e4ebb4fffaeaed3e771c76fa210410945e0bc1bf03b";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-0.3.0.0-r0-b3af4163b455da6042bb120867d2b5253c312989e8b42d6ed45b8490cec97ea0.nix;
        revNum = 0;
        sha256 = "b3af4163b455da6042bb120867d2b5253c312989e8b42d6ed45b8490cec97ea0";
      };
      default = "r0";
    };
  };
  "0.3.0.1" = {
    sha256 = "f537d818a0453e19170f50054f86cadbee6fbbf4f9b21b5042d69041b30c8b5e";
    revisions = {
      r0 = {
        nix = import ../hackage/acme-not-a-joke-0.3.0.1-r0-fa739ff9fdcf43ff75dfde517dbba36d12c13831cdfcaf2603662f86b4631724.nix;
        revNum = 0;
        sha256 = "fa739ff9fdcf43ff75dfde517dbba36d12c13831cdfcaf2603662f86b4631724";
      };
      default = "r0";
    };
  };
}