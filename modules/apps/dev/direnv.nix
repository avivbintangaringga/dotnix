{
  dotnix.direnv = {
    homeManager = {
      programs.direnv = {
        config = {
          global = {
            load_dotenv = true;
          };
        };
        enable = true;
        enableBashIntegration = true;
        enableGitIntegration = true;
        enableZshIntegration = true;
        nix-direnv.enable = true;
        silent = true;
      };
    };
    nixos = {
      programs.direnv.enable = true;
    };
  };
}
