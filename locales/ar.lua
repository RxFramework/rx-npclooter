local Translations = {
    error = {
        cooldown = 'انتظر %{value} ثانية قبل نهب هذا الـ NPC مرة أخرى',
        too_far = 'أنت بعيد جداً عن نهب هذا الـ NPC!',
        nothing = 'لم تجد شيئاً ذا قيمة...',
    },
    success = {
        received = 'لقد حصلت على %{amount}x %{item}',
    },
    progress = {
        searching = 'جارٍ تفتيش الجثة...',
    },
    target = {
        loot_npc = 'نهب NPC',
    },
    drawtext = {
        loot_npc = '[E] نهب NPC',
    },
}

if GetConvar('rx_locale', 'en') == 'ar' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
