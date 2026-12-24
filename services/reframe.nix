{
  ...
}:

{
  services.reframe = {
    enable = true;
    configs.main = {
      reframe = {
        card = "card1";
        connector = "eDP-1";
        rotation = 0;
        desktop-width = 1920;
        desktop-height = 1080;
        monitor-x = 0;
        monitor-y = 0;
        default-width = 1920;
        default-height = 1080;
        resize = true;
        cursor = true;
        wakeup = true;
        damage = "cpu";
        fps = 30;
      };
      vnc = {
        ip = "0.0.0.0";
        port = 5933;
        password = "tmppassword";
        type = "libvncserver";
      };
    };
  };
}
