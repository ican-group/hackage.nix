{
  "0.3.7" = {
    sha256 = "31e9edf24357beb6fe44755cf8fa9bc1762929fe573c036db59f2940bc58de01";
    revisions = {
      r0 = {
        nix = import ../hackage/aihc-0.3.7-r0-264efad8ecefa926baf8277b9362d6ea3e4a480f12e1bc22828643cd0dacdccd.nix;
        revNum = 0;
        sha256 = "264efad8ecefa926baf8277b9362d6ea3e4a480f12e1bc22828643cd0dacdccd";
      };
      default = "r0";
    };
  };
  "1.0.0" = {
    sha256 = "d5c9903301e875c4719f13fe35737f5613b0673cc63cc3d3faca28050b112afa";
    revisions = {
      r0 = {
        nix = import ../hackage/aihc-1.0.0-r0-b4897fc4af32359c2e9599237712c1cc7fca2ea952f378eb4e5b31ef58645aef.nix;
        revNum = 0;
        sha256 = "b4897fc4af32359c2e9599237712c1cc7fca2ea952f378eb4e5b31ef58645aef";
      };
      default = "r0";
    };
  };
}