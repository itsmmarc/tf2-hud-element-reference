// What is left of the stock main menu: the background and tooltip, plus zero-size
// versions of panels the game code expects. The top bar (play, party, quit) is a
// separate panel, matchmakingdashboard.res, and is unchanged.

"Resource/UI/MainMenuOverride.res"
{
	// Stock: seasonal backgrounds
	"Background"
	{
		"ControlName"	"ScalableImagePanel"
		"fieldName"		"Background"
		"xpos"			"cs-0.5"
		"ypos"			"0"
		"zpos"			"-200"
		"wide"			"o1.6"
		"tall"			"f0"
		"visible"		"0"
		"enabled"		"1"
		"image"			""
		"scaleImage"	"1"
		"proportionaltoparent"	"1"

		if_wider
		{
			"wide"			"f0"
			"tall"			"o0.628"
		}

		if_taller
		{
			"wide"			"o1.6"
			"tall"			"f0"
		}
		
		// if_halloween_0
		// {
		// 	"image"		"../console/title_team_halloween2011_widescreen"
		// }
		// if_halloween_1
		// {
		// 	"image"		"../console/title_team_halloween2012_widescreen"
		// }
		// if_halloween_2
		// {
		// 	"image"		"../console/title_team_halloween2013_widescreen"
		// }
		// if_halloween_3
		// {
		// 	"image"		"../console/title_team_halloween2014_widescreen"
		// }
		// if_halloween_4
		// {	
		// 	"image"		"../console/title_team_halloween2015_widescreen"
		// }
		// if_halloween_5
		// {	
		// 	"image"		"../console/title_scream_fortress_2017_widescreen"
		// }
		// if_fullmoon
		// {
		// 	"image"		"../console/title_fullmoon_widescreen"
		// }
		// if_christmas_0
		// {
		// 	"image"		"../console/background_xmas2020_widescreen"
		// }
		// if_christmas_1
		// {
		// 	"image"		"../console/background_xmas2023_widescreen"
		// }
	}

	// Stock: button tooltips
	"TooltipPanel"
	{
		"ControlName"	"EditablePanel"
		"fieldName"		"TooltipPanel"
		"xpos"			"0"
		"ypos"			"0"
		"zpos"			"10000"
		"wide"			"150"
		"tall"			"50"
		"visible"		"0"
		"PaintBackgroundType"	"2"
		"border"		"MainMenuBGBorder"
		
		"TipSubLabel"
		{
			"ControlName"	"CExLabel"
			"fieldName"		"TipSubLabel"
			"font"			"HudFontSmall"
			"labelText"		"%tipsubtext%"
			"textAlignment"	"center"
			"xpos"			"20"
			"ypos"			"30"
			"zpos"			"2"
			"wide"			"250"
			"tall"			"50"
			"autoResize"	"0"
			"pinCorner"		"0"
			"visible"		"1"
			"enabled"		"1"
			"fgcolor_override"	"117 107 94 255"
			"wrap"			"1"
		}
		
		"TipLabel"
		{
			"ControlName"	"CExLabel"
			"fieldName"		"TipLabel"
			"font"			"HudFontSmallBold"
			"labelText"		"%tiptext%"
			"textAlignment"	"center"
			"xpos"			"20"
			"ypos"			"5"
			"zpos"			"2"
			"wide"			"140"
			"tall"			"30"
			"autoResize"	"0"
			"pinCorner"		"0"
			"visible"		"1"
			"enabled"		"1"
			"fgcolor_override"	"235 226 202 255"
			"auto_wide_tocontents" "1"
		}
	}

	// REQUIRED: the game crashes if this is missing
	"Notifications_ShowButtonPanel"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"Notifications_ShowButtonPanel"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	// REQUIRED: the game crashes if this is missing
	"MOTD_ShowButtonPanel"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"MOTD_ShowButtonPanel"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	// The game creates the panels below and can show them again. Zero size keeps them hidden.
	"Notifications_Panel"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"Notifications_Panel"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	"MOTD_Panel"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"MOTD_Panel"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	// Rank panels stay full size but off-screen. REQUIRED: matchgroup is an unchecked array index.
	"rankpanel"
	{
		"ControlName"					"CPvPRankPanel"
		"fieldName"						"rankpanel"
		"xpos"							"9999"
		"ypos"							"9999"
		"zpos"							"-1000"
		"wide"							"320"
		"tall"							"100"
		"visible"						"0"
		"matchgroup"					"MatchGroup_Casual_12v12"
		"show_model"					"0"
		"show_type"						"1"
	}

	"rankmodelpanel"
	{
		"ControlName"					"CPvPRankPanel"
		"fieldName"						"rankmodelpanel"
		"xpos"							"9999"
		"ypos"							"9999"
		"zpos"							"-1000"
		"wide"							"1000"
		"tall"							"1000"
		"visible"						"0"
		"matchgroup"					"MatchGroup_Casual_12v12"
		"show_progress"					"0"
	}

	"EventPromo"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"EventPromo"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	"SafeMode"
	{
		"ControlName"					"EditablePanel"
		"fieldName"						"SafeMode"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}

	"TFCharacterImage"
	{
		"ControlName"					"ImagePanel"
		"fieldName"						"TFCharacterImage"
		"xpos"							"0"
		"ypos"							"0"
		"zpos"							"-1000"
		"wide"							"0"
		"tall"							"0"
		"visible"						"0"
		"enabled"						"1"
	}
}
