{
  dotnix.zoom = {
    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        zoom-us
      ];
    };
  };
}
