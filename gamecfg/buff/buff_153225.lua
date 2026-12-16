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
			type = "BattleBuffAddAttr",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				attr = "airPower",
				target = "TargetSelf",
				number = 150
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach"
			},
			arg_list = {
				target = "TargetSelf",
				skill_id = 153226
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
				skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 150
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 200
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 250
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 300
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 350
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 400
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 450
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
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
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 550
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
				type = "BattleBuffAddAttr",
				trigger = {
					"onAttach",
					"onRemove"
				},
				arg_list = {
					attr = "airPower",
					target = "TargetSelf",
					number = 600
				}
			},
			{
				type = "BattleBuffCastSkill",
				trigger = {
					"onAttach"
				},
				arg_list = {
					target = "TargetSelf",
					skill_id = 153226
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
					skill_id = 153224,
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
	id = 153225,
	icon = 153220,
	last_effect = "kongxiang_aixin"
}
