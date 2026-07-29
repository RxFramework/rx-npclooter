local Translations = {
    error = {
        cooldown = 'Wacht %{value}s voordat je deze NPC opnieuw plundert',
        too_far = 'Je bent te ver weg om deze NPC te plunderen!',
        nothing = 'Je hebt niets waardevols gevonden...',
    },
    success = {
        received = 'Je hebt %{amount}x %{item} ontvangen',
    },
    progress = {
        searching = 'Lichaam doorzoeken...',
    },
    target = {
        loot_npc = 'NPC plunderen',
    },
    drawtext = {
        loot_npc = '[E] NPC plunderen',
    },
}

if GetConvar('rx_locale', 'en') == 'nl' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
