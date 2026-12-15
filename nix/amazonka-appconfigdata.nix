{
  "2.0" = {
    sha256 = "275cadbcbce13f81198194d918100d9f3d8738e071a76fdf808fc51e9381d98b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appconfigdata-2.0-r0-a3aec28df1bd727581c33a23435c53e41d77312e05a36a66778e1a3048be4c6c.nix;
        revNum = 0;
        sha256 = "a3aec28df1bd727581c33a23435c53e41d77312e05a36a66778e1a3048be4c6c";
      };
      r1 = {
        nix = import ../hackage/amazonka-appconfigdata-2.0-r1-4fec680ca75197a818543e0c1353dfd8d5b8c89989b6343971249223707e56dc.nix;
        revNum = 1;
        sha256 = "4fec680ca75197a818543e0c1353dfd8d5b8c89989b6343971249223707e56dc";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "f72eb6a3e751f66025e9f6db771839da40d01086db69e5f658ae895fd8743190";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appconfigdata-2.1-r0-b0fd15f3fa51427e17b0ac5da6277a481f9d96c3e03e4e8b24432f700909bcce.nix;
        revNum = 0;
        sha256 = "b0fd15f3fa51427e17b0ac5da6277a481f9d96c3e03e4e8b24432f700909bcce";
      };
      default = "r0";
    };
  };
}