// Contents of the extra Options tab, loaded by optionssubhaptics.res. It shows plain vgui
// controls that work from a .res file alone, plus tests for checkboxes, animated VMTs
// and #base log. It replaces the unused haptics page, so the tab uses that page's title
// (#GameUI_Haptics_TabTitle, which resource/chat_english.txt renames).
//
// The tab only appears while hap_HasDevice is 1. The game doesn't save that cvar, so
// cfg/aut_setup.cfg sets it at every launch.
//
// - GameUI.dll creates this page, so CEx and other TF2 controls can't be used here.
// - Everything stays inside the area the stock page uses (about 490 x 310).
// - The saved file can change AUT_BaseOff, AUT_BaseOn and AUT_BaseBar. If you rename one,
//   update aut_opt_page in cfg/aut_setup.cfg too.
// - Controls that need C++ code aren't here. README.md lists them.
// - Don't add MenuItem. It treats its parent as a Menu and can crash the game.
"Resource\OptionsSubHaptics.res"
{
	"AUT_T_Label"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Label"
		"xpos"						"8"
		"ypos"						"4"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Label"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_Label"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_Label"
		"xpos"						"8"
		"ypos"						"16"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"Plain text"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
	}

	"AUT_T_URLLabel"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_URLLabel"
		"xpos"						"8"
		"ypos"						"64"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"URLLabel"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_URLLabel"
	{
		"ControlName"				"URLLabel"
		"fieldName"					"AUT_URLLabel"
		"xpos"						"8"
		"ypos"						"76"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"teamfortress.com"
		"URLText"					"https://www.teamfortress.com/"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
	}

	"AUT_T_RichText"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_RichText"
		"xpos"						"8"
		"ypos"						"124"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"RichText"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_RichText"
	{
		"ControlName"				"RichText"
		"fieldName"					"AUT_RichText"
		"xpos"						"8"
		"ypos"						"136"
		"wide"						"155"
		"tall"						"45"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"font"						"DefaultVerySmall"
		"text"						"Scrolls when the text is too long to fit. Use the mouse wheel or the scrollbar. It wraps at the edge of the panel, so long text needs no manual line breaks. This text comes from the file, with no code needed to fill it in."
	}

	"AUT_T_Button"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Button"
		"xpos"						"8"
		"ypos"						"184"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Button"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// "url" commands work without reaching another panel
	"AUT_Button"
	{
		"ControlName"				"Button"
		"fieldName"					"AUT_Button"
		"xpos"						"8"
		"ypos"						"196"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"Open a web page"
		"font"						"DefaultVerySmall"
		"textAlignment"				"center"
		"command"					"url https://www.teamfortress.com/"
	}

	"AUT_T_CCvarSlider"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_CCvarSlider"
		"xpos"						"8"
		"ypos"						"244"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"CCvarSlider (volume)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// changes the real volume when released
	"AUT_CCvarSlider"
	{
		"ControlName"				"CCvarSlider"
		"fieldName"					"AUT_CCvarSlider"
		"xpos"						"8"
		"ypos"						"256"
		"wide"						"155"
		"tall"						"45"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"cvar_name"					"volume"
		"minvalue"					"0"
		"maxvalue"					"1"
	}

	"AUT_T_ImagePanel"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_ImagePanel"
		"xpos"						"169"
		"ypos"						"4"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"ImagePanel"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_ImagePanel"
	{
		"ControlName"				"ImagePanel"
		"fieldName"					"AUT_ImagePanel"
		"xpos"						"169"
		"ypos"						"16"
		"wide"						"40"
		"tall"						"40"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"image"						"glyph_achievements"
		"scaleImage"				"1"
		"mouseinputenabled"			"0"
	}

	"AUT_T_ScalableImagePanel"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_ScalableImagePanel"
		"xpos"						"169"
		"ypos"						"64"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"ScalableImagePanel"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_ScalableImagePanel"
	{
		"ControlName"				"ScalableImagePanel"
		"fieldName"					"AUT_ScalableImagePanel"
		"xpos"						"169"
		"ypos"						"76"
		"wide"						"155"
		"tall"						"40"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"image"						"../hud/color_panel_red"
		"src_corner_height"			"23"
		"src_corner_width"			"23"
		"draw_corner_width"			"4"
		"draw_corner_height"		"4"
		"mouseinputenabled"			"0"
	}

	"AUT_T_Panel"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Panel"
		"xpos"						"169"
		"ypos"						"124"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Panel"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_Panel"
	{
		"ControlName"				"Panel"
		"fieldName"					"AUT_Panel"
		"xpos"						"169"
		"ypos"						"136"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"paintbackground"			"1"
		"bgcolor_override"			"145 73 59 255"
	}

	"AUT_T_EditablePanel"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_EditablePanel"
		"xpos"						"169"
		"ypos"						"184"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"EditablePanel"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_EditablePanel"
	{
		"ControlName"				"EditablePanel"
		"fieldName"					"AUT_EditablePanel"
		"xpos"						"169"
		"ypos"						"196"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"paintbackground"			"1"
		"bgcolor_override"			"0 0 0 120"

		"AUT_Child"
		{
			"ControlName"				"Label"
			"fieldName"					"AUT_Child"
			"xpos"						"4"
			"ypos"						"0"
			"wide"						"140"
			"tall"						"18"
			"visible"					"1"
			"enabled"					"1"
			"labelText"					"A child label"
			"font"						"DefaultVerySmall"
			"textAlignment"				"west"
			"mouseinputenabled"			"0"
		}

	}

	"AUT_T_CheckFps"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_CheckFps"
		"xpos"						"330"
		"ypos"						"4"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Checkbox (not kept after restart)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// sends itself ApplyChanges when clicked, which sets the cvar
	"AUT_CheckFps"
	{
		"ControlName"				"CvarToggleCheckButton"
		"fieldName"					"AUT_CheckFps"
		"xpos"						"330"
		"ypos"						"16"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"cl_showfps"
		"cvar_name"					"cl_showfps"
		"command"					"ApplyChanges"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
	}

	// read-only: shows the cvar's real value
	"AUT_CheckFpsReal"
	{
		"ControlName"				"CvarToggleCheckButton"
		"fieldName"					"AUT_CheckFpsReal"
		"xpos"						"330"
		"ypos"						"36"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"3"
		"labelText"					"Real value"
		"cvar_name"					"cl_showfps"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_T_CheckHit"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_CheckHit"
		"xpos"						"330"
		"ypos"						"64"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Checkbox (kept after restart)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// sends itself ApplyChanges when clicked, which sets the cvar
	"AUT_CheckHit"
	{
		"ControlName"				"CvarToggleCheckButton"
		"fieldName"					"AUT_CheckHit"
		"xpos"						"330"
		"ypos"						"76"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"tf_dingalingaling"
		"cvar_name"					"tf_dingalingaling"
		"command"					"ApplyChanges"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
	}

	// read-only: shows the cvar's real value
	"AUT_CheckHitReal"
	{
		"ControlName"				"CvarToggleCheckButton"
		"fieldName"					"AUT_CheckHitReal"
		"xpos"						"330"
		"ypos"						"96"
		"wide"						"155"
		"tall"						"18"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"3"
		"labelText"					"Real value"
		"cvar_name"					"tf_dingalingaling"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_T_Anim"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Anim"
		"xpos"						"330"
		"ypos"						"124"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Animated VMTs (frames, frames, fade)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// stock VMT: AnimatedTexture
	"AUT_AnimFrames1"
	{
		"ControlName"				"ImagePanel"
		"fieldName"					"AUT_AnimFrames1"
		"xpos"						"330"
		"ypos"						"136"
		"wide"						"40"
		"tall"						"40"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"image"						"animated/tf2_logo_hourglass"
		"scaleImage"				"1"
		"mouseinputenabled"			"0"
	}

	// stock VMT: AnimatedTexture
	"AUT_AnimFrames2"
	{
		"ControlName"				"ImagePanel"
		"fieldName"					"AUT_AnimFrames2"
		"xpos"						"378"
		"ypos"						"136"
		"wide"						"40"
		"tall"						"40"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"3"
		"image"						"animated/tf2_speaker_icon"
		"scaleImage"				"1"
		"mouseinputenabled"			"0"
	}

	// materials/vgui/aut/aut_fade.vmt: Sine
	"AUT_AnimFade"
	{
		"ControlName"				"ImagePanel"
		"fieldName"					"AUT_AnimFade"
		"xpos"						"426"
		"ypos"						"136"
		"wide"						"40"
		"tall"						"40"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"4"
		"image"						"aut/aut_fade"
		"scaleImage"				"1"
		"mouseinputenabled"			"0"
	}

	"AUT_T_Base"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Base"
		"xpos"						"330"
		"ypos"						"184"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Saved with #base log"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_BaseOff"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_BaseOff"
		"xpos"						"330"
		"ypos"						"196"
		"wide"						"155"
		"tall"						"16"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
		"labelText"					"OFF (default)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// shown by the saved file
	"AUT_BaseOn"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_BaseOn"
		"xpos"						"330"
		"ypos"						"196"
		"wide"						"155"
		"tall"						"16"
		"visible"					"0"
		"enabled"					"1"
		"zpos"						"3"
		"labelText"					"ON (loaded from the saved file)"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	// the saved file makes it 155 wide
	"AUT_BaseBar"
	{
		"ControlName"				"Panel"
		"fieldName"					"AUT_BaseBar"
		"xpos"						"330"
		"ypos"						"216"
		"wide"						"40"
		"tall"						"14"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"4"
		"paintbackground"			"1"
		"bgcolor_override"			"207 106 50 255"
		"mouseinputenabled"			"0"
	}

	"AUT_T_Divider"
	{
		"ControlName"				"Label"
		"fieldName"					"AUT_T_Divider"
		"xpos"						"330"
		"ypos"						"244"
		"wide"						"155"
		"tall"						"12"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"1"
		"labelText"					"Divider"
		"font"						"DefaultVerySmall"
		"textAlignment"				"west"
		"mouseinputenabled"			"0"
	}

	"AUT_Divider"
	{
		"ControlName"				"Divider"
		"fieldName"					"AUT_Divider"
		"xpos"						"330"
		"ypos"						"256"
		"wide"						"155"
		"tall"						"2"
		"visible"					"1"
		"enabled"					"1"
		"zpos"						"2"
	}

	// The game creates these stock controls itself, so they have to be hidden, not removed.
	// They keep a normal size but sit off-screen, in case the game shows them again.
	"ForceMasterPreLabel"
	{
		"fieldName"					"ForceMasterPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceMasterSlider"
	{
		"fieldName"					"ForceMasterSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceRecoilPreLabel"
	{
		"fieldName"					"ForceRecoilPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceRecoilSlider"
	{
		"fieldName"					"ForceRecoilSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceDamagePreLabel"
	{
		"fieldName"					"ForceDamagePreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceDamageSlider"
	{
		"fieldName"					"ForceDamageSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceMovementPreLabel"
	{
		"fieldName"					"ForceMovementPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"ForceMovementSlider"
	{
		"fieldName"					"ForceMovementSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerBoxPreLabel"
	{
		"fieldName"					"PlayerBoxPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerScalePreLabel"
	{
		"fieldName"					"PlayerScalePreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerBoxScaleSlider"
	{
		"fieldName"					"PlayerBoxScaleSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerBoxVisual"
	{
		"fieldName"					"PlayerBoxVisual"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerStiffnessPreLabel"
	{
		"fieldName"					"PlayerStiffnessPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerStiffnessSlider"
	{
		"fieldName"					"PlayerStiffnessSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerTurnPreLabel"
	{
		"fieldName"					"PlayerTurnPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerTurnSlider"
	{
		"fieldName"					"PlayerTurnSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerAimPreLabel"
	{
		"fieldName"					"PlayerAimPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"PlayerAimSlider"
	{
		"fieldName"					"PlayerAimSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleBoxPreLabel"
	{
		"fieldName"					"VehicleBoxPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleScalePreLabel"
	{
		"fieldName"					"VehicleScalePreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleBoxScaleSlider"
	{
		"fieldName"					"VehicleBoxScaleSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleBoxVisual"
	{
		"fieldName"					"VehicleBoxVisual"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleStiffnessPreLabel"
	{
		"fieldName"					"VehicleStiffnessPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleStiffnessSlider"
	{
		"fieldName"					"VehicleStiffnessSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleTurnPreLabel"
	{
		"fieldName"					"VehicleTurnPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleTurnSlider"
	{
		"fieldName"					"VehicleTurnSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleAimPreLabel"
	{
		"fieldName"					"VehicleAimPreLabel"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"VehicleAimSlider"
	{
		"fieldName"					"VehicleAimSlider"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}

	"Defaults"
	{
		"fieldName"					"Defaults"
		"xpos"						"9999"
		"ypos"						"9999"
		"wide"						"96"
		"tall"						"40"
		"visible"					"0"
		"enabled"					"0"
	}
}
