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

  if (%player_folder == $null) { set %player_folder $readini(system.dat, system, CharacterFolder) $+ \ }
  if (%boss_folder == $null) { set %boss_folder $readini(system.dat, system, BossFolder) $+ \ }
  if (%monster_folder == $null) { set %monster_folder $readini(system.dat, system, MonsterFolder) $+ \ }
  if (%npc_folder == $null) { set %npc_folder $readini(system.dat, system, NPCFolder) $+ \ }
  if (%summon_folder == $null) { set %summon_folder $readini(system.dat, system, SummonsFolder) $+ \ }
  if (%dungeon_folder == $null) { set %dungeon_folder $readini(system.dat, system, DungeonFolder) $+ \ }
  if (%db_folder == $null) { set %db_folder $readini(system.dat, system, DBFolder) $+ \ }
  if (%list_folder == $null) { set %list_folder $readini(system.dat, system, listFolder) $+ \ }
  if (%text_folder == $null) { set %text_folder $readini(system.dat, system, TextFolder) $+ \ }
  if (%help_folder == $null) { set %help_folder $readini(system.dat, system, HelpFolder) $+ \ }
  if (%documentation_folder == $null) { set %documentation_folder $readini(system.dat, system, DocumentationsFolder) $+ \ }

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
      echo -a $readini(translation.dat, errors, ModuleMissin)
    }
    inc %i
  }

  echo -ag $readini(translation.dat, SystemCheck, CurrentAliasesLoaded)

  ;;; Version der Systemkonfiguration Prüfen und bei Abgleich Migration Durchführen.
  var %last.systemdat.version $readini(system.dat, version, SystemDatVersion)

  if ($system.dat.version == 0) { return }

  if (%last.systemdat.version != $system.dat.version) {
    ;;;; Migration Starten:
    echo -ag $readini(translation.dat, SystemCheck, SystemVersionMismatch)
  }
  else {
    echo -ag $readini(translation.dat, SystemCheck, SystemVersionCurrent)
  }
}
