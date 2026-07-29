local Translations = {
    error = {
        cooldown = 'Espera %{value}s antes de saquear a este NPC de nuevo',
        too_far = '¡Estás demasiado lejos para saquear a este NPC!',
        nothing = 'No encontraste nada valioso...',
    },
    success = {
        received = 'Recibiste %{amount}x %{item}',
    },
    progress = {
        searching = 'Registrando cuerpo...',
    },
    target = {
        loot_npc = 'Saquear NPC',
    },
    drawtext = {
        loot_npc = '[E] Saquear NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'es' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
