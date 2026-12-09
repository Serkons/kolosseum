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
  if (%first.run == false) {
    echo -a $readini(translation.dat, startup, WelcomeMessage)
    set %bot.admin $readini(system.dat, system, BotAdmin)
    if (%bot.admin == $null) { echo -a $readini(translation.dat, errors, BotAdminIsMissing)
      set %bot.admin $input($readini(translation.dat, startup, BotAdminInput), e, $readini(translation.dat, startup, BotAdminInputTitle))
      if (%bot.admin == $null) { echo -a $readini(translation.dat, errors, BotAdminInputEmpty) | halt }
      writeini system.dat system BotAdmin %bot.admin
      .auser 50 %bot.admin 
      echo -a $readini(translation.dat, StartUp, SysdatAdmins)
    }
    else { echo -a $readini(translation.dat, StartUp, SysdatAdmins) }

    set %bot.name $readini(system.dat, system, BotName)
    if (%bot.name == $null) {
      echo -a $readini(translation.dat, errors, BotNameIsMissing)
      set %bot.name $input($readini(translation.dat, startup, BotNameInput), e, $readini(translation.dat, startup, BotNameInputTitle))
      if (%bot.name == $null) { echo -a $readini(translation.dat, errors, BotNameInputEmpty) | halt }
      writeini system.dat system BotName %bot.name
      echo -a $readini(translation.dat, StartUp, SysdatBotName)
    }
    else { echo -a $readini(translation.dat, StartUp, SysdatBotName) | /mnick %bot.name }

    set %battlechan $readini(system.dat, system, BattleChan)
    if (%battlechan == $null) {
      echo -a $readini(translation.dat, errors, BattleChanIsMissing)
      set %battlechan $input($readini(translation.dat, startup, BattleChanInput), e, $readini(translation.dat, startup, BattleChanInputTitle))
      if (%battlechan == $null) { echo -a $readini(translation.dat, errors, BattleChanInputEmpty) | halt }
      writeini system.dat system BattleChan %battlechan
      echo -a $readini(translation.dat, startup, SysdatBattleChan)
    }
    else { echo -a $readini(translation.dat, startup, SysdatBattleChan) }

    set %botpass $readini(system.dat, system, botpass)
    if (%botpass == $null) {
      echo -a $readini(translation.dat, startup, BotPassIsMissing)
      set %botpass $input($readini(translation.dat, startup, BotPassInput), p, $readini(translation.dat, startup, BotPassInputTitle))
      if (%botpass == $null) { set %botpass none }
      writeini system.dat system BotPass %botpass

    }
    echo -a $readini(translation.dat, startup, SysdatBotPass)

    $system_defaults_check

  }
  if (%first.run == true) || (%first.run == $null) {


    ; Begrüßung zur Ersteinrichtung
    echo -a $readini(translation.dat, startup, FirstRunWelcome1)
    echo -a $readini(translation.dat, startup, FirstRunWelcome2)
    echo -a $readini(translation.dat, startup, FirstRunWelcome3)

    ; Bot-Namen festlegen

    set %bot.name $input($readini(translation.dat, startup, BotNameInput), e, $readini(translation.dat, startup, BotNameInputTitle))

    if (%bot.name != $null) {
      writeini system.dat system BotName %bot.name
      nick %bot.name
    echo -a $readini(translation.dat, startup, SysdatBotName)  }

    ; Bot-Owner festlegen

    set %bot.admin $input($readini(translation.dat, startup, BotAdminInput), e, $readini(translation.dat, startup, BotAdminInputTitle))

    if (%bot.admin != $null) {
      writeini system.dat system BotAdmin %bot.admin
      echo -a $readini(translation.dat, startup, SysdatAdmins)
    }

    ; Einrichten des Kampfkanals.

    set %battlechan $input($readini(translation.dat, startup, BattleChanInput), e, $readini(translation.dat, startup, BattleChanInputTitle))

    if (%battlechan != $null) {

      ; Prüfen, ob die Raute am Anfang steht.

      var %channellength $len(%battlechan)

      if (%channellength > 1) && ($left(%battlechan,1) == $chr(35)) {
        writeini system.dat system BattleChan %battlechan
        echo -a $readini(translation.dat, startup, SysdatBattleChan)
      }
      else {
        set %battlechan $null
        echo -a $readini(translation.dat, Warnings, ChannelCharIsInName)
      }
    }

    ; Einrichten des Botkennwortes

    set %botpass $input($readini(translation.dat, startup, BotPassInput), p, $readini(translation.dat, startup, BotPassInputTitle))

    if (%botpass == $null) { set %botpass none }
    writeini system.dat system BotPass %botpass
    echo -a $readini(translation.dat, startup, SysdatBotPass)

    ;; Prüfen auf systemrelevante Daten:
    if (%battlechan == $null) { echo -a $readini(translation.dat, Warnings, MissingBattleChan) }
    if (%bot.name == $null) { echo -a $readini(translation.dat, Warnings, MissingBotName) }
    if (%bot.admin == $null) { echo -a $readini(translation.dat, Warnings, MissingBotAdmin) }

    if (%bot.admin != $null) && (%bot.name != $null) && (%battlechan != $null) {

      set %first.run false
      .auser 100 %bot.admin

      $system_defaults_check

    }

  }
  ; Versionsprüfung

  echo -a ***** Der Bot läuft stabil unter Mirc in der version 7.41 *****
  echo -a Deine Aktuelle Version ist: $version

  if ($version = 6.3) { echo -a $readini(translation.dat, warnings, UnstableVersion) }
  if ($version > 6.3) && ($version < 7.41) { echo -a $readini(translation.dat, warnings, NotRecommendVersion) }
  if ($version > 7.41) { echo -a $readini(translation.dat, warnings, NewVersionAsRecommend) }

  $license_check

}

on *:CONNECT: {
  if ($me == %bot.name) {
    $identifytonickserv
    .timerJoin 1 2 join %battlechan
  }
  else {
    set %bot.connectnick $me
    var %bot.pass $readini(system.dat, system, botpass)

    if (%bot.pass != $null) && (%bot.pass != none) {
      .msg NickServ GHOST %bot.name %bot.pass
      .timerNick 1 3 nick %bot.name
    }
    else {
      nick %bot.name
    }
  }
}

on *:DISCONNECT: {
  .timerJoin off
  .timerNick off
  unset %bot.connectnick
}

on 3:NICK: {
  .auser 1 $nick
  mode %battlechan -v $newnick
  .flush 1
}
