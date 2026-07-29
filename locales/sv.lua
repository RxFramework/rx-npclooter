local Translations = {
    error = {
        cooldown = 'Vänta %{value}s innan du plundrar denna NPC igen',
        too_far = 'Du är för långt borta för att plundra denna NPC!',
        nothing = 'Du hittade inget värdefullt...',
    },
    success = {
        received = 'Du fick %{amount}x %{item}',
    },
    progress = {
        searching = 'Söker igenom kropp...',
    },
    target = {
        loot_npc = 'Plundra NPC',
    },
    drawtext = {
        loot_npc = '[E] Plundra NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'sv' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
