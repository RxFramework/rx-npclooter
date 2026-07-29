local Translations = {
    error = {
        cooldown = 'Attendez %{value}s avant de piller à nouveau ce PNJ',
        too_far = 'Vous êtes trop loin pour piller ce PNJ !',
        nothing = 'Vous n\'avez rien trouvé de valeur...',
    },
    success = {
        received = 'Vous avez reçu %{amount}x %{item}',
    },
    progress = {
        searching = 'Fouille du corps...',
    },
    target = {
        loot_npc = 'Piller le PNJ',
    },
    drawtext = {
        loot_npc = '[E] Piller le PNJ',
    },
}

if GetConvar('rx_locale', 'en') == 'fr' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
