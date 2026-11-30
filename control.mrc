;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Zentraler Systemhelper
;;;;;;;;;;;;;;;;;;;;;;;;;;;;

alias systemhelper { return systemaliasses.als }

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Initzialisierung des Bots
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

on *:START: {
  if (!$exists($systemhelper)) {
    echo -a $readini(translation.dat, errors, SystemHelperMissing)
    halt
  }
  else {
    /load -a $systemhelper
  }

  echo -a $readini(translation.dat, startup, WelcomeMessage)
  titlebar $readini(translation.dat, startup, TitleBar)

}
