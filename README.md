# TF2 Hud Element Reference

TF2's default HUD, with the main menu replaced by examples of VGUI controls. The Custom page adds a checkbox, radio group, dropdown, stepped slider, info popover and confirm dialog built with `#base` and `con_logfile`. It also has native `CExCheckButton`, `ToggleButton` and `RadioButton` controls that show saved settings. All the settings on the page are saved.

## Install

Put this folder in `tf/custom/`, remove any other HUD, and restart the game. The first launch creates `tf/cfg/aut/` for saved settings. It also writes a backup of your config to `tf/cfg/aut_cfg_backup.cfg`, then runs that backup to restore your settings.

If the tabs or Custom page don't respond, another mod's `valve.rc` is probably being used instead. Add `exec aut_setup` to your `autoexec.cfg`.

## Screenshots

![alt text](screenshots/text.jpg)

![alt text](screenshots/inputs.jpg)

![alt text](screenshots/graphics.jpg)

![alt text](screenshots/containers.jpg)

![alt text](screenshots/custom.jpg)

![alt text](screenshots/options.jpg)

## Files

| File                                    | Purpose                                                                                     |
| --------------------------------------- | ------------------------------------------------------------------------------------------- |
| `resource/ui/mainmenuoverride.res`      | Loads everything when the menu is created. `#base` lines only.                              |
| `scripts/hudlayout.res`                 | Loads the saved state and `menu.res` again on every `hud_reloadscheme`. `#base` lines only. |
| `resource/ui/aut/state.res`             | Lists the saved state files.                                                                |
| `resource/ui/aut/menu.res`              | Tabs, Custom page, the saved section on Inputs, popups and footer.                          |
| `resource/ui/aut/gallery_*.res`         | Everything else on the other four pages. Only loaded when the menu is created.              |
| `resource/ui/mainmenuoverride_base.res` | Stock backgrounds and tooltip, plus hidden panels the game expects.                         |
| `scripts/hudlayout_base.res`            | Unchanged stock hudlayout.                                                                  |
| `resource/optionssubhaptics.res`        | Loads the extra Options tab's saved file, then its contents. `#base` lines only.            |
| `resource/optionssubhaptics_base.res`   | Extra Options tab: plain vgui controls that don't need C++ code, plus three tests.          |
| `resource/chat_english.txt`             | Renames the extra Options tab. Also keeps the stock chat strings.                           |
| `materials/vgui/aut/aut_fade.vmt`       | Animated VMT for the Options tab. It fades a stock texture with a `Sine` proxy.             |
| `cfg/aut_setup.cfg`                     | Aliases that save each setting, plus startup.                                               |

## Add a setting

1. Add its panels to `menu.res`. Give each panel its own `visible`, and set each button's `actionsignallevel` to its exact number of parents up to `MainMenuOverride`. **A value that's too high crashes the game.**
2. In `aut_setup.cfg`, add `_clear` and `_log` aliases, plus one alias per value. The default value's alias should only clear the file. If it's on the Custom page, add the `_clear` alias to `aut_reset`.
3. Add the new state file to `state.res`.

Only `menu.res` and the state files reload with `hud_reloadscheme`. Use **RELOAD HUD** for the gallery pages. It also runs `toggle mat_aaquality`, which recreates the menu and switches that setting between 0 and 1.

## Extra Options tab

TF2 has an unused Options page for haptic devices, and its tab only appears while `hap_HasDevice` is `1`. The game doesn't save that cvar, so `aut_setup.cfg` sets it at every launch. The tab's title comes from `GameUI_Haptics_TabTitle`, which is "Falcon" in `hl2/resource/gameui_english.txt`. `resource/chat_english.txt` changes it to "Advanced UI". See [Rename game text](#rename-game-text). Your client also sends the cvar's value to servers. In the SDK, gameplay code checks for a real device instead of this cvar.

- **Controls:** every example can be set up in the `.res` file and does its job without extra C++ code. `GameUI.dll` creates this page, so it can't use `CEx` or other TF2 controls. `RichText` and `Divider` are here even though they had problems on the main menu.
- **Checkbox test:** `CvarToggleCheckButton` has `command "ApplyChanges"`. Clicking it sets its cvar right away, without needing the **Apply** button (tested in-game). In the SDK, the page gets the same message, so its stock code may also apply changes. The read-only checkbox below shows the cvar's real value. After turning both on and restarting, only `tf_dingalingaling` (hit sound) stays on. `cl_showfps` turns off again because the game doesn't save it.
- **Checkbox box:** don't use `smallcheckimage` here. It draws the box with the `MarlettSmall` font, which is in `ClientScheme` but not in the `SourceScheme` this page uses, so the box and check mark don't appear. Without it, the box uses `Marlett`, which `SourceScheme` has.
- **Checkbox hover:** the text only changes color on hover while the checkbox is off. In the SDK, `Button` ignores the hover while it's selected.
- **Animated VMT test:** animated VMTs work here. Two stock VMTs play texture frames, and `aut_fade.vmt` uses a `Sine` proxy.
- **`#base` log test:** saved values load here after a restart. This page can't safely run aliases, so a checkbox at the bottom of the main menu's Custom page saves the setting. It writes `aut_opt.txt` for that checkbox and `aut_optpage.txt` for the Options tab.
- **Stock controls:** the game creates 29 of its own controls on this page. They have to stay in the file, hidden off-screen. If you remove one, it can appear on the page.
- **Commands:** don't assume that buttons here can run console commands. The example uses `url https://...`, which the button handles itself.
- **Reloading:** restart the game after editing this page or changing its saved setting. `GameUI.dll` caches `.res` files separately, and `hud_reloadscheme` doesn't clear that cache.

Plain vgui controls that aren't shown:

| Control                                                                                                                                                     | Why                                                                                                                                                                                                                                                                                                                                                                                                                            |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `CBitmapImagePanel`                                                                                                                                         | It works, but `ImagePanel` is usually the better choice. Its one extra feature is `preserveAspectRatio`, which fits an image inside its panel without stretching it, plus `imageAlignment` to align it. With `ImagePanel`, use `scaleImage 1` and match the panel to the image's shape, such as `wide "o1"` for a square image. `ImagePanel` also supports tiling, rotation and a fill color. The `ControlName` needs the `C`. |
| `ListPanel`, `ListViewPanel`, `PanelListPanel`, `SectionedListPanel`, `TreeView`, `CTreeViewListControl`, `GraphPanel`, `MenuBar`, `MenuButton`, `ComboBox` | Need code to add their contents.                                                                                                                                                                                                                                                                                                                                                                                               |
| `AnimatingImagePanel`                                                                                                                                       | Needs code to animate.                                                                                                                                                                                                                                                                                                                                                                                                         |
| `ProgressBar`, `ContinuousProgressBar`, `CircularProgressBar`                                                                                               | A file can only set a fixed `progress` (0 to 1). They need code to move.                                                                                                                                                                                                                                                                                                                                                       |
| `Slider`, `ScrollBar_Horizontal`, `ScrollBar_Vertical`, `TextEntry`                                                                                         | Need code to use their position or text. The main menu's Custom page has a fake stepped slider instead.                                                                                                                                                                                                                                                                                                                        |
| `CheckButton`, `ToggleButton`, `RadioButton`, `ExpandButton`                                                                                                | Need code to use their on/off state. On the main menu, the last three show saved settings, with invisible buttons on top to change them.                                                                                                                                                                                                                                                                                       |
| `MenuItem`                                                                                                                                                  | Treats its parent as a `Menu`, so it can crash the game anywhere else.                                                                                                                                                                                                                                                                                                                                                         |
| `Menu`, `MessageBox`                                                                                                                                        | These are pop-up windows, not controls for a page.                                                                                                                                                                                                                                                                                                                                                                             |
| `CControllerMap`                                                                                                                                            | Maps controller buttons and has nothing to show.                                                                                                                                                                                                                                                                                                                                                                               |
| `AnalogBar`, `ContinuousAnalogBar`, `RotatingProgressBar`                                                                                                   | Not in `GameUI.dll`. `RotatingProgressBar` works on the main menu.                                                                                                                                                                                                                                                                                                                                                             |
| `PropertySheet`, `Frame`, `ScrollableEditablePanel` and others without a factory                                                                            | A `.res` file can't create them.                                                                                                                                                                                                                                                                                                                                                                                               |

## Rename game text

A HUD's `resource/chat_english.txt` can override text from the game's other English files:

1. Find the token in the game's files, such as `tf/resource/tf_english.txt` or `hl2/resource/gameui_english.txt`. Some of them are in `hl2/resource/` instead of `tf/resource/`.
2. Add the token and your new text to `"Tokens"`, without a `#` before the token's name. `.res` files use the `#`, such as `"labelText" "#GameUI_Haptics_TabTitle"`.
3. Save the file as **UTF-16 LE with BOM**, then restart the game.

- Keep the stock chat strings. In the SDK, the game only loads one copy of `chat_english.txt`, so this one replaces the stock file.
- `GameUI_*`, `PropertyDialog_*`, `Valve_*` and `TF_*` overrides are known to work. TF2 ignores overrides for `ServerBrowser_*` and `Console_*`. These in-game results are from [tf2-sourcescheme-preview](https://github.com/itsmmarc/tf2-sourcescheme-preview).
- This file is only for English. Other languages use their own file, such as `chat_german.txt`.

## Good to know

- Don't remove `Notifications_ShowButtonPanel`, `MOTD_ShowButtonPanel` or the rank panels' `matchgroup` from `mainmenuoverride_base.res`. The game can crash without them.
- The top bar (play, party, quit) is the stock `matchmakingdashboard.res`.
- The stock in-game vote, mute, report and coach buttons are gone from the pause menu.
- The volume sliders and the cvar checkboxes change your real settings.
- Give every `CExButton` or `CExImageButton` with text an `fgcolor` that matches its `defaultFgColor_override`. Otherwise, `hud_reloadscheme` changes the text color until you hover over the button.
- Use `CExImageButton` for image buttons. `CImageButton` isn't shown. In the SDK, setting its `inactiveimage` without `activeimage` can crash the game, `inactivedrawcolor` colors the active image, and another panel using the same image can change its size.
- If a saved file will be run with `exec`, each command must be a single word, such as an alias name. `echo alias; echo name` writes two lines, and each one runs as its own command. Files loaded with `#base` can be split across lines.
- A control can be in the SDK but missing from the game, like `AnalogBar`. Search `tf/bin/x64/client.dll` for its name before using it. Finding the name doesn't prove that a `.res` file can create it.
- The stepped slider on the Custom page can't be dragged. Each step has an invisible button, and clicking one moves the marker and saves the value. To change the number of steps, update the spacing in `menu.res` and the `aut_step_*` aliases together.
- There are two collapsible sections. `CMatchHistoryEntryPanel` on Containers is animated, but always starts closed. The `ExpandButton` section on Inputs opens instantly and is saved.
- To reset everything, close the game and delete `tf/cfg/aut/`.
