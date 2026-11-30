;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Version des Bots
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

battle.version {
  if ($readini(version.ver, versions, Bot) == $null) { 
    echo -a $readini(translation.dat, errors, VersionFileError) 
    return 1.0Beta
    } else {
    return $readini(version.ver, versions, Bot)
  }
}

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Version der Systemconfiguration
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

system.dat.version {
  if ($readini(version.ver, versions, systemdat) == $null) {
    echo -a $readini(translation.dat,errors,SystemDatVersionError)
    return 0
    } else {
    return $readini(version.ver, versions, systemdat)
  }
}
