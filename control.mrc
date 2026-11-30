;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Zentraler Systemhelper
;;;;;;;;;;;;;;;;;;;;;;;;;;;;

alias systemhelper { return systemaliasses.als }

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Initzialisierung des Bots
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

on *:START: {
  if (!$exists($systemhelper)) {
    echo -a 4ERROR: $systemhelper fehlt!
    halt
  }
  else {
    /load -a $systemhelper
  }
}
