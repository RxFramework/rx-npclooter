local Translations = {
    error = {
        cooldown = 'Aspetta %{value}s prima di saccheggiare di nuovo questo NPC',
        too_far = 'Sei troppo lontano per saccheggiare questo NPC!',
        nothing = 'Non hai trovato nulla di valore...',
    },
    success = {
        received = 'Hai ricevuto %{amount}x %{item}',
    },
    progress = {
        searching = 'Perquisendo il corpo...',
    },
    target = {
        loot_npc = 'Saccheggia NPC',
    },
    drawtext = {
        loot_npc = '[E] Saccheggia NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'it' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
