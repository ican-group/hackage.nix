{
  "0.0" = {
    sha256 = "ef35398f59063fae425a129fa58979aab233eef439f24441a0566aedcbf9e371";
    revisions = {
      r0 = {
        nix = import ../hackage/zip2tar-0.0-r0-a548893bb162987b74e73eca9ad00855b800bde1b72a458742b490f380676b95.nix;
        revNum = 0;
        sha256 = "a548893bb162987b74e73eca9ad00855b800bde1b72a458742b490f380676b95";
      };
      default = "r0";
    };
  };
  "0.0.0.1" = {
    sha256 = "09ea2f619e92209276f917024ed38b063fcf60386166ed13e2a07c3e5f2cf828";
    revisions = {
      r0 = {
        nix = import ../hackage/zip2tar-0.0.0.1-r0-0080301fcdfa72433bb3e237eefa65ed8eeabad1a0fa1e6c2baf124ca884bdfe.nix;
        revNum = 0;
        sha256 = "0080301fcdfa72433bb3e237eefa65ed8eeabad1a0fa1e6c2baf124ca884bdfe";
      };
      r1 = {
        nix = import ../hackage/zip2tar-0.0.0.1-r1-c06961e18347a0b65249af2f14f6501f7ca1f7b8f87ec0cf95df52dd64109143.nix;
        revNum = 1;
        sha256 = "c06961e18347a0b65249af2f14f6501f7ca1f7b8f87ec0cf95df52dd64109143";
      };
      default = "r1";
    };
  };
}