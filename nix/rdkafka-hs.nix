{
  "1.1.0.0" = {
    sha256 = "4afcb8fa14a2597c8cf2378a9711e07bf05694fc1ddb475d2a35fe81fa8afb55";
    revisions = {
      r0 = {
        nix = import ../hackage/rdkafka-hs-1.1.0.0-r0-5ae6c3a04fa92fca20fd78fce9dc40a2fbcee4e39b89c94f638b102c8b291ed0.nix;
        revNum = 0;
        sha256 = "5ae6c3a04fa92fca20fd78fce9dc40a2fbcee4e39b89c94f638b102c8b291ed0";
      };
      default = "r0";
    };
  };
  "1.1.0.1" = {
    sha256 = "61ae0a4145e49ff5551258c0c71271c0694514061537352b35bb42411bf487a4";
    revisions = {
      r0 = {
        nix = import ../hackage/rdkafka-hs-1.1.0.1-r0-dbf528dd0930e860048796b2fb961b8da0220c0bfd52ce10929bc21d5d20694c.nix;
        revNum = 0;
        sha256 = "dbf528dd0930e860048796b2fb961b8da0220c0bfd52ce10929bc21d5d20694c";
      };
      default = "r0";
    };
  };
}