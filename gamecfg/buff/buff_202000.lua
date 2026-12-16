return {
	time = 5,
	name = "2026诺曼底活动 剧情战 空想特殊弹幕",
	init_effect = "",
	stack = 1,
	id = 202000,
	picture = "",
	last_effect = "",
	desc = "",
	effect_list = {
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onRemove"
			},
			arg_list = {
				buff_id = 202001,
				target = "TargetShipTag",
				ship_tag_list = {
					"Le Fantasque"
				}
			}
		}
	}
}
