local Translations = {
    error = {
        cooldown = 'Warte %{value}s, bevor du diesen NPC erneut plünderst',
        too_far = 'Du bist zu weit entfernt, um diesen NPC zu plündern!',
        nothing = 'Du hast nichts Wertvolles gefunden...',
    },
    success = {
        received = 'Du hast %{amount}x %{item} erhalten',
    },
    progress = {
        searching = 'Leiche durchsuchen...',
    },
    target = {
        loot_npc = 'NPC plündern',
    },
    drawtext = {
        loot_npc = '[E] NPC plündern',
    },
}

if GetConvar('rx_locale', 'en') == 'de' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
