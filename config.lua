Config = {}

-- Locale settings
Config.Locale = 'en' -- Available: 'en', 'fr', 'es', 'de'

-- Animation settings
Config.DefaultRadius = 5 -- Default radius for group animations
Config.MinRadius = 1 -- Minimum radius allowed
Config.MaxRadius = 25 -- Maximum radius allowed

-- Target settings
Config.UseOxTarget = true -- Enable ox_target integration
Config.TargetIcon = 'fas fa-users' -- Icon for the target option

-- Notification settings
Config.NotificationStyle = {
    backgroundColor = '#141517',
    color = '#d6d6d6'
}

-- Popular emotes (these will show in the select menu)
Config.PopularEmotes = {
    {value = 'dance', label = 'Dance'},
    {value = 'twerk', label = 'Twerk'},
    {value = 'sitchair', label = 'Sit on chair'},
    {value = 'wave', label = 'Wave'},
    {value = 'clap', label = 'Clap'}
}

-- Integration settings
Config.CheckDeathStatus = true -- Check if player is dead before showing animation option
Config.DeathResource = 'wasabi_ambulance' -- Resource name for death check
