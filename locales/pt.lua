local Translations = {
    error = {
        cooldown = 'Aguarde %{value}s antes de saquear este NPC novamente',
        too_far = 'Está demasiado longe para saquear este NPC!',
        nothing = 'Não encontrou nada valioso...',
    },
    success = {
        received = 'Recebeu %{amount}x %{item}',
    },
    progress = {
        searching = 'A revistar corpo...',
    },
    target = {
        loot_npc = 'Saquear NPC',
    },
    drawtext = {
        loot_npc = '[E] Saquear NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'pt' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
