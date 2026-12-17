{
  services.udev.extraRules = ''
    ACTION=="bind", SUBSYSTEM=="usb", ATTR{idVendor}=="258a", ATTR{idProduct}=="000c", TEST=="power/control", ATTR{power/control}="on", ATTR{power/wakeup}="disabled"

    # Disable runtime USB autosuspend for the Quectel EG25-GC.
    ACTION=="add|bind", SUBSYSTEM=="usb", ATTR{idVendor}=="2c7c", ATTR{idProduct}=="0125", ATTR{product}=="EG25-GC", TEST=="power/control", ATTR{power/control}="on"
  '';
}
