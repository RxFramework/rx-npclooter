local Translations = {
    error = {
        cooldown = 'Aguarde %{value}s antes de saquear este NPC novamente',
        too_far = 'Você está longe demais para saquear este NPC!',
        nothing = 'Você não encontrou nada valioso...',
    },
    success = {
        received = 'Você recebeu %{amount}x %{item}',
    },
    progress = {
        searching = 'Revistando corpo...',
    },
    target = {
        loot_npc = 'Saquear NPC',
    },
    drawtext = {
        loot_npc = '[E] Saquear NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'pt-br' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
