local Translations = {
    error = {
        cooldown = 'Odota %{value}s ennen kuin ryöstät tämän NPC:n uudelleen',
        too_far = 'Olet liian kaukana ryöstääksesi tämän NPC:n!',
        nothing = 'Et löytänyt mitään arvokasta...',
    },
    success = {
        received = 'Sait %{amount}x %{item}',
    },
    progress = {
        searching = 'Tutkitaan ruumista...',
    },
    target = {
        loot_npc = 'Ryöstä NPC',
    },
    drawtext = {
        loot_npc = '[E] Ryöstä NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'fi' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
