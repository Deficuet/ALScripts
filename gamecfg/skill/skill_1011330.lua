return {
	uiEffect = "",
	name = "荣光",
	cd = 0,
	painting = 1,
	id = 1011330,
	picture = "0",
	castCV = "skill",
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
			targetAniEffect = "",
			target_choise = {
				"TargetAllHelp",
				"TargetShipTag"
			},
			arg_list = {
				buff_id = 1011332,
				ship_tag_list = {
					"Kongo-Class"
				}
			}
		}
	}
}
