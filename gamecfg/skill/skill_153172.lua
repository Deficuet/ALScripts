return {
	uiEffect = "",
	name = "",
	cd = 0,
	painting = 0,
	id = 153172,
	picture = "0",
	desc = "",
	aniEffect = {
		effect = "jineng",
		offset = {
			0,
			-2,
			0
		}
	},
	effect_list = {
		{
			type = "BattleSkillAddBuff",
			casterAniEffect = "",
			target_choise = "TargetSelf",
			targetAniEffect = "",
			arg_list = {
				buff_id = 153174
			}
		},
		{
			type = "BattleSkillEditTag",
			casterAniEffect = "",
			targetAniEffect = "",
			target_choise = {
				"TargetAllHelp",
				"TargetShipTag"
			},
			arg_list = {
				tag = "NormandieHealReady",
				operation = -1,
				ship_tag_list = {
					"NormandieHealReady"
				}
			}
		}
	}
}
