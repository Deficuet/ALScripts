return {
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onHPRatioUpdate"
			},
			arg_list = {
				minTargetNumber = 1,
				hpUpperBound = 0.2,
				target = "TargetSelf",
				quota = 1,
				exceptCaster = true,
				skill_id = 153152,
				check_target = {
					"TargetAllHelp",
					"TargetPlayerVanguardFleet",
					"TargetShipTag"
				},
				ship_tag_list = {
					"CassardHA"
				}
			}
		}
	},
	{},
	{},
	{},
	{},
	{},
	{},
	{},
	{},
	{},
	{},
	desc_get = "",
	name = "",
	init_effect = "",
	time = 0,
	color = "blue",
	picture = "",
	desc = "",
	stack = 1,
	id = 153152,
	icon = 153150,
	last_effect = ""
}
