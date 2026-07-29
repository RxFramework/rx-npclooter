local Translations = {
    error = {
        cooldown = 'Bu NPC\'yi tekrar yağmalamadan önce %{value}s bekleyin',
        too_far = 'Bu NPC\'yi yağmalamak için çok uzaktasınız!',
        nothing = 'Değerli bir şey bulamadınız...',
    },
    success = {
        received = '%{amount}x %{item} aldınız',
    },
    progress = {
        searching = 'Ceset aranıyor...',
    },
    target = {
        loot_npc = 'NPC\'yi yağmala',
    },
    drawtext = {
        loot_npc = '[E] NPC\'yi yağmala',
    },
}

if GetConvar('rx_locale', 'en') == 'tr' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
