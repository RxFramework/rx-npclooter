local Translations = {
    error = {
        cooldown = 'Wait %{value}s before looting this NPC again',
        too_far = 'You are too far away to loot this NPC!',
        nothing = 'You found nothing valuable...',
    },
    success = {
        received = 'You received %{amount}x %{item}',
    },
    progress = {
        searching = 'Searching body...',
    },
    target = {
        loot_npc = 'Loot NPC',
    },
    drawtext = {
        loot_npc = '[E] Loot NPC',
    },
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true,
})
