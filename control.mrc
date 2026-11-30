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

  ; Systemkonfiguration prüfen und gegebenfalls erstellen
  if (!$exists(system.dat)) {
    if (!$exists(system.dat.default)) {
      echo -a $readini(translation.dat, errors, SystemDefaultMissing)
      halt
    }

    copy system.dat.default system.dat

    if (!$exists(system.dat)) {
      echo -a $readini(translation.dat, errors, SystemFileCreationFailed)
      halt
    }

    echo -a $readini(translation.dat, startup, SystemFileCreated)

  }
}
