{ config, lib, ... }:
{
  config = lib.mkIf config.programs.less.enable {
    programs.less.options = {
      mouse = true;
    };
  };
}
