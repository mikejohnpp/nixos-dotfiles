{
  lib,
  config,
  inputs,
  ...
}:

with lib;

let
  cfg = config.within.umbriel;
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  options.within.umbriel.enable = mkEnableOption "Enables Within's Umbriel config";

  config = mkIf cfg.enable {
    programs.umbriel = {
      enable = true;
      settings = ../../config/umbriel/config.toml;
    };
  };
}
