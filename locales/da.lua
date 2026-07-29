local Translations = {
    error = {
        cooldown = 'Vent %{value}s før du plyndrer denne NPC igen',
        too_far = 'Du er for langt væk til at plyndre denne NPC!',
        nothing = 'Du fandt intet værdifuldt...',
    },
    success = {
        received = 'Du modtog %{amount}x %{item}',
    },
    progress = {
        searching = 'Gennemsøger lig...',
    },
    target = {
        loot_npc = 'Plyndr NPC',
    },
    drawtext = {
        loot_npc = '[E] Plyndr NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'da' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
