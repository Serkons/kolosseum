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
