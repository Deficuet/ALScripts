pg = pg or {}
pg.activity_banner = rawget(pg, "activity_banner") or setmetatable({
	__name = "activity_banner"
}, confNEO)
pg.activity_banner.all = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	90,
	91,
	95,
	99,
	100,
	101,
	102,
	200,
	201,
	202,
	301,
	302,
	1001,
	1002,
	1003,
	1004,
	1011,
	1012,
	1013,
	1014,
	1021,
	1022,
	1023,
	1024,
	1031,
	1032,
	1033,
	1034,
	1041,
	1042,
	1043,
	1044,
	1051,
	1052,
	1053,
	1054,
	1061,
	1062,
	1063,
	1064,
	1065,
	1066,
	1067,
	1068
}
pg.activity_banner.get_id_list_by_type = {
	{
		8
	},
	{
		1,
		2,
		9,
		1001,
		1002,
		1003,
		1004,
		1011,
		1012,
		1013,
		1014,
		1021,
		1022,
		1023,
		1024,
		1031,
		1032,
		1033,
		1034,
		1041,
		1042,
		1043,
		1044,
		1051,
		1052,
		1053,
		1054,
		1061,
		1062,
		1063,
		1064,
		1065,
		1066,
		1067,
		1068
	},
	{
		3,
		4,
		5,
		6,
		7,
		301,
		302
	},
	[9] = {
		90,
		91
	},
	[10] = {
		100,
		101,
		102
	},
	[11] = {
		95
	},
	[12] = {
		99
	},
	[13] = {
		200,
		201,
		202
	}
}
pg.base = pg.base or {}
pg.base.activity_banner = {}

;(function()
	pg.base.activity_banner[1] = {
		pic = "temp1",
		platform = "",
		type = 2,
		id = 1,
		channel = "",
		param = {
			"scene skinshop",
			{}
		},
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					17
				},
				{
					23,
					59,
					59
				}
			}
		}
	}
	pg.base.activity_banner[2] = {
		pic = "temp2",
		platform = "",
		time = "stop",
		type = 2,
		id = 2,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[3] = {
		param = "7307",
		platform = "",
		pic = "temp3",
		type = 3,
		id = 3,
		channel = "",
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					16
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[4] = {
		param = "51695",
		platform = "",
		pic = "temp4",
		type = 3,
		id = 4,
		channel = "",
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					16
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[5] = {
		param = "51698",
		platform = "",
		pic = "temp5",
		type = 3,
		id = 5,
		channel = "",
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					16
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[6] = {
		param = "51702",
		platform = "",
		pic = "temp6",
		type = 3,
		id = 6,
		channel = "",
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					16
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[7] = {
		pic = "temp7",
		platform = "",
		type = 3,
		id = 7,
		channel = "",
		param = {
			"metacharacter"
		},
		time = {
			{
				{
					2026,
					12,
					10
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					16
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[8] = {
		param = "https://game.bilibili.com/blhx/2026ndfyyjqx?source=yybn",
		id = 8,
		pic = "temp8",
		type = 1,
		time = {
			{
				{
					2026,
					12,
					3
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					12,
					11
				},
				{
					19,
					0,
					0
				}
			}
		},
		platform = {
			11
		},
		channel = {
			0
		}
	}
	pg.base.activity_banner[9] = {
		pic = "temp9",
		platform = "",
		time = "stop",
		type = 2,
		id = 9,
		channel = "",
		param = {
			"scene level",
			{
				open_remaster = true,
				isSP = true
			}
		}
	}
	pg.base.activity_banner[90] = {
		param = "",
		platform = "",
		time = "stop",
		type = 9,
		id = 90,
		pic = "temp99",
		channel = ""
	}
	pg.base.activity_banner[91] = {
		param = "",
		platform = "",
		time = "stop",
		type = 9,
		id = 91,
		pic = "temp98",
		channel = ""
	}
	pg.base.activity_banner[95] = {
		param = "",
		platform = "",
		time = "stop",
		type = 11,
		id = 95,
		pic = "temp100",
		channel = ""
	}
	pg.base.activity_banner[99] = {
		param = "",
		platform = "",
		time = "stop",
		type = 12,
		id = 99,
		pic = "limit_skin",
		channel = ""
	}
	pg.base.activity_banner[100] = {
		param = "饺子|广受欢迎的传统特色食物！<color=#6dd329>（提高经验加成5%，持续60分钟）</color>",
		platform = "",
		time = "stop",
		type = 10,
		id = 100,
		pic = "dumpling",
		channel = ""
	}
	pg.base.activity_banner[101] = {
		param = "桂花糕|用相传从月宫里摘下来的桂花制成的糕点，香甜可口！<color=#6dd329>（提高经验加成5%，持续60分钟）</color>",
		platform = "",
		pic = "guihuagao",
		type = 10,
		id = 101,
		channel = "",
		time = {
			{
				{
					2026,
					9,
					24
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2026,
					10,
					8
				},
				{
					12,
					0,
					0
				}
			}
		}
	}
	pg.base.activity_banner[102] = {
		param = "拐杖糖|据说最原始的拐杖糖是白色的呢。<color=#6dd329>（提高经验加成5%，持续60分钟）</color>",
		platform = "",
		time = "stop",
		type = 10,
		id = 102,
		pic = "christmas",
		channel = ""
	}
	pg.base.activity_banner[200] = {
		param = "",
		platform = "",
		time = "always",
		type = 13,
		id = 200,
		pic = "autumn",
		channel = ""
	}
	pg.base.activity_banner[201] = {
		param = "",
		platform = "",
		time = "stop",
		type = 13,
		id = 201,
		pic = "spring",
		channel = ""
	}
	pg.base.activity_banner[202] = {
		param = "",
		platform = "",
		time = "stop",
		type = 13,
		id = 202,
		pic = "winter",
		channel = ""
	}
	pg.base.activity_banner[301] = {
		param = "50680",
		platform = "",
		time = "stop",
		type = 3,
		id = 301,
		pic = "temp301",
		channel = ""
	}
	pg.base.activity_banner[302] = {
		param = "51694",
		platform = "",
		time = "stop",
		type = 3,
		id = 302,
		pic = "temp1",
		channel = ""
	}
	pg.base.activity_banner[1001] = {
		pic = "temp1001",
		platform = "",
		time = "stop",
		type = 2,
		id = 1001,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1002] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1002,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1003] = {
		pic = "temp1002",
		platform = "",
		time = "stop",
		type = 2,
		id = 1003,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1004] = {
		pic = "temp1003",
		platform = "",
		time = "stop",
		type = 2,
		id = 1004,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1011] = {
		pic = "temp1011",
		platform = "",
		time = "stop",
		type = 2,
		id = 1011,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1012] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1012,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1013] = {
		pic = "temp1012",
		platform = "",
		time = "stop",
		type = 2,
		id = 1013,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1014] = {
		pic = "temp1013",
		platform = "",
		time = "stop",
		type = 2,
		id = 1014,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1021] = {
		pic = "temp1021",
		platform = "",
		time = "stop",
		type = 2,
		id = 1021,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1022] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1022,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1023] = {
		pic = "temp1022",
		platform = "",
		time = "stop",
		type = 2,
		id = 1023,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1024] = {
		pic = "temp1023",
		platform = "",
		time = "stop",
		type = 2,
		id = 1024,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1031] = {
		pic = "temp1031",
		platform = "",
		time = "stop",
		type = 2,
		id = 1031,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1032] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1032,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1033] = {
		pic = "temp1032",
		platform = "",
		time = "stop",
		type = 2,
		id = 1033,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1034] = {
		pic = "temp1033",
		platform = "",
		time = "stop",
		type = 2,
		id = 1034,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1041] = {
		pic = "temp1041",
		platform = "",
		time = "stop",
		type = 2,
		id = 1041,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1042] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1042,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1043] = {
		pic = "temp1042",
		platform = "",
		time = "stop",
		type = 2,
		id = 1043,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1044] = {
		pic = "temp1043",
		platform = "",
		time = "stop",
		type = 2,
		id = 1044,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1051] = {
		pic = "temp1051",
		platform = "",
		time = "stop",
		type = 2,
		id = 1051,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1052] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1052,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1053] = {
		pic = "temp1052",
		platform = "",
		time = "stop",
		type = 2,
		id = 1053,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "SecretsAbyssCoreActivityReUI"
			}
		}
	}
	pg.base.activity_banner[1054] = {
		pic = "temp1053",
		platform = "",
		time = "stop",
		type = 2,
		id = 1054,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1061] = {
		pic = "temp1061",
		platform = "",
		time = "stop",
		type = 2,
		id = 1061,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1062] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1062,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1063] = {
		pic = "temp1062",
		platform = "",
		time = "stop",
		type = 2,
		id = 1063,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "TianYuTianYuanCoreActivityReUI"
			}
		}
	}
	pg.base.activity_banner[1064] = {
		pic = "temp1063",
		platform = "",
		time = "stop",
		type = 2,
		id = 1064,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
	pg.base.activity_banner[1065] = {
		pic = "temp1065",
		platform = "",
		time = "stop",
		type = 2,
		id = 1065,
		channel = "",
		param = {
			"scene get boat",
			{
				projectName = "new",
				page = 1
			}
		}
	}
	pg.base.activity_banner[1066] = {
		pic = "temp998",
		platform = "",
		time = "stop",
		type = 2,
		id = 1066,
		channel = "",
		param = {
			"scene charge",
			{
				wrap = 2
			}
		}
	}
	pg.base.activity_banner[1067] = {
		pic = "temp1066",
		platform = "",
		time = "stop",
		type = 2,
		id = 1067,
		channel = "",
		param = {
			"scene core activity",
			{
				coreName = "ActivityRemasterCoreActivityAdaptUI"
			}
		}
	}
	pg.base.activity_banner[1068] = {
		pic = "temp1067",
		platform = "",
		time = "stop",
		type = 2,
		id = 1068,
		channel = "",
		param = {
			"scene shop",
			{
				warp = "shopstreet"
			}
		}
	}
end)()
