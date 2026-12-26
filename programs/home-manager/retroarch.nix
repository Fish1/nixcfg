{ ... }: {
  programs.retroarch = {
    enable = true;
    cores = {
      beetle-psx.enable = true;
    };
  };
}
