{ pkgs, ... }: {
  # KVM / QEMU / libvirt
  virtualisation.libvirtd = {
    enable = true;

    qemu = {
      package = pkgs.qemu_kvm;
      swtpm.enable = true;
    };
  };

  # GNOME Boxes
  environment.systemPackages = with pkgs; [
    gnome-boxes
  ];

  # USB passthrough
  virtualisation.spiceUSBRedirection.enable = true;

  # User permissions
  users.users.YOUR_USERNAME.extraGroups = [
    "libvirtd"
  ];
}
