# OX Group Animations

A FiveM script that allows players to synchronize and perform group animations together using ox_lib and ox_target.

## Features

- 🎭 Group animation system with customizable radius
- 🌍 Multi-language support (EN, FR, ES, DE)
- 🎯 ox_target integration for easy player interaction
- 📝 Configurable settings and popular emotes
- ✅ Player invitation system with accept/decline options
- 🎨 Clean UI with ox_lib dialogs and notifications

## Dependencies

- [ox_lib](https://github.com/overextended/ox_lib) - Required
- [ox_target](https://github.com/overextended/ox_target) - Required
- wasabi_ambulance (Optional) - For death status check

## Installation

1. Download the latest release
2. Extract `ox_group_anims` to your resources folder
3. Add `ensure ox_group_anims` to your server.cfg
4. Configure `config.lua` to your preferences
5. Restart your server

## Configuration

Edit `config.lua` to customize:

```lua
Config.Locale = 'en' -- Change language (en, fr, es, de)
Config.DefaultRadius = 5 -- Default search radius
Config.MinRadius = 1 -- Minimum allowed radius
Config.MaxRadius = 25 -- Maximum allowed radius
```

### Adding Custom Popular Emotes

```lua
Config.PopularEmotes = {
    {value = 'dance', label = 'Dance'},
    {value = 'twerk', label = 'Twerk'},
    -- Add more emotes here
}
```

## Usage

1. Aim at any player and press the interaction key (default: Left Alt)
2. Select "Group Animations" from the menu
3. Set the radius for finding nearby players
4. Choose an animation from popular emotes or enter a custom emote name
5. Nearby players will receive an invitation to participate
6. Players can accept or decline the invitation

## Locale System

The script uses Lua-based locales. To add a new language:

1. Create a new file in `locales/` (e.g., `it.lua`)
2. Copy the structure from `en.lua`
3. Translate all strings
4. Set `Config.Locale` to your new locale code

Example locale structure:
```lua
return {
    target_label = "Group Animations",
    dialog_title = "Group Animation Configuration",
    -- Add more translations...
}
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues, questions, or contributions, please open an issue on GitHub.

## Credits

- Built with [ox_lib](https://github.com/overextended/ox_lib)
- Uses [ox_target](https://github.com/overextended/ox_target)
- Created by Ju
