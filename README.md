# advanced-ui-tech

TF2's default HUD, with the main menu replaced by examples of VGUI controls. The Custom page adds a checkbox, radio group, dropdown, info popover and confirm dialog built with `#base` and `con_logfile`. It also has native `CExCheckButton`, `ToggleButton` and `RadioButton` controls that show saved settings. All the settings on the page are saved.

## Install

Put this folder in `tf/custom/`, remove any other HUD, and restart the game. The first launch creates `tf/cfg/aut/` for saved settings. It also writes a backup of your config to `tf/cfg/aut_cfg_backup.cfg`, then runs that backup to restore your settings.

If the tabs or Custom page don't respond, another mod's `valve.rc` is probably being used instead. Add `exec aut_setup` to your `autoexec.cfg`.

## Files

| File | Purpose |
| --- | --- |
| `resource/ui/mainmenuoverride.res` | Loads everything when the menu is created. `#base` lines only. |
| `scripts/hudlayout.res` | Loads the saved state and `menu.res` again on every `hud_reloadscheme`. `#base` lines only. |
| `resource/ui/aut/state.res` | Lists the saved state files. |
| `resource/ui/aut/menu.res` | Tabs, Custom page, the saved section on Inputs, popups and footer. |
| `resource/ui/aut/gallery_*.res` | Everything else on the other four pages. Only loaded when the menu is created. |
| `resource/ui/mainmenuoverride_base.res` | Stock backgrounds and tooltip, plus hidden panels the game expects. |
| `scripts/hudlayout_base.res` | Unchanged stock hudlayout. |
| `cfg/aut_setup.cfg` | Aliases that save each setting, plus startup. |

## Add a setting

1. Add its panels to `menu.res`. Give each panel its own `visible`, and set each button's `actionsignallevel` to its exact number of parents up to `MainMenuOverride`. **A value that's too high crashes the game.**
2. In `aut_setup.cfg`, add `_clear` and `_log` aliases, plus one alias per value. The default value's alias should only clear the file. If it's on the Custom page, add the `_clear` alias to `aut_reset`.
3. Add the new state file to `state.res`.

Only `menu.res` and the state files reload with `hud_reloadscheme`. Use **RELOAD HUD** for the gallery pages. It also runs `toggle mat_aaquality`, which recreates the menu and switches that setting between 0 and 1.

## Good to know

- Don't remove `Notifications_ShowButtonPanel`, `MOTD_ShowButtonPanel` or the rank panels' `matchgroup` from `mainmenuoverride_base.res`. The game can crash without them.
- The top bar (play, party, quit) is the stock `matchmakingdashboard.res`.
- The stock in-game vote, mute, report and coach buttons are gone from the pause menu.
- The volume slider and the `cl_showfps` checkbox change your real settings.
- Give every `CExButton` or `CExImageButton` with text an `fgcolor` that matches its `defaultFgColor_override`. Otherwise, `hud_reloadscheme` changes the text color until you hover over the button.
- If a saved file will be run with `exec`, each command must be a single word, such as an alias name. `echo alias; echo name` writes two lines, and each one runs as its own command. Files loaded with `#base` can be split across lines.
- A control can be in the SDK but missing from the game, like `AnalogBar`. Search `tf/bin/x64/client.dll` for its name before using it. Finding the name doesn't prove that a `.res` file can create it.
- There are two collapsible sections. `CMatchHistoryEntryPanel` on Containers is animated, but always starts closed. The `ExpandButton` section on Inputs opens instantly and is saved.
- To reset everything, close the game and delete `tf/cfg/aut/`.
