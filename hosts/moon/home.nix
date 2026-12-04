{ lib, ... }: {
  # BetterDisplay settings for M3 16" + external monitor
  home.activation.importBetterDisplaySettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run /usr/bin/defaults import pro.betterdisplay.BetterDisplay "${../../files/betterdisplay/moon.plist}"
  '';
}
