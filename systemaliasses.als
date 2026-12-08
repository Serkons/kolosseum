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

system_defaults_check {

  ; Verzeichnisvariablen initialisieren

  if (%player_folder == $null) { set %player_folder Characters\ }
  if (%boss_folder == $null) { set %boss_folder Bosses\ }
  if (%monster_folder == $null) { set %monster_folder monsters\ }
  if (%npc_folder == $null) { set %npc_folder npcs\ }
  if (%summon_folder == $null) { set %summon_folder summons\ }
  if (%dungeon_folder == $null) { set %dungeon_folder Dungeons\ }
  if (%db_folder == $null) { set %db_folder dbs\ }
  if (%list_folder == $null) { set %list_folder lst\ }
  if (%text_folder == $null) { set %text_folder txts\ }
  if (%help_folder == $null) { set %help_folder help-files\ }
  if (%documentation_folder == $null) { set %documentation_folder documentation\ }

  ; Unterverzeichnisse

  if (%zapped_folder == $null) { set %zapped_folder Zapped\ }
  if (%template_folder == $null) { set %template_folder to_make\ }

  ; Kampfvariablen initialisieren

  if (%battleis == $null) { set %battleis off }
  if (%battleisopen == $null) { set %battleisopen off }

  ; Remote-Scripte prüfen und laden

  var %mrc.files attacks.mrc achievements.mrc ai.mrc auctionshouse.mrc battlecontrol.mrc character.mrc help.mrc items.mrc mechs.mrc shop.mrc shopnpcs.mrc skills.mrc style.mrc techs.mrc todo.mrc
  var %i = 1

  while (%i <= $numtok(%mrc.files,32)) {

    var %module $gettok(%mrc.files,%i,32)

    if ($exists(%module)) {
      /.load -rs %module
    }
    else {
      echo -a $readini(translation.dat, errors, ModuleMissing)
    }

    inc %i
  }

  echo -ag $readini(translation.dat, SystemCheck, CurrentScriptFilesLoaded)

  ; Aliasdateien prüfen und laden
  var %als.files battlealiases.als battleformulas.als bossaliases.als character.als dungeon.als errorcheck.als scoreboard.als
  var %i 1

  while (%i <= $numtok(%als.files, 32)) {
    var %module $gettok(%als.files,%i,32)

    if ($exists(%module)) {
      /.load -a %module

    } 
    else {
      echo -a $readini(translation.dat, errors, ModuleMissing)
    }
    inc %i
  }

  echo -ag $readini(translation.dat, SystemCheck, CurrentAliasesLoaded)

  ;;; Version der Systemkonfiguration Prüfen und bei Abgleich Migration Durchführen.
  var %last.systemdat.version $readini(system.dat, version, SystemDatVersion)

  if ($system.dat.version == 0) { return }

  if (%last.systemdat.version != $system.dat.version) {

    ; Migration starten

    echo -ag $readini(translation.dat, SystemCheck, SystemVersionMismatch)

    ; Allgemeine Systemeinstellungen

    if ($readini(system.dat, system, AutomatedBattleSystem) = $null) { writeini system.dat system AutomatedBattleSystem on }
    if ($readini(system.dat, system, TimeBetweenBattles) = $null) { writeini system.dat system TimeBetweenBattles 120 }
    if ($readini(system.dat, system, TimeToEnter) = $null) { writeini system.dat system TimeToEnter 120 }
    if ($readini(system.dat, system, EnableDNSCheck) = $null) { writeini system.dat system EnableDNSCheck true }
    if ($readini(system.dat, system, MaxCharacters) = $null) { writeini system.dat system MaxCharacters 2 }
    if ($readini(system.dat, system, EnableAutoZap) = $null) { writeini system.dat system EnableAutoZap true }
    if ($readini(system.dat, system, AutoZapDays) = $null) { writeini system.dat system AutoZapDays 180 }

    ; Sicherheitseinstellungen

    if ($readini(system.dat, security, MaxLoginAttempts) = $null) { writeini system.dat security MaxLoginAttempts 5 }
    if ($readini(system.dat, security, LoginPenaltyStage1) = $null) { writeini system.dat security LoginPenaltyStage1 300 }
    if ($readini(system.dat, security, LoginPenaltyStage2) = $null) { writeini system.dat security LoginPenaltyStage2 14400 }

    ; Systemkonfigurationsversion aktualisieren

    writeini system.dat version SystemDatVersion $system.dat.version
  }
  else {
    echo -ag $readini(translation.dat, SystemCheck, SystemVersionCurrent)
  }
}
