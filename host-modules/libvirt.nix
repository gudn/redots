{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    redots.libvirt.enable = lib.mkEnableOption "libvirt and virtuatlization";
  };

  config = lib.mkIf config.redots.libvirt.enable {
    virtualisation = {
      libvirtd = {
        enable = true;
        qemu = {
          runAsRoot = false;
          swtpm.enable = true;
        };
      };
    };

    environment.systemPackages = [ pkgs.passt ];
  };
}
