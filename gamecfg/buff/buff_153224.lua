return {
	effect_list = {
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach"
			},
			arg_list = {
				tag = "LoveAdvent"
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach"
			},
			arg_list = {
				target = "TargetSelf",
				skill_id = 153225
			}
		},
		{
			type = "BattleBuffAddAttrRatio",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				attr = "cannonPower",
				number = 500
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach"
			},
			arg_list = {
				minTargetNumber = 1,
				target = "TargetSelf",
				skill_id = 153222,
				check_target = {
					"TargetSelf",
					"TargetShipTag"
				},
				ship_tag_list = {
					"RomanceFleet"
				}
			}
		},
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onRemove"
			},
			arg_list = {
				buff_id = 153228,
				target = "TargetSelf"
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 500
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 610
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 720
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 830
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 940
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 1050
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 1160
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 1270
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 1380
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	{
		effect_list = {
			{
				type = "BattleBuffAddTag",
				trigger = {
					"onAttach"
				},
				arg_list = {
					tag = "LoveAdvent"
				}
			},
			{
				type = "BattleBuffAddAttrRatio",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "cannonPower",
					number = 1500
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153225
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach",
					"onStack"
				},
				arg_list = {
					minTargetNumber = 1,
					target = "TargetSelf",
					skill_id = 153222,
					check_target = {
						"TargetSelf",
						"TargetShipTag"
					},
					ship_tag_list = {
						"RomanceFleet"
					}
				}
			},
			{
				type = "BattleBuffAddBuff",
				trigger = {
					"onRemove"
				},
				arg_list = {
					buff_id = 153228,
					target = "TargetSelf"
				}
			}
		}
	},
	desc_get = "",
	name = "",
	init_effect = "",
	time = 5,
	color = "red",
	picture = "",
	desc = "",
	stack = 1,
	id = 153224,
	icon = 153222,
	last_effect = "kongxiang_maozhua"
}
