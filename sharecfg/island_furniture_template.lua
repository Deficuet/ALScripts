pg = pg or {}
pg.island_furniture_template = rawget(pg, "island_furniture_template") or setmetatable({
	__name = "island_furniture_template"
}, confNEO)
pg.island_furniture_template.all = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	13,
	14,
	15,
	16,
	17,
	18,
	19,
	20,
	21,
	22,
	23,
	100,
	101,
	102,
	103,
	104,
	10101,
	10201,
	10301,
	10302,
	10303,
	10304,
	10305,
	10306,
	10401,
	10402,
	10403,
	10404,
	10405,
	10406,
	10407,
	10408,
	10409,
	10410,
	10411,
	10412,
	10413,
	10414,
	10415,
	10416,
	10417,
	10418,
	10419,
	10420,
	10421,
	10801,
	10802,
	10803,
	20101,
	20201,
	20301,
	20302,
	20303,
	20304,
	20305,
	20306,
	20401,
	20402,
	20403,
	20404,
	20405,
	20406,
	20407,
	20408,
	20409,
	20410,
	20411,
	20412,
	20413,
	20414,
	20415,
	20801,
	20802,
	20803,
	30001,
	30002,
	30003,
	30004,
	30005,
	30006,
	30007,
	30008,
	30009,
	30010,
	30101,
	30201,
	30301,
	30302,
	30303,
	30304,
	30305,
	30401,
	30402,
	30403,
	30404,
	30405,
	30406,
	30407,
	30408,
	30409,
	30410,
	30411,
	30412,
	30413,
	30414,
	30415,
	30416,
	30801,
	30802,
	30803,
	40002,
	40004,
	40005,
	40006,
	40007,
	40101,
	40201,
	40301,
	40302,
	40303,
	40304,
	40401,
	40402,
	40403,
	40404,
	40405,
	40406,
	40407,
	40408,
	40409,
	40410,
	40411,
	40412,
	40413,
	40414,
	40415,
	40416,
	40417,
	40418,
	40419,
	40420,
	40801,
	40802,
	40803,
	50173,
	50176,
	50179,
	50203,
	50207,
	50234,
	50300,
	50301,
	50302,
	50304,
	50305,
	50306,
	50307,
	50308,
	50309,
	50310,
	50311,
	50312,
	50313,
	50314,
	50315,
	50316,
	50318,
	50319,
	50320,
	50321,
	50322,
	50325,
	50347,
	50348,
	50349,
	50350,
	50351,
	50352,
	50353,
	50354,
	50355,
	50356,
	50357,
	50358,
	50359,
	50360,
	50361,
	50362,
	50364,
	50365,
	50366,
	50367,
	50368,
	50369,
	50370,
	50371,
	50372,
	50373,
	50374,
	50375,
	50376,
	50377,
	50380,
	50381,
	50382,
	50385
}
pg.base = pg.base or {}
pg.base.island_furniture_template = {}

;(function()
	pg.base.island_furniture_template[1] = {
		setNum = 1,
		describe = "坐落在森林中的宁静小屋，与自然为邻。",
		name = "林中小屋",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50102/prefab/pre_item_05_50102",
		bt = "",
		id = 1,
		icon = "furniture_1",
		size = {
			22,
			22
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[2] = {
		setNum = 999,
		describe = "叶片如火焰般绚烂的枫树，风吹过时洒落一地缤纷。",
		name = "红枫树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50237/prefab/pre_item_05_50237",
		bt = "",
		id = 2,
		icon = "furniture_2",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[3] = {
		setNum = 999,
		describe = "宽大叶片在风中沙沙作响，投下斑驳的荫凉~",
		name = "阔叶树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50238/prefab/pre_item_05_50238",
		bt = "",
		id = 3,
		icon = "furniture_3",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[4] = {
		setNum = 999,
		describe = "扇形叶片随风摇曳，洒落一地金黄小扇子~",
		name = "银杏树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50239/prefab/pre_item_05_50239",
		bt = "",
		id = 4,
		icon = "furniture_4",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[5] = {
		setNum = 999,
		describe = "一团浓密的绿色灌木，枝叶间偶尔传来窸窣的动静~",
		name = "绿灌木丛",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50243/prefab/pre_item_05_50243",
		bt = "",
		id = 5,
		icon = "furniture_5",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[6] = {
		setNum = 999,
		describe = "开着明亮小黄花的灌木丛，引得蝴蝶在枝头歇脚~",
		name = "黄花灌木",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50244/prefab/pre_item_05_50244",
		bt = "",
		id = 6,
		icon = "furniture_6",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[7] = {
		setNum = 999,
		describe = "低低矮矮的花丛，小花们正挤在一起说悄悄话~",
		name = "矮丛花簇",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50245/prefab/pre_item_05_50245",
		bt = "",
		id = 7,
		icon = "furniture_7",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[8] = {
		setNum = 999,
		describe = "叶子是明亮的黄色，树影婆娑，阳光下格外醒目~",
		name = "明黄木",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50249/prefab/pre_item_05_50249",
		bt = "",
		id = 8,
		icon = "furniture_8",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[9] = {
		setNum = 999,
		describe = "茂密的绿色树冠，随风轻晃时沙沙作响~",
		name = "碧盖木",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50248/prefab/pre_item_05_50248",
		bt = "",
		id = 9,
		icon = "furniture_9",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10] = {
		setNum = 999,
		describe = "嫩黄色的新生树苗，细枝上挂着小小的叶片~",
		name = "黄枝小树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50247/prefab/pre_item_05_50247",
		bt = "",
		id = 10,
		icon = "furniture_10",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[11] = {
		setNum = 999,
		describe = "新生的绿色树苗，叶片还带着晨露的湿润~",
		name = "青嫩小树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50246/prefab/pre_item_05_50246",
		bt = "",
		id = 11,
		icon = "furniture_11",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[12] = {
		setNum = 999,
		describe = "质朴的陶土地砖，带着手工铺就的独特美感。",
		name = "陶土地砖(小)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59001/prefab/pre_item_05_59001",
		bt = "",
		id = 12,
		icon = "furniture_12",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[13] = {
		setNum = 999,
		describe = "质朴的陶土地砖，带着手工铺就的独特美感。",
		name = "陶土地砖(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59002/prefab/pre_item_05_59002",
		bt = "",
		id = 13,
		icon = "furniture_13",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[14] = {
		setNum = 999,
		describe = "质朴的陶土地砖，带着手工铺就的独特美感。",
		name = "陶土地砖(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59003/prefab/pre_item_05_59003",
		bt = "",
		id = 14,
		icon = "furniture_14",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[15] = {
		setNum = 999,
		describe = "结实平整且好打理的砖石地，怎么用都行！",
		name = "瓷面地砖(小)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59004/prefab/pre_item_05_59004",
		bt = "",
		id = 15,
		icon = "furniture_15",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[16] = {
		setNum = 999,
		describe = "结实平整且好打理的砖石地，怎么用都行！",
		name = "瓷面地砖(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59005/prefab/pre_item_05_59005",
		bt = "",
		id = 16,
		icon = "furniture_16",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[17] = {
		setNum = 999,
		describe = "结实平整且好打理的砖石地，怎么用都行！",
		name = "瓷面地砖(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59006/prefab/pre_item_05_59006",
		bt = "",
		id = 17,
		icon = "furniture_17",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[18] = {
		setNum = 999,
		describe = "由不规则的石板拼接而成的地砖，美观精致~",
		name = "拼花地砖(小)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59007/prefab/pre_item_05_59007",
		bt = "",
		id = 18,
		icon = "furniture_18",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[19] = {
		setNum = 999,
		describe = "由不规则的石板拼接而成的地砖，美观精致~",
		name = "拼花地砖(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59008/prefab/pre_item_05_59008",
		bt = "",
		id = 19,
		icon = "furniture_19",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[20] = {
		setNum = 999,
		describe = "由不规则的石板拼接而成的地砖，美观精致~",
		name = "拼花地砖(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59009/prefab/pre_item_05_59009",
		bt = "",
		id = 20,
		icon = "furniture_20",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[21] = {
		setNum = 999,
		describe = "冷调灰色的石质地砖，沉稳耐磨易搭配~",
		name = "灰石地砖(小)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59010/prefab/pre_item_05_59010",
		bt = "",
		id = 21,
		icon = "furniture_21",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[22] = {
		setNum = 999,
		describe = "冷调灰色的石质地砖，沉稳耐磨易搭配~",
		name = "灰石地砖(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59011/prefab/pre_item_05_59011",
		bt = "",
		id = 22,
		icon = "furniture_22",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[23] = {
		setNum = 999,
		describe = "冷调灰色的石质地砖，沉稳耐磨易搭配~",
		name = "灰石地砖(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/59012/prefab/pre_item_05_59012",
		bt = "",
		id = 23,
		icon = "furniture_23",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[100] = {
		setNum = 1,
		describe = "奖杯上，一片巨大的枫叶被丰收的麦穗环抱，能隐隐闻到一股令人安心的枫糖香气。",
		name = "秋季开发奖杯",
		type = 7,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50250/prefab/pre_item_05_50250",
		bt = "",
		id = 100,
		icon = "furniture_100",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"秋季特产经营",
				{}
			}
		}
	}
	pg.base.island_furniture_template[101] = {
		setNum = 1,
		describe = "奖杯上，三支风信子依偎绽放，花瓣如琉璃雕琢，隐逸着一缕清雅的芬芳。",
		name = "春季开发奖杯",
		type = 7,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50281/prefab/pre_item_05_50281",
		bt = "",
		id = 101,
		icon = "furniture_101",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"春季特产经营",
				{}
			}
		}
	}
	pg.base.island_furniture_template[102] = {
		setNum = 1,
		describe = "奖杯上缀着向日葵与茉莉花，金黄与素白交织，定格了整季的灿烂。",
		name = "夏季开发奖杯",
		type = 7,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50283/prefab/pre_item_05_50283",
		bt = "",
		id = 102,
		icon = "furniture_102",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"夏季特产经营",
				{}
			}
		}
	}
	pg.base.island_furniture_template[103] = {
		setNum = 1,
		describe = "奖杯上，一片巨大的枫叶被丰收的麦穗环抱，能隐隐闻到一股令人安心的枫糖香气。",
		name = "秋季开发奖杯II",
		type = 7,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50004/prefab/pre_item_05_50004",
		bt = "",
		id = 103,
		icon = "furniture_103",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"秋季特产经营",
				{}
			}
		}
	}
	pg.base.island_furniture_template[104] = {
		setNum = 1,
		describe = "奖杯上，一朵剔透的冰花悄然盛放，晶莹的花瓣映着细雪，透出一缕清冷而柔和的冬日气息。",
		name = "冬季开发奖杯",
		type = 7,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50005/prefab/pre_item_05_50005",
		bt = "",
		id = 104,
		icon = "furniture_104",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"冬季特产经营",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10101] = {
		setNum = 1,
		describe = "精致的森林小屋，享受美妙的田园生活吧~",
		name = "林间居所",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50101/prefab/pre_item_05_50101",
		bt = "",
		id = 10101,
		icon = "furniture_10101",
		size = {
			22,
			22
		},
		jump_page = {
			{
				"图鉴",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10201] = {
		setNum = 1,
		describe = "超大型熊熊沙发套装！满足你对露营的一切需要！",
		name = "熊熊沙发套装",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50128/prefab/pre_item_05_50128",
		bt = "",
		id = 10201,
		icon = "furniture_10201",
		size = {
			20,
			20
		},
		interact_point = {
			1,
			2,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[10301] = {
		setNum = 999,
		describe = "星星提灯照亮桌椅，氛围感拉满~",
		name = "户外桌椅",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50104/prefab/pre_item_05_50104",
		bt = "",
		id = 10301,
		icon = "furniture_10301",
		size = {
			3,
			2
		},
		interact_point = {
			4
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10302] = {
		setNum = 999,
		describe = "钓鱼爱好者专属套装，坐在这里钓一整天也没问题！",
		name = "悠然垂钓椅",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50105/prefab/pre_item_05_50105",
		bt = "",
		id = 10302,
		icon = "furniture_10302",
		size = {
			3,
			3
		},
		interact_point = {
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[10303] = {
		setNum = 999,
		describe = "敲击船锚可以当门铃哦~",
		name = "营地木门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50113/prefab/pre_item_05_50113",
		bt = "",
		id = 10303,
		icon = "furniture_10303",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10304] = {
		setNum = 999,
		describe = "移动小屋，随时准备出发！",
		name = "漫游房车",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50114/prefab/pre_item_05_50114",
		bt = "",
		id = 10304,
		icon = "furniture_10304",
		size = {
			6,
			5
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10305] = {
		setNum = 999,
		describe = "小熊的吊床，星星的摇篮~",
		name = "小熊吊床",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50115/prefab/pre_item_05_50115",
		bt = "",
		id = 10305,
		icon = "furniture_10305",
		size = {
			4,
			2
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10306] = {
		setNum = 999,
		describe = "可快速搭建，方便携带又实用！",
		name = "露营帐篷",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50116/prefab/pre_item_05_50116",
		bt = "",
		id = 10306,
		icon = "furniture_10306",
		size = {
			3,
			4
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10401] = {
		setNum = 999,
		describe = "猫咪的晚餐就靠你了！你能钓上来鱼的对吧~",
		name = "小船鱼塘",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50103/prefab/pre_item_05_50103",
		bt = "",
		id = 10401,
		icon = "furniture_10401",
		size = {
			4,
			3
		},
		interact_point = {
			6
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10402] = {
		setNum = 999,
		describe = "围坐在篝火旁的烧烤和畅聊是露营的灵魂！",
		name = "露营篝火",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50106/prefab/pre_item_05_50106",
		bt = "",
		id = 10402,
		icon = "furniture_10402",
		size = {
			5,
			4
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10403] = {
		setNum = 999,
		describe = "挤一挤，两个人也塞得下~",
		name = "露营浴桶",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 40,
		model = "island/item/05/50107/prefab/pre_item_05_50107",
		bt = "",
		id = 10403,
		icon = "furniture_10403",
		size = {
			1,
			1
		},
		interact_point = {
			7
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10404] = {
		setNum = 999,
		describe = "由石块堆叠成的小熊模样装饰，憨态可掬。",
		name = "熊熊石摆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50109/prefab/pre_item_05_50109",
		bt = "",
		id = 10404,
		icon = "furniture_10404",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10405] = {
		setNum = 999,
		describe = "熊熊造型的候车亭，等车的时候顺便看看风景~",
		name = "熊熊候车亭",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50110/prefab/pre_item_05_50110",
		bt = "",
		id = 10405,
		icon = "furniture_10405",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"图鉴",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10406] = {
		setNum = 999,
		describe = "由层层落叶堆积而成，风过时发出细碎的沙沙声。",
		name = "落叶堆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50111/prefab/pre_item_05_50111",
		bt = "",
		id = 10406,
		icon = "furniture_10406",
		size = {
			4,
			4
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10407] = {
		setNum = 999,
		describe = "标准户外烧烤用具套装，含烤架与基础工具。",
		name = "便携烤架组",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50118/prefab/pre_item_05_50118",
		bt = "",
		id = 10407,
		icon = "furniture_10407",
		size = {
			4,
			4
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10408] = {
		setNum = 999,
		describe = "充满童趣的跷跷板，适合戴上熊耳帽子一起玩！",
		name = "熊熊跷跷板",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50119/prefab/pre_item_05_50119",
		bt = "",
		id = 10408,
		icon = "furniture_10408",
		size = {
			3,
			1
		},
		interact_point = {
			8
		},
		jump_page = {
			{
				"开发季I-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10409] = {
		setNum = 999,
		describe = "轻松压水，随时取用超方便！",
		name = "抽水装置",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50120/prefab/pre_item_05_50120",
		bt = "",
		id = 10409,
		icon = "furniture_10409",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10410] = {
		setNum = 999,
		describe = "危险区域请注意，安全第一要牢记！",
		name = "警示牌",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50121/prefab/pre_item_05_50121",
		bt = "",
		id = 10410,
		icon = "furniture_10410",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10411] = {
		setNum = 999,
		describe = "斧头配木桩，劈柴超顺手！",
		name = "劈柴小帮手",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50122/prefab/pre_item_05_50122",
		bt = "",
		id = 10411,
		icon = "furniture_10411",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10412] = {
		setNum = 999,
		describe = "灯和栏杆的组合，夜晚照亮超安心！",
		name = "照明护栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50123/prefab/pre_item_05_50123",
		bt = "",
		id = 10412,
		icon = "furniture_10412",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10413] = {
		setNum = 999,
		describe = "木质结构，安全又可靠！",
		name = "木制拒马",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50124/prefab/pre_item_05_50124",
		bt = "",
		id = 10413,
		icon = "furniture_10413",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10414] = {
		setNum = 999,
		describe = "金属质感拉满的防护栏杆，沉稳可靠！",
		name = "铁制栏杆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50125/prefab/pre_item_05_50125",
		bt = "",
		id = 10414,
		icon = "furniture_10414",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10415] = {
		setNum = 999,
		describe = "初长成的针叶小树，生机勃勃~",
		name = "新杉初秀",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50126/prefab/pre_item_05_50126",
		bt = "",
		id = 10415,
		icon = "furniture_10415",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10416] = {
		setNum = 999,
		describe = "挺拔矗立的深绿巨人，木质清香弥漫四周~",
		name = "青松立影",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50127/prefab/pre_item_05_50127",
		bt = "",
		id = 10416,
		icon = "furniture_10416",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10417] = {
		setNum = 999,
		describe = "软乎乎的熊仔玩偶，抱着超治愈！",
		name = "毛绒熊偶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50108/prefab/pre_item_05_50108",
		bt = "",
		id = 10417,
		icon = "furniture_10417",
		size = {
			3,
			6
		},
		jump_page = {
			{
				"图鉴",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10418] = {
		setNum = 999,
		describe = "手工箍制的迷你容器，散发淡淡木香。",
		name = "小木桶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50133/prefab/pre_item_05_50133",
		bt = "",
		id = 10418,
		icon = "furniture_10418",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10419] = {
		setNum = 999,
		describe = "给里面放些野外生存装备准没错！",
		name = "森林木屋",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50112/prefab/pre_item_05_50112",
		bt = "",
		id = 10419,
		icon = "furniture_10419",
		size = {
			5,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[10420] = {
		setNum = 999,
		describe = "笔直矗立的照明灯杆，为夜晚点亮温暖光芒。",
		name = "街灯柱",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50132/prefab/pre_item_05_50132",
		bt = "",
		id = 10420,
		icon = "furniture_10420",
		size = {
			1,
			2
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10421] = {
		setNum = 999,
		describe = "专业级天文望远镜，带你遨游宇宙深空~",
		name = "深空探索者",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50117/prefab/pre_item_05_50117",
		bt = "",
		id = 10421,
		icon = "furniture_10421",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"成就",
				{}
			}
		}
	}
	pg.base.island_furniture_template[10801] = {
		setNum = 999,
		describe = "用木板制作的简易路面，漫步其上享片刻悠闲。",
		name = "木制路面(小) ",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50134/prefab/pre_item_05_50134",
		bt = "",
		id = 10801,
		icon = "furniture_10801",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[10802] = {
		setNum = 999,
		describe = "用木板制作的简易路面，漫步其上享片刻悠闲。",
		name = "木制路面(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50135/prefab/pre_item_05_50135",
		bt = "",
		id = 10802,
		icon = "furniture_10802",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[10803] = {
		setNum = 999,
		describe = "用木板制作的简易路面，漫步其上享片刻悠闲。",
		name = "木制路面(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50136/prefab/pre_item_05_50136",
		bt = "",
		id = 10803,
		icon = "furniture_10803",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[20101] = {
		setNum = 1,
		describe = "温馨舒适的宅邸，感受这份沉稳与静谧吧~",
		name = "枫月馆",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50200/prefab/pre_item_05_50200",
		bt = "",
		id = 20101,
		icon = "furniture_20101",
		size = {
			22,
			22
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20201] = {
		setNum = 1,
		describe = "浸入温泉，放松身心，享受片刻的宁静。",
		name = "温泉浴场",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50201/prefab/pre_item_05_50201",
		bt = "",
		id = 20201,
		icon = "furniture_20201",
		size = {
			20,
			20
		},
		interact_point = {
			9,
			10
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20301] = {
		setNum = 999,
		describe = "欢迎闲坐、喝茶、逗狸猫~",
		name = "狸猫居",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50202/prefab/pre_item_05_50202",
		bt = "",
		id = 20301,
		icon = "furniture_20301",
		size = {
			3,
			3
		},
		interact_point = {
			11
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20302] = {
		setNum = 999,
		describe = "适合舞剑、跳舞或展示技艺，来露两手看看？",
		name = "松乐舞台",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50204/prefab/pre_item_05_50204",
		bt = "",
		id = 20302,
		icon = "furniture_20302",
		size = {
			5,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20303] = {
		setNum = 999,
		describe = "好想吃油豆腐啊……",
		name = "狐狸祠",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50215/prefab/pre_item_05_50215",
		bt = "",
		id = 20303,
		icon = "furniture_20303",
		size = {
			1,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20304] = {
		setNum = 999,
		describe = "食材准备完毕！来一顿丰盛的寿司大餐吧！",
		name = "寿司桌",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50216/prefab/pre_item_05_50216",
		bt = "",
		id = 20304,
		icon = "furniture_20304",
		size = {
			5,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20305] = {
		setNum = 999,
		describe = "典雅屏风，既可作为装饰，又可隔断空间 。",
		name = "屏风",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50217/prefab/pre_item_05_50217",
		bt = "",
		id = 20305,
		icon = "furniture_20305",
		size = {
			4,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20306] = {
		setNum = 999,
		describe = "茶道伞下，遮风挡雨，还能品茶哦~",
		name = "茶道伞下",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50225/prefab/pre_item_05_50225",
		bt = "",
		id = 20306,
		icon = "furniture_20306",
		size = {
			5,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20401] = {
		setNum = 999,
		describe = "荡来~荡去~~荡来~荡去~~",
		name = "枫树秋千",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50205/prefab/pre_item_05_50205",
		bt = "",
		id = 20401,
		icon = "furniture_20401",
		size = {
			4,
			4
		},
		interact_point = {
			12
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20402] = {
		setNum = 999,
		describe = "横劈？竖劈？斜着劈！",
		name = "练习竹排",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50206/prefab/pre_item_05_50206",
		bt = "",
		id = 20402,
		icon = "furniture_20402",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20403] = {
		setNum = 999,
		describe = "逍遥鱼儿游来游去，可别打扰它们哦~",
		name = "金鱼川",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 65,
		tech_id = 0,
		model = "island/item/05/50208/prefab/pre_item_05_50208",
		bt = "",
		id = 20403,
		icon = "furniture_20403",
		size = {
			6,
			4
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20404] = {
		setNum = 999,
		describe = "黑兔兔，白兔兔，黑白兔兔叠兔兔！",
		name = "黑兔兔",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50210/prefab/pre_item_05_50210",
		bt = "",
		id = 20404,
		icon = "furniture_20404",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20405] = {
		setNum = 999,
		describe = "白兔兔，黑兔兔，白黑兔兔靠兔兔！",
		name = "白兔兔",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50235/prefab/pre_item_05_50235",
		bt = "",
		id = 20405,
		icon = "furniture_20405",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20406] = {
		setNum = 999,
		describe = "想要礼物？好好许愿哦~",
		name = "许愿狸猫",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50211/prefab/pre_item_05_50211",
		bt = "",
		id = 20406,
		icon = "furniture_20406",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20407] = {
		setNum = 999,
		describe = "超大超呆萌！洗完澡可以趴上面哦！",
		name = "仰姿卡皮巴拉",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50212/prefab/pre_item_05_50212",
		bt = "",
		id = 20407,
		icon = "furniture_20407",
		size = {
			2,
			2
		},
		interact_point = {
			13
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20408] = {
		setNum = 999,
		describe = "仰姿卧姿随时切换，怎么舒服怎么靠~",
		name = "卧姿卡皮巴拉",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50236/prefab/pre_item_05_50236",
		bt = "",
		id = 20408,
		icon = "furniture_20408",
		size = {
			2,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20409] = {
		setNum = 999,
		describe = "红叶飘摇，宛若蝴蝶纷飞，让秋日的浪漫气息蔓延~",
		name = "浪漫红枫",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50227/prefab/pre_item_05_50227",
		bt = "",
		id = 20409,
		icon = "furniture_20409",
		size = {
			4,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20410] = {
		setNum = 999,
		describe = "棕叶纷纷扬扬飘落，给周围增添一份秋日的诗意与静谧~",
		name = "梧桐落叶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50228/prefab/pre_item_05_50228",
		bt = "",
		id = 20410,
		icon = "furniture_20410",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20411] = {
		setNum = 999,
		describe = "金黄扇叶飘落成堆，为庭院增添温暖与宁静的气息~",
		name = "银杏落叶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50229/prefab/pre_item_05_50229",
		bt = "",
		id = 20411,
		icon = "furniture_20411",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20412] = {
		setNum = 999,
		describe = "蘑菇之间也会抱团取暖呐~",
		name = "共生菌群",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50230/prefab/pre_item_05_50230",
		bt = "",
		id = 20412,
		icon = "furniture_20412",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20413] = {
		setNum = 999,
		describe = "岁月在树桩上留下痕迹，粗犷的纹理中透着自然的沧桑感。",
		name = "老树桩",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50231/prefab/pre_item_05_50231",
		bt = "",
		id = 20413,
		icon = "furniture_20413",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20414] = {
		setNum = 999,
		describe = "未经雕琢的松木桩，散发着淡淡的松香~",
		name = "松木桩",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50232/prefab/pre_item_05_50232",
		bt = "",
		id = 20414,
		icon = "furniture_20414",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20415] = {
		setNum = 999,
		describe = "一组错落有致的小树桩，仿佛从密林深处延伸而来。",
		name = "小树桩群",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50233/prefab/pre_item_05_50233",
		bt = "",
		id = 20415,
		icon = "furniture_20415",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20801] = {
		setNum = 999,
		describe = "土石小径蜿蜒其间，显露出未经修缮的自然之美~",
		name = "土石小径(小)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50240/prefab/pre_item_05_50240",
		bt = "",
		id = 20801,
		icon = "furniture_20801",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20802] = {
		setNum = 999,
		describe = "土石小径蜿蜒其间，显露出未经修缮的自然之美~",
		name = "土石小径(中)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50241/prefab/pre_item_05_50241",
		bt = "",
		id = 20802,
		icon = "furniture_20802",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[20803] = {
		setNum = 999,
		describe = "土石小径蜿蜒其间，显露出未经修缮的自然之美~",
		name = "土石小径(大)",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50242/prefab/pre_item_05_50242",
		bt = "",
		id = 20803,
		icon = "furniture_20803",
		size = {
			5,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30001] = {
		setNum = 999,
		describe = "传统石制庭院灯，常用于照亮庭园小径，营造宁静平和的夜间氛围。",
		name = "暖色石灯（小）",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50218/prefab/pre_item_05_50218",
		bt = "",
		id = 30001,
		icon = "furniture_30001",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[30002] = {
		setNum = 999,
		describe = "传统石制庭院灯，常用于照亮庭园小径，营造宁静平和的夜间氛围。 ",
		name = "暖色石灯（中）",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50222/prefab/pre_item_05_50222",
		bt = "",
		id = 30002,
		icon = "furniture_30002",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30003] = {
		setNum = 999,
		describe = "以兔子为造型的可爱夜灯，灯光柔和，兼具装饰与微弱的照明功能。",
		name = "兔兔夜灯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50220/prefab/pre_item_05_50220",
		bt = "",
		id = 30003,
		icon = "furniture_30003",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[30004] = {
		setNum = 999,
		describe = "传统纸制灯笼，提供柔和的范围照明，是营造夜间宁静氛围的经典元素。 ",
		name = "庭院纸灯 ",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50219/prefab/pre_item_05_50219",
		bt = "",
		id = 30004,
		icon = "furniture_30004",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30005] = {
		setNum = 999,
		describe = "一座简洁的拱形小木桥，用于跨越庭院中的池塘。",
		name = "枫渡小桥",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50213/prefab/pre_item_05_50213",
		bt = "",
		id = 30005,
		icon = "furniture_30005",
		size = {
			5,
			4
		},
		jump_page = {
			{
				"战术推演",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30006] = {
		setNum = 999,
		describe = "由坚固石材制成的庭院护栏，手摸上去凉丝丝的~",
		name = "石制护栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50268/prefab/pre_item_05_50268",
		bt = "",
		id = 30006,
		icon = "furniture_30006",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季II-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30007] = {
		setNum = 999,
		describe = "花朵样式的铁制围栏，兼具防护与装饰功能。",
		name = "铁制围栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50269/prefab/pre_item_05_50269",
		bt = "",
		id = 30007,
		icon = "furniture_30007",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季II-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30008] = {
		setNum = 999,
		describe = "庭院中的骨干景观树，提供四季不变的苍翠视野。",
		name = "云杉树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50272/prefab/pre_item_05_50272",
		bt = "",
		id = 30008,
		icon = "furniture_30008",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"开发季II-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30009] = {
		setNum = 999,
		describe = "经过精心修剪，呈现各类时髦造型的景观树木。",
		name = "景观绿树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50274/prefab/pre_item_05_50274",
		bt = "",
		id = 30009,
		icon = "furniture_30009",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季II-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30010] = {
		setNum = 999,
		describe = "色泽淡蓝呈五角星形的可爱花卉，适合装点花坛边缘或作为庭院的地被植物。",
		name = "蓝星花",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50275/prefab/pre_item_05_50275",
		bt = "",
		id = 30010,
		icon = "furniture_30010",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季II-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30101] = {
		setNum = 1,
		describe = "一座与花园融为一体的庭院式建筑，可在赏花之余进行聚会与休憩。",
		name = "谧静庭院",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50252/prefab/pre_item_05_50252",
		bt = "",
		id = 30101,
		icon = "furniture_30101",
		size = {
			22,
			22
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30201] = {
		setNum = 1,
		describe = "阳光透过玻璃顶洒落，四季鲜花在此静谧盛放。",
		name = "琉璃花房",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50251/prefab/pre_item_05_50251",
		bt = "island/nodecanvas/agora/agora_hide",
		id = 30201,
		icon = "furniture_30201",
		size = {
			20,
			20
		},
		interact_point = {
			14,
			15
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30301] = {
		setNum = 999,
		describe = "备好茶具，在此迎接今日的下午茶时间~",
		name = "午后凉亭",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50277/prefab/pre_item_05_50277",
		bt = "",
		id = 30301,
		icon = "furniture_30301",
		size = {
			6,
			6
		},
		interact_point = {
			16
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30302] = {
		setNum = 999,
		describe = "听说站在桥上许愿会有流星哦！",
		name = "星愿桥",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50256/prefab/pre_item_05_50256",
		bt = "",
		id = 30302,
		icon = "furniture_30302",
		size = {
			4,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
end)()
;(function()
	pg.base.island_furniture_template[30303] = {
		setNum = 999,
		describe = "由茂密绿植修剪而成的拱门，顶部悬挂一盏古典吊灯，用于照亮并装饰花园的入口。",
		name = "花园拱门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50265/prefab/pre_item_05_50265",
		bt = "",
		id = 30303,
		icon = "furniture_30303",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30304] = {
		setNum = 999,
		describe = "华丽的世界正向着所有人敞开！",
		name = "庭院大门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50266/prefab/pre_item_05_50266",
		bt = "",
		id = 30304,
		icon = "furniture_30304",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30305] = {
		setNum = 999,
		describe = "等待一场充满点心香气的午后茶话~",
		name = "庭院桌椅 ",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50263/prefab/pre_item_05_50263",
		bt = "",
		id = 30305,
		icon = "furniture_30305",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30401] = {
		setNum = 999,
		describe = "沐浴阳光，在向日葵丛中随风轻轻摇摆吧~",
		name = "花田秋千",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 50,
		model = "island/item/05/50253/prefab/pre_item_05_50253",
		bt = "",
		id = 30401,
		icon = "furniture_30401",
		size = {
			3,
			2
		},
		interact_point = {
			17
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30402] = {
		setNum = 999,
		describe = "投下一枚硬币，聆听水声与心愿的轻轻回响~",
		name = "祈愿喷泉",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 50,
		model = "island/item/05/50254/prefab/pre_item_05_50254",
		bt = "",
		id = 30402,
		icon = "furniture_30402",
		size = {
			7,
			6
		},
		interact_point = {
			18
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30403] = {
		setNum = 999,
		describe = "摸摸头，一天都会好心情！",
		name = "幸运啾啾雕塑",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 50,
		model = "island/item/05/50257/prefab/pre_item_05_50257",
		bt = "",
		id = 30403,
		icon = "furniture_30403",
		size = {
			2,
			2
		},
		interact_point = {
			19
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30404] = {
		setNum = 999,
		describe = "嘘——水盘边常有客来访，小心别惊扰它们~",
		name = "鸟浴浅池",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50267/prefab/pre_item_05_50267",
		bt = "",
		id = 30404,
		icon = "furniture_30404",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30405] = {
		setNum = 999,
		describe = "适合放松身心的古典浴池，要过来试试水温吗~",
		name = "古典浴池",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50271/prefab/pre_item_05_50271",
		bt = "",
		id = 30405,
		icon = "furniture_30405",
		size = {
			5,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30406] = {
		setNum = 999,
		describe = "被蝴蝶眷恋的花丛，随时定格春日一瞬~",
		name = "蝶栖花坛",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50255/prefab/pre_item_05_50255",
		bt = "",
		id = 30406,
		icon = "furniture_30406",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30407] = {
		setNum = 999,
		describe = "摘一捧金灿灿的向日葵，把阳光带进屋里吧~",
		name = "向日葵花束",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50273/prefab/pre_item_05_50273",
		bt = "",
		id = 30407,
		icon = "furniture_30407",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30408] = {
		setNum = 999,
		describe = "柱身刻满古典纹样，静静诉说往昔时光",
		name = "古典石柱",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50258/prefab/pre_item_05_50258",
		bt = "",
		id = 30408,
		icon = "furniture_30408",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30409] = {
		setNum = 999,
		describe = "几乎完全破损的块状残骸，另一段沉默的见证者。",
		name = "石柱残骸（小）",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50260/prefab/pre_item_05_50260",
		bt = "",
		id = 30409,
		icon = "furniture_30409",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30410] = {
		setNum = 999,
		describe = "仅剩半截的破损石柱，残留些许昔日的雕痕。",
		name = "石柱残骸（中）",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50259/prefab/pre_item_05_50259",
		bt = "",
		id = 30410,
		icon = "furniture_30410",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30411] = {
		setNum = 999,
		describe = "昔日损毁的柱身，如今已成为小动物的临时居所。",
		name = "石柱残骸（倒）",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50261/prefab/pre_item_05_50261",
		bt = "",
		id = 30411,
		icon = "furniture_30411",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30412] = {
		setNum = 999,
		describe = "仅剩框架的石门残骸，仿佛仍通向某个失落的秘境。",
		name = "石门残骸",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50262/prefab/pre_item_05_50262",
		bt = "",
		id = 30412,
		icon = "furniture_30412",
		size = {
			4,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30413] = {
		setNum = 999,
		describe = "超大号花瓶！庭院最气派的风景！",
		name = "装饰花瓶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50264/prefab/pre_item_05_50264",
		bt = "",
		id = 30413,
		icon = "furniture_30413",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30414] = {
		setNum = 999,
		describe = "复古街灯照亮石板小径，温暖光芒守护每夜安宁。",
		name = "复古庭院灯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50270/prefab/pre_item_05_50270",
		bt = "",
		id = 30414,
		icon = "furniture_30414",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30415] = {
		setNum = 999,
		describe = "整齐栽种于庭院道路两侧的观赏花丛。",
		name = "景观花丛",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50276/prefab/pre_item_05_50276",
		bt = "",
		id = 30415,
		icon = "furniture_30415",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30416] = {
		setNum = 999,
		describe = "经过精心设计与打理的花圃，展现出规整的园艺美感。",
		name = "景观花圃",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50278/prefab/pre_item_05_50278",
		bt = "",
		id = 30416,
		icon = "furniture_30416",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30801] = {
		setNum = 999,
		describe = "由大小不一的天然石材铺砌而成的庭院路面，坚固耐磨~",
		name = "石制路面（小）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50279/prefab/pre_item_05_50279",
		bt = "",
		id = 30801,
		icon = "furniture_30801",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30802] = {
		setNum = 999,
		describe = "由大小不一的天然石材铺砌而成的庭院路面，坚固耐磨~",
		name = "石制路面（中）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50280/prefab/pre_item_05_50280",
		bt = "",
		id = 30802,
		icon = "furniture_30802",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[30803] = {
		setNum = 999,
		describe = "由大小不一的天然石材铺砌而成的庭院路面，坚固耐磨~",
		name = "石制路面（大）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50282/prefab/pre_item_05_50282",
		bt = "",
		id = 30803,
		icon = "furniture_30803",
		size = {
			5,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40002] = {
		setNum = 999,
		describe = "用竹子制成的长凳，清凉透气，适合夏夜纳凉小坐。",
		name = "竹子长凳",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50226/prefab/pre_item_05_50226",
		bt = "",
		id = 40002,
		icon = "furniture_40002",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40004] = {
		setNum = 999,
		describe = "简朴的木制院门，热闹与安静的分界线。",
		name = "木制院门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50214/prefab/pre_item_05_50214",
		bt = "",
		id = 40004,
		icon = "furniture_40004",
		size = {
			6,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40005] = {
		setNum = 999,
		describe = "探头往里看，好像能听见很久以前的水声。",
		name = "石制古井",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50221/prefab/pre_item_05_50221",
		bt = "",
		id = 40005,
		icon = "furniture_40005",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40006] = {
		setNum = 999,
		describe = "天然石材堆砌的矮墙，既分隔空间，又保持通透。",
		name = "石制矮墙",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50223/prefab/pre_item_05_50223",
		bt = "",
		id = 40006,
		icon = "furniture_40006",
		size = {
			2,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40007] = {
		setNum = 999,
		describe = "细木条编成的栅栏，质朴自然。",
		name = "木制栅栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50224/prefab/pre_item_05_50224",
		bt = "",
		id = 40007,
		icon = "furniture_40007",
		size = {
			1,
			1
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40101] = {
		setNum = 1,
		describe = "矗立于乐园中央的童话城堡，是每段奇妙旅程的目的地。",
		name = "童话城堡",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50150/prefab/pre_item_05_50150",
		bt = "",
		id = 40101,
		icon = "furniture_40101",
		size = {
			22,
			22
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40201] = {
		setNum = 1,
		describe = "感受云端坠落的快感，体验失重瞬间的刺激。",
		name = "云端坠落塔",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50153/prefab/pre_item_05_50153",
		bt = "",
		id = 40201,
		icon = "furniture_40201",
		size = {
			23,
			19
		},
		interact_point = {
			20
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40301] = {
		setNum = 999,
		describe = "充满童话风趣的彩色拱门，穿过它就像是走进了童话世界。",
		name = "彩虹拱门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50166/prefab/pre_item_05_50166",
		bt = "",
		id = 40301,
		icon = "furniture_40301",
		size = {
			12,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40302] = {
		setNum = 999,
		describe = "进入梦幻游乐园，烦恼通通扔外面~",
		name = "游乐园大门",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50151/prefab/pre_item_05_50151",
		bt = "",
		id = 40302,
		icon = "furniture_40302",
		size = {
			5,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40303] = {
		setNum = 999,
		describe = "随处可见的白色铸铁长椅，花纹精致，方便游客随时坐下休息。",
		name = "休憩时光",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50171/prefab/pre_item_05_50171",
		bt = "",
		id = 40303,
		icon = "furniture_40303",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40304] = {
		setNum = 999,
		describe = "弯月造型的座椅，适合躺着看星星，或坐着发呆。",
		name = "弯月小憩",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50164/prefab/pre_item_05_50164",
		bt = "",
		id = 40304,
		icon = "furniture_40304",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40401] = {
		setNum = 999,
		describe = "色彩斑斓的木马随音乐旋转升降，承载着最经典的游园记忆。",
		name = "旋转木马",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50159/prefab/pre_item_05_50159",
		bt = "",
		id = 40401,
		icon = "furniture_40401",
		size = {
			7,
			5
		},
		interact_point = {
			21
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40402] = {
		setNum = 999,
		describe = "坐进彩色咖啡杯里自由旋转，晕乎乎也是快乐的一部分~",
		name = "旋转咖啡杯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50160/prefab/pre_item_05_50160",
		bt = "",
		id = 40402,
		icon = "furniture_40402",
		size = {
			5,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40403] = {
		setNum = 999,
		describe = "从高处滑入清凉的海浪，水花四溅的快乐无与伦比。",
		name = "浪花滑梯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50154/prefab/pre_item_05_50154",
		bt = "",
		id = 40403,
		icon = "furniture_40403",
		size = {
			7,
			11
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40404] = {
		setNum = 999,
		describe = "巨大的咖啡杯升至云端，将众人的欢笑带向整片天空。",
		name = "咖啡摩天轮",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50152/prefab/pre_item_05_50152",
		bt = "",
		id = 40404,
		icon = "furniture_40404",
		size = {
			6,
			3
		},
		interact_point = {
			22
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40405] = {
		setNum = 999,
		describe = "白色小鸭造型的游船，在水面晃晃悠悠，童趣十足。",
		name = "鸭鸭游船",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 50,
		model = "island/item/05/50170/prefab/pre_item_05_50170",
		bt = "",
		id = 40405,
		icon = "furniture_40405",
		size = {
			3,
			3
		},
		interact_point = {
			23
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40406] = {
		setNum = 999,
		describe = "星星造型的装饰摆件，像一颗从天空坠落的星辰。",
		name = "星星摆件",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50165/prefab/pre_item_05_50165",
		bt = "",
		id = 40406,
		icon = "furniture_40406",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40407] = {
		setNum = 999,
		describe = "圆滚滚的充气泡泡里，可爱的小玩偶们正安静地睡着觉呢~",
		name = "玩偶泡泡",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50175/prefab/pre_item_05_50175",
		bt = "",
		id = 40407,
		icon = "furniture_40407",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40408] = {
		setNum = 999,
		describe = "听说摸摸小马的翅膀，愿望就会实现哦~",
		name = "小马摆件",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50177/prefab/pre_item_05_50177",
		bt = "",
		id = 40408,
		icon = "furniture_40408",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40409] = {
		setNum = 999,
		describe = "快上来，云端专线就要出发了~",
		name = "小马热气球",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50174/prefab/pre_item_05_50174",
		bt = "",
		id = 40409,
		icon = "furniture_40409",
		size = {
			5,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40410] = {
		setNum = 999,
		describe = "路灯上的星星变换着颜色，为夜路增添一抹梦幻色彩。",
		name = "星星路灯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50162/prefab/pre_item_05_50162",
		bt = "",
		id = 40410,
		icon = "furniture_40410",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40411] = {
		setNum = 999,
		describe = "城堡向右，游船向左，跟随指示，不会迷路~",
		name = "乐园指示牌",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50167/prefab/pre_item_05_50167",
		bt = "",
		id = 40411,
		icon = "furniture_40411",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40412] = {
		setNum = 999,
		describe = "该景点转为拍照设计，摆个pose，将笑容定格在大头贴里吧~",
		name = "咔嚓驿站",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50161/prefab/pre_item_05_50161",
		bt = "",
		id = 40412,
		icon = "furniture_40412",
		size = {
			4,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40413] = {
		setNum = 999,
		describe = "高高~低低~起起~落落~",
		name = "跷跷板",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50163/prefab/pre_item_05_50163",
		bt = "",
		id = 40413,
		icon = "furniture_40413",
		size = {
			4,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40414] = {
		setNum = 999,
		describe = "粉色玫瑰缠绕着白色栅栏，靠近便能闻到甜蜜的玫瑰花香。",
		name = "玫瑰栅栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50172/prefab/pre_item_05_50172",
		bt = "",
		id = 40414,
		icon = "furniture_40414",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40415] = {
		setNum = 999,
		describe = "五颜六色的气球系在栏杆上，像是在列队欢迎游人一般。",
		name = "气球栏杆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50169/prefab/pre_item_05_50169",
		bt = "",
		id = 40415,
		icon = "furniture_40415",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40416] = {
		setNum = 999,
		describe = "叶片呈粉色的枫树，为乐园增添了一抹梦幻色彩",
		name = "乐园粉枫",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50178/prefab/pre_item_05_50178",
		bt = "",
		id = 40416,
		icon = "furniture_40416",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40417] = {
		setNum = 999,
		describe = "挂着糖果与星星的粉色松树，是乐园里最甜的风景线。",
		name = "星冠糖果树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50155/prefab/pre_item_05_50155",
		bt = "",
		id = 40417,
		icon = "furniture_40417",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40418] = {
		setNum = 999,
		describe = "像是从童话书里长出来的糖果树，树顶的月亮正微微泛着暖光。",
		name = "月亮糖果树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50156/prefab/pre_item_05_50156",
		bt = "",
		id = 40418,
		icon = "furniture_40418",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40419] = {
		setNum = 999,
		describe = "白色雕花围栏环绕着成片粉色的郁金香，如一幅精致的油画。",
		name = "郁金香花圃",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50157/prefab/pre_item_05_50157",
		bt = "",
		id = 40419,
		icon = "furniture_40419",
		size = {
			1,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40420] = {
		setNum = 999,
		describe = "被修剪成兔兔造型的花圃，种的是花，长出来的是可爱~",
		name = "兔兔花圃",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50158/prefab/pre_item_05_50158",
		bt = "",
		id = 40420,
		icon = "furniture_40420",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[40801] = {
		setNum = 999,
		describe = "彩色地砖拼出格子图案，每一步都像是踩在棋盘上移动~",
		name = "花格地砖（小）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50194/prefab/pre_item_05_50194",
		bt = "",
		id = 40801,
		icon = "furniture_40801",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40802] = {
		setNum = 999,
		describe = "彩色地砖拼出格子图案，每一步都像是踩在棋盘上移动~",
		name = "花格地砖（中）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50195/prefab/pre_item_05_50195",
		bt = "",
		id = 40802,
		icon = "furniture_40802",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[40803] = {
		setNum = 999,
		describe = "彩色地砖拼出格子图案，每一步都像是踩在棋盘上移动~",
		name = "花格地砖（大）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50196/prefab/pre_item_05_50196",
		bt = "",
		id = 40803,
		icon = "furniture_40803",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[50173] = {
		setNum = 999,
		describe = "洁白干净的金属栏杆，适合倚靠或拍照。",
		name = "白漆铁栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50173/prefab/pre_item_05_50173",
		bt = "",
		id = 50173,
		icon = "furniture_50173",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"开发季IV-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50176] = {
		setNum = 999,
		describe = "木头小马配弹簧底座，骑上去就化身西部牛仔~",
		name = "欢乐小马",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50176/prefab/pre_item_05_50176",
		bt = "",
		id = 50176,
		icon = "furniture_50176",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"开发季IV-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50179] = {
		setNum = 999,
		describe = "树冠如粉色云朵，风来时花瓣飘落显得异常浪漫。",
		name = "樱花树",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50179/prefab/pre_item_05_50179",
		bt = "",
		id = 50179,
		icon = "furniture_50179",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季IV-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50203] = {
		setNum = 999,
		describe = "石桌上摆放着未完成的棋局，似乎在等某个有缘人完成它。",
		name = "围棋石座",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50203/prefab/pre_item_05_50203",
		bt = "",
		id = 50203,
		icon = "furniture_50203",
		size = {
			4,
			2
		},
		jump_page = {
			{
				"开发季IV-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50207] = {
		setNum = 999,
		describe = "摆满花盆和园艺工具的小木桌，是园丁最顺手的操作台。",
		name = "园艺木桌",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50207/prefab/pre_item_05_50207",
		bt = "",
		id = 50207,
		icon = "furniture_50207",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"开发季IV-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50234] = {
		setNum = 999,
		describe = "简朴的竹篱笆，透着一股田园气息。",
		name = "竹篱笆",
		type = 4,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50234/prefab/pre_item_05_50234",
		bt = "",
		id = 50234,
		icon = "furniture_50234",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50300] = {
		setNum = 999,
		describe = "由搁浅的木船改造而成的驿站小屋，在小镇中相当引人注目。",
		name = "船屋驿站",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50300/prefab/pre_item_05_50300",
		bt = "",
		id = 50300,
		icon = "furniture_50300",
		size = {
			13,
			17
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50301] = {
		setNum = 999,
		describe = "用杂物堆砌而成的简易靶场，是“预备牛仔”测试弹弓准度的地方。",
		name = "简易靶场",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50301/prefab/pre_item_05_50301",
		bt = "",
		id = 50301,
		icon = "furniture_50301",
		size = {
			22,
			26
		},
		interact_point = {
			24
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50302] = {
		setNum = 999,
		describe = "粗木条钉成的单人牢笼，勉强能塞一个人进去。",
		name = "单人牢笼",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50302/prefab/pre_item_05_50302",
		bt = "",
		id = 50302,
		icon = "furniture_50302",
		size = {
			4,
			4
		},
		interact_point = {
			25
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50304] = {
		setNum = 999,
		describe = "慢节奏生活的标志，适合发呆或小憩。",
		name = "悠闲摇摇椅",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 20,
		model = "island/item/05/50304/prefab/pre_item_05_50304",
		bt = "",
		id = 50304,
		icon = "furniture_50304",
		size = {
			1,
			1
		},
		interact_point = {
			26
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50305] = {
		setNum = 999,
		describe = "穿梭于荒野的运输车，支撑着整个小镇的运转。",
		name = "流动杂货车",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 50,
		tech_id = 0,
		model = "island/item/05/50305/prefab/pre_item_05_50305",
		bt = "",
		id = 50305,
		icon = "furniture_50305",
		size = {
			4,
			4
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50306] = {
		setNum = 999,
		describe = "夜晚最温暖的地方，故事和歌声在此交织。",
		name = "夜话篝火堆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 50,
		model = "island/item/05/50306/prefab/pre_item_05_50306",
		bt = "",
		id = 50306,
		icon = "furniture_50306",
		size = {
			9,
			9
		},
		interact_point = {
			27
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50307] = {
		setNum = 999,
		describe = "蔬菜筐和杂物堆在一起，翻一翻说不定能找到惊喜。",
		name = "果蔬杂货堆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50307/prefab/pre_item_05_50307",
		bt = "",
		id = 50307,
		icon = "furniture_50307",
		size = {
			5,
			4
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50308] = {
		setNum = 999,
		describe = "酒馆里最常见的摆设，飘散着麦芽的香气。",
		name = "橡木酒桶",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50308/prefab/pre_item_05_50308",
		bt = "",
		id = 50308,
		icon = "furniture_50308",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50309] = {
		setNum = 999,
		describe = "昏黄的灯光，为夜归的人指引方向。",
		name = "街角路灯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50309/prefab/pre_item_05_50309",
		bt = "",
		id = 50309,
		icon = "furniture_50309",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50310] = {
		setNum = 999,
		describe = "可以加炭的火炉，是寒冬里的温暖依靠。",
		name = "温暖火炉",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50310/prefab/pre_item_05_50310",
		bt = "",
		id = 50310,
		icon = "furniture_50310",
		size = {
			4,
			4
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50311] = {
		setNum = 999,
		describe = "铁锤与铁砧的碰撞，火焰与金属的交响。",
		name = "铁砧与锤",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50311/prefab/pre_item_05_50311",
		bt = "",
		id = 50311,
		icon = "furniture_50311",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50312] = {
		setNum = 999,
		describe = "贴满通缉令和告示的木牌，是小镇的信息中心。",
		name = "小镇公告栏",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50312/prefab/pre_item_05_50312",
		bt = "",
		id = 50312,
		icon = "furniture_50312",
		size = {
			4,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50313] = {
		setNum = 999,
		describe = "印着小镇标志的木制大门，欢迎每一位来客。",
		name = "小镇大门",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50313/prefab/pre_item_05_50313",
		bt = "",
		id = 50313,
		icon = "furniture_50313",
		size = {
			5,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50314] = {
		setNum = 999,
		describe = "用摇杆控制小鼠的升降，是小镇中最滑稽的娱乐设施。",
		name = "鼠鼠吊笼",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50314/prefab/pre_item_05_50314",
		bt = "",
		id = 50314,
		icon = "furniture_50314",
		size = {
			4,
			2
		},
		interact_point = {
			28
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50315] = {
		setNum = 999,
		describe = "已超过使用年限的风车塔，每次转动都会响起吱呀吱呀的声音。",
		name = "吱呀风车塔",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50315/prefab/pre_item_05_50315",
		bt = "",
		id = 50315,
		icon = "furniture_50315",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50316] = {
		setNum = 999,
		describe = "由原木打磨而成的栏杆，简单实用地划分着区域。",
		name = "原木栏杆",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50316/prefab/pre_item_05_50316",
		bt = "",
		id = 50316,
		icon = "furniture_50316",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50318] = {
		setNum = 999,
		describe = "曾经运送矿石的铁轨，如今只余锈迹和回忆。",
		name = "废弃铁轨",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50318/prefab/pre_item_05_50318",
		bt = "",
		id = 50318,
		icon = "furniture_50318",
		size = {
			1,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50319] = {
		setNum = 999,
		describe = "木制的马匹雕像，用作店铺招牌或纯粹装饰。",
		name = "木马雕像",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50319/prefab/pre_item_05_50319",
		bt = "",
		id = 50319,
		icon = "furniture_50319",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50320] = {
		setNum = 999,
		describe = "圆滚滚的干草垛，散发着田野的清香。",
		name = "干草垛",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50320/prefab/pre_item_05_50320",
		bt = "",
		id = 50320,
		icon = "furniture_50320",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50321] = {
		setNum = 999,
		describe = "被风吹着到处翻滚的干草团，是西部独有的风景。",
		name = "风滚草",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50321/prefab/pre_item_05_50321",
		bt = "",
		id = 50321,
		icon = "furniture_50321",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50322] = {
		setNum = 999,
		describe = "西部荒原最常见的植物，顽强而孤独。",
		name = "荒原仙人掌",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50322/prefab/pre_item_05_50322",
		bt = "",
		id = 50322,
		icon = "furniture_50322",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50325] = {
		setNum = 999,
		describe = "风沙中依然高耸挺立的杉树，是旅人辨认方向的标志。",
		name = "高耸冷杉",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 150,
		tech_id = 0,
		model = "island/item/05/50325/prefab/pre_item_05_50325",
		bt = "",
		id = 50325,
		icon = "furniture_50325",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50347] = {
		setNum = 999,
		describe = "粗犷风格的地砖铺陈在沙地上，像是把西部片里的街道搬到了脚下~",
		name = "荒野地砖（小）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50347/prefab/pre_item_05_50347",
		bt = "",
		id = 50347,
		icon = "furniture_50347",
		size = {
			2,
			2
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[50348] = {
		setNum = 999,
		describe = "粗犷风格的地砖铺陈在沙地上，像是把西部片里的街道搬到了脚下~",
		name = "荒野地砖（中）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50348/prefab/pre_item_05_50348",
		bt = "",
		id = 50348,
		icon = "furniture_50348",
		size = {
			3,
			3
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[50349] = {
		setNum = 999,
		describe = "粗犷风格的地砖铺陈在沙地上，像是把西部片里的街道搬到了脚下~",
		name = "荒野地砖（大）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50349/prefab/pre_item_05_50349",
		bt = "",
		id = 50349,
		icon = "furniture_50349",
		size = {
			5,
			5
		},
		jump_page = {}
	}
	pg.base.island_furniture_template[50350] = {
		setNum = 1,
		describe = "以熊猫纹样和竹林装饰打造的会馆，是岛上颇具辨识度的休憩据点。",
		name = "熊猫竹苑馆",
		type = 1,
		hierarchy = 5,
		rarity = 4,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50350/prefab/pre_item_05_50350",
		bt = "",
		id = 50350,
		icon = "furniture_50350",
		size = {
			22,
			19
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50351] = {
		setNum = 1,
		describe = "融入熊猫爪印与竹伞装饰的比武台，适合举办一场气氛轻松的切磋赛。",
		name = "熊猫比武台",
		type = 2,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 0,
		model = "island/item/05/50351/prefab/pre_item_05_50351",
		bt = "",
		id = 50351,
		icon = "furniture_50351",
		size = {
			13,
			13
		},
		interact_point = {
			29
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50352] = {
		setNum = 999,
		describe = "铺着熊猫软垫的琴榻，随手拨几下，也许就能弹出一段软乎乎的旋律~",
		name = "熊猫琴榻",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 20,
		model = "island/item/05/50352/prefab/pre_item_05_50352",
		bt = "",
		id = 50352,
		icon = "furniture_50352",
		size = {
			3,
			3
		},
		interact_point = {
			30
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50353] = {
		setNum = 999,
		describe = "带有熊猫元素的练功木桩，可用来活动筋骨、测试招式力度。",
		name = "练功木桩",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50353/prefab/pre_item_05_50353",
		bt = "",
		id = 50353,
		icon = "furniture_50353",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50354] = {
		setNum = 999,
		describe = "古朴的石灯透出柔和的光晕，为庭院添上一点沉静气氛。",
		name = "青石小灯",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50354/prefab/pre_item_05_50354",
		bt = "",
		id = 50354,
		icon = "furniture_50354",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50355] = {
		setNum = 999,
		describe = "高低错落的竹筒组成桩阵，可借此练习步法、平衡感和反应速度。",
		name = "修行桩阵",
		type = 3,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50370/prefab/pre_item_05_50370",
		bt = "",
		id = 50355,
		icon = "furniture_50355",
		size = {
			7,
			7
		},
		interact_point = {
			31,
			32
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50356] = {
		setNum = 999,
		describe = "圆润可爱的石狮装饰，威风里带着一点亲切感。",
		name = "福气石狮",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		interact_point = "",
		prosperity = 0,
		capacityCost = 40,
		tech_id = 0,
		model = "island/item/05/50367/prefab/pre_item_05_50367",
		bt = "",
		id = 50356,
		icon = "furniture_50356",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50357] = {
		setNum = 999,
		describe = "融入熊猫爪印和竹叶造型的迎宾门，走过时总觉得会被热情欢迎~",
		name = "熊猫迎宾门",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50368/prefab/pre_item_05_50368",
		bt = "",
		id = 50357,
		icon = "furniture_50357",
		size = {
			5,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50358] = {
		setNum = 999,
		describe = "花枝、画卷与浅池组合成的小型造景，清新可爱的氛围十分醒目。",
		name = "花池小景",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 40,
		tech_id = 0,
		model = "island/item/05/50369/prefab/pre_item_05_50369",
		bt = "",
		id = 50358,
		icon = "furniture_50358",
		size = {
			4,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50359] = {
		setNum = 999,
		describe = "外形可爱的丹炉装饰，升起的轻烟让人忍不住好奇里面有什么~",
		name = "青玄丹炉",
		type = 4,
		hierarchy = 5,
		rarity = 3,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 60,
		model = "island/item/05/50371/prefab/pre_item_05_50371",
		bt = "",
		id = 50359,
		icon = "furniture_50359",
		size = {
			9,
			9
		},
		interact_point = {
			33
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50360] = {
		setNum = 999,
		describe = "圆滚滚的熊猫主题摆件，憨态可掬，十分讨喜。",
		name = "团团摆件",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50372/prefab/pre_item_05_50372",
		bt = "",
		id = 50360,
		icon = "furniture_50360",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50361] = {
		setNum = 999,
		describe = "绘有竹影纹样的屏风，可用来分隔空间，也能作为雅致背景。",
		name = "竹影屏风",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50373/prefab/pre_item_05_50373",
		bt = "",
		id = 50361,
		icon = "furniture_50361",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50362] = {
		setNum = 999,
		describe = "摆在庭院中的未完成棋局，适合在休息时与同伴慢慢对弈。",
		name = "半分棋阵",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50375/prefab/pre_item_05_50375",
		bt = "",
		id = 50362,
		icon = "furniture_50362",
		size = {
			8,
			8
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
end)()
;(function()
	pg.base.island_furniture_template[50364] = {
		setNum = 999,
		describe = "熊猫爪印样式的令旗，为演武和活动区域增添几分仪式感。",
		name = "熊猫令旗",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50357/prefab/pre_item_05_50357",
		bt = "",
		id = 50364,
		icon = "furniture_50363",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50365] = {
		setNum = 999,
		describe = "色泽清亮的水缸装饰，朴素实用的造型中带着一点生活气。",
		name = "青釉水缸",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50355/prefab/pre_item_05_50355",
		bt = "",
		id = 50365,
		icon = "furniture_50365",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50366] = {
		setNum = 999,
		describe = "熊猫小团子在水池中嬉闹，水面波光晃动，看起来清爽又可爱~",
		name = "熊猫戏水池",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50356/prefab/pre_item_05_50356",
		bt = "",
		id = 50366,
		icon = "furniture_50366",
		size = {
			3,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50367] = {
		setNum = 999,
		describe = "青竹造型的装饰摆件，能为整体布置增添一抹自然绿意。",
		name = "青竹摆件",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50358/prefab/pre_item_05_50358",
		bt = "",
		id = 50367,
		icon = "furniture_50367",
		size = {
			3,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50368] = {
		setNum = 999,
		describe = "熊猫造型的街灯，灯光亮起时像一颗暖乎乎的团子。",
		name = "团团街灯",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50359/prefab/pre_item_05_50359",
		bt = "",
		id = 50368,
		icon = "furniture_50368",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50369] = {
		setNum = 999,
		describe = "戴斗笠、系披风，圆滚滚的身形带着几分侠气。",
		name = "熊猫侠客 ",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 40,
		tech_id = 0,
		model = "island/item/05/50362/prefab/pre_item_05_50362",
		bt = "",
		id = 50369,
		icon = "furniture_50369",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季V-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50370] = {
		setNum = 999,
		describe = "石材雕成的象棋装饰，厚重质感中带着几分闲趣。",
		name = "石制象棋",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50360/prefab/pre_item_05_50360",
		bt = "",
		id = 50370,
		icon = "furniture_50370",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50371] = {
		setNum = 999,
		describe = "封存佳酿的酒坛，靠近时仿佛能闻到淡淡竹香。",
		name = "竹香酒坛",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50361/prefab/pre_item_05_50361",
		bt = "",
		id = 50371,
		icon = "furniture_50371",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50372] = {
		setNum = 999,
		describe = "四季常青的竹子，为庭院带来清幽自然的气息。",
		name = "四季青竹",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50377/prefab/pre_item_05_50377",
		bt = "",
		id = 50372,
		icon = "furniture_50372",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50373] = {
		setNum = 999,
		describe = "刚冒出头的竹笋，是熊猫们相当中意的食物。",
		name = "新鲜竹笋",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50363/prefab/pre_item_05_50363",
		bt = "",
		id = 50373,
		icon = "furniture_50373",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50374] = {
		setNum = 999,
		describe = "由青竹与绳结组合成的围栏装饰，清爽配色让整体更有自然气息。",
		name = "竹节围栏",
		type = 3,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 40,
		tech_id = 0,
		model = "island/item/05/50364/prefab/pre_item_05_50364",
		bt = "",
		id = 50374,
		icon = "furniture_50374",
		size = {
			1,
			1
		},
		jump_page = {
			{
				"开发季V-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50375] = {
		setNum = 999,
		describe = "带有浅色苔痕的青石装饰，圆润石形显得自然又耐看。",
		name = "青石摆件",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50365/prefab/pre_item_05_50365",
		bt = "",
		id = 50375,
		icon = "furniture_50375",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"开发季V-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50376] = {
		setNum = 999,
		describe = "几块青石错落组合而成的装饰，苔色点缀让造型更添生趣。",
		name = "叠石摆件",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 20,
		tech_id = 0,
		model = "island/item/05/50366/prefab/pre_item_05_50366",
		bt = "",
		id = 50376,
		icon = "furniture_50376",
		size = {
			2,
			1
		},
		jump_page = {
			{
				"开发季V-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50377] = {
		setNum = 999,
		describe = "趴成一团的熊猫造型装饰，慵懒姿态看起来格外松弛。",
		name = "趴趴熊猫",
		type = 4,
		hierarchy = 5,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 60,
		tech_id = 0,
		model = "island/item/05/50376/prefab/pre_item_05_50376",
		bt = "",
		id = 50377,
		icon = "furniture_50377",
		size = {
			6,
			4
		},
		jump_page = {
			{
				"开发季V-累积PT",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50380] = {
		setNum = 999,
		describe = "细密竹叶铺成的清新地砖，仿佛把一小片竹林绿意留在了脚下~ ",
		name = "竹林地砖（小）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50380/prefab/pre_item_05_50380",
		bt = "",
		id = 50380,
		icon = "furniture_50380",
		size = {
			2,
			2
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50381] = {
		setNum = 999,
		describe = "细密竹叶铺成的清新地砖，仿佛把一小片竹林绿意留在了脚下~ ",
		name = "竹林地砖（中）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50381/prefab/pre_item_05_50381",
		bt = "",
		id = 50381,
		icon = "furniture_50381",
		size = {
			3,
			3
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50382] = {
		setNum = 999,
		describe = "细密竹叶铺成的清新地砖，仿佛把一小片竹林绿意留在了脚下~ ",
		name = "竹林地砖（大）",
		type = 8,
		hierarchy = 6,
		rarity = 2,
		interact_point = "",
		prosperity = 0,
		capacityCost = 0,
		tech_id = 0,
		model = "island/item/05/50382/prefab/pre_item_05_50382",
		bt = "",
		id = 50382,
		icon = "furniture_50382",
		size = {
			5,
			5
		},
		jump_page = {
			{
				"星彩奖",
				{}
			}
		}
	}
	pg.base.island_furniture_template[50385] = {
		setNum = 999,
		describe = "造型简洁的跑步机，随时随地都能跑上几步，挥洒汗水。",
		name = "KEEP跑步机",
		type = 3,
		hierarchy = 5,
		rarity = 4,
		tech_id = 0,
		prosperity = 0,
		capacityCost = 20,
		model = "island/item/05/50385/prefab/pre_item_05_50385",
		bt = "",
		id = 50385,
		icon = "furniture_50385",
		size = {
			2,
			2
		},
		interact_point = {
			34
		},
		jump_page = {}
	}
end)()
