pg = pg or {}
pg.soundstory_template = rawget(pg, "soundstory_template") or setmetatable({
	__name = "soundstory_template"
}, confNEO)
pg.soundstory_template.all = {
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
	24,
	25,
	26,
	27,
	28,
	29,
	30,
	31
}
pg.base = pg.base or {}
pg.base.soundstory_template = {}

;(function()
	pg.base.soundstory_template[1] = {
		story_pic = "",
		name = "悠然茶室 ",
		story_resource_CN = "soundStory1_CN",
		audition_resource_CN = "ss-50601-1",
		CV_JP = "石见 舞菜香",
		audition_text = "指挥官，今日的茶室已经由镇海预定了，借着这个机会一起休息一下吧。 ",
		id = 1,
		ship_id = 50601,
		audition_resource_JP = "ss-50601-2",
		CV_CN = "龟娘",
		overview = "受到镇海的邀请 \n与她一起共赴茶室度过愉快的闲暇时光 \n茶香阵阵，她递上茶盏，心中的话语只对你倾诉",
		captions_color = "#4a383e",
		story_resource_JP = "soundStory1_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[2] = {
		story_pic = "",
		name = "碧海阳光",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "近藤 玲奈",
		audition_text = "呼，真开心呀♪嘿嘿，有点不小心闹过头了呢。有多久没在海边像这样玩的这么开心了呢？ ",
		story_resource_CN = "",
		ship_id = 31901,
		audition_resource_JP = "ss-31901-1",
		id = 2,
		CV_CN = "",
		overview = "“指挥官喜欢大海吗，樫我很喜欢哦！” \n和樫一起享受碧海阳光 \n冰凉的海水也无法掩盖她炽热的内心",
		captions_color = "#2e78d0",
		story_resource_JP = "soundStory2_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[3] = {
		story_pic = "",
		name = "枕边心跳",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "木野 日菜",
		audition_text = "这里能感受到指挥官的气息呢，再靠近指挥官一些吧…… ",
		story_resource_CN = "",
		ship_id = 20135,
		audition_resource_JP = "ss-20135-1",
		id = 3,
		CV_CN = "",
		overview = "少女的气息如轻风拂面 \n想要陪在指挥官身边的思绪 \n都化作了枕边的轻声细语",
		captions_color = "#365676",
		story_resource_JP = "soundStory3_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[4] = {
		story_pic = "",
		name = "融化于舌尖的甜美",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "富田 美忧",
		audition_text = "是在摩天轮顶端的约定俗成哦♪我会为Honey创造最美好的回忆。",
		story_resource_CN = "",
		ship_id = 10517,
		audition_resource_JP = "ss-10517-1",
		id = 4,
		CV_CN = "",
		overview = "摩天轮、冰淇淋以及比冰淇淋更加甜美的花园。",
		captions_color = "#543315",
		story_resource_JP = "soundStory4_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[5] = {
		story_pic = "",
		name = "至高的嘉奖",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "井上 穗乃花",
		audition_text = "来，好好放松一下吧？没有什么好害羞的。",
		story_resource_CN = "",
		ship_id = 40207,
		audition_resource_JP = "ss-40207-1",
		id = 5,
		CV_CN = "",
		overview = "在平凡的午后，埃玛送出了对人类而言有些“过激”的奖赏……",
		captions_color = "#7a524e",
		story_resource_JP = "soundStory5_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[6] = {
		story_pic = "",
		name = "匣中赠礼",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "伊藤 明日香",
		audition_text = "话说回来怎么指挥官还没来啊……到底要让哈曼等多久？",
		story_resource_CN = "",
		ship_id = 10125,
		audition_resource_JP = "ss-10125-1",
		id = 6,
		CV_CN = "",
		overview = "想要恶作剧的少女，因为自己的笨拙反而送出了一份特殊的“礼物”。",
		captions_color = "#763d1f",
		story_resource_JP = "soundStory6_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[7] = {
		story_pic = "",
		name = "独占你的渴望",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "日笠 阳子",
		audition_text = "作为回报……我也让你任意挑选你喜欢的地方……尽情享用如何？",
		id = 7,
		ship_id = 10213,
		audition_resource_JP = "ss-10213-1",
		CV_CN = "",
		overview = "宴会结束后，与圣路易斯共度的微醺时光。\n从那艳丽迷人的双唇中，所吐露的内容是……",
		captions_color = "#333439",
		story_resource_JP = "soundStory7_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[8] = {
		story_pic = "",
		name = "心跳协奏",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "中条 智世",
		audition_text = "我还想多待一会儿…就一小会儿也好，我想沉浸在…我们心音共鸣的协奏曲之中……",
		story_resource_CN = "",
		ship_id = 10205,
		audition_resource_JP = "ss-10205-1",
		id = 8,
		CV_CN = "",
		overview = "两人的距离不自觉靠近，耳机的另一端所传出的，不只是机械的杂音，还有少女朦胧的爱意。",
		captions_color = "#14274b",
		story_resource_JP = "soundStory8_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[9] = {
		story_pic = "",
		name = "微热的厨房间",
		story_resource_CN = "soundStory9_CN",
		audition_resource_CN = "ss-51901-1",
		CV_JP = "田中千惠美",
		audition_text = "哎呀，完全搞不懂您的想法，总之先一起休息一下吧？毕竟……接下来才是正戏嘛。",
		id = 9,
		ship_id = 51901,
		audition_resource_JP = "ss-51901-2",
		CV_CN = "秦紫翼",
		overview = "展露厨艺的定安，想要分享一下对于制作面点的心得。\n在这湿热的厨房之中，两人间的温度亦在不断升高……",
		captions_color = "#712220",
		story_resource_JP = "soundStory9_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[10] = {
		story_pic = "",
		name = "少女的小小心思",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "依田菜津",
		audition_text = "呵呵……是呢，也许我会累得浑身无力，动不了呢？",
		id = 10,
		ship_id = 10730,
		audition_resource_JP = "ss-10730-1",
		CV_CN = "",
		overview = "接受了圣哈辛托的邀请，来泳池为她提升泳技。\n仅有彼此二人的场合，少女的笑声混杂着飞溅的水花……令人心荡神迷。",
		captions_color = "#1b3e80",
		story_resource_JP = "soundStory10_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[11] = {
		story_pic = "",
		name = "沉醉余音",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "三森铃子",
		audition_text = "嗯？猃的声音令人沉醉……？就像……甘露一样吗……？",
		id = 11,
		ship_id = 30319,
		audition_resource_JP = "ss-30319-1",
		CV_CN = "",
		overview = "于图书馆中偶遇到看书的猃。\n随后和她一同在图书馆读书，伴着她的声音，两人间气氛逐渐变得暧昧……",
		captions_color = "#544196",
		story_resource_JP = "soundStory11_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[12] = {
		story_pic = "",
		name = "藏匿在暗处的亲昵",
		story_resource_CN = "soundStory12_CN",
		audition_resource_CN = "ss-50602-1",
		CV_JP = "贯井柚佳",
		audition_text = "您说我胆子变大了？在这谁都看不到的地方……大胆一些也没关系吧。",
		id = 12,
		ship_id = 50602,
		audition_resource_JP = "ss-50602-2",
		CV_CN = "村雨",
		overview = "为了与华甲继续进行捉鬼游戏，\n两人躲进了一个狭窄的柜子里……",
		captions_color = "#323a83",
		story_resource_JP = "soundStory12_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[13] = {
		story_pic = "",
		name = "微醺之爱的夏夜邂逅",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "安野希世乃",
		audition_text = "我的指挥官…今天就一直陪在我身边吧？",
		id = 13,
		ship_id = 40314,
		audition_resource_JP = "ss-40314-1",
		CV_CN = "",
		overview = "在这个灼热的夏夜，\n与腓德雷卡·卡尔一同品味「爱」的真谛。",
		captions_color = "#43294c",
		story_resource_JP = "soundStory13_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[14] = {
		story_pic = "",
		name = "受困于甜蜜陷阱",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "田中爱美",
		audition_text = "嗯？不管嘴上怎么说，身体的反应还是很诚实嘛。一看就知道被香味吸引了呢？",
		id = 14,
		ship_id = 960001,
		audition_resource_JP = "ss-960001-1",
		CV_CN = "",
		overview = "寻找着宝藏却因意外一同落入陷阱的少女，\n于黑暗中展露了“真实的面目”。",
		captions_color = "#9c3d6b",
		story_resource_JP = "soundStory14_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[15] = {
		story_pic = "",
		name = "雨雾迷蒙",
		time = "always",
		audition_resource_CN = "",
		CV_JP = "优木加奈",
		audition_text = "靠近你……到彼此触手可及的距离……在能感受到你呼吸的位置……",
		story_resource_CN = "",
		ship_id = 10710,
		audition_resource_JP = "ss-10710-1",
		id = 15,
		CV_CN = "",
		overview = "在无人的公交站里躲避暴雨，\n濡湿的衣物、肌肤相贴的温度……再多停留一刻，可以吗？",
		captions_color = "#2d3a45",
		story_resource_JP = "soundStory15_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		}
	}
	pg.base.soundstory_template[16] = {
		story_pic = "",
		name = "床边的玛丽小姐",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "佐藤日向",
		audition_text = "不过我可不一样哦……我会很珍惜指挥官，永远最爱着指挥官的，对吧。",
		id = 16,
		ship_id = 960004,
		audition_resource_JP = "ss-960004-1",
		CV_CN = "",
		overview = "夜晚，进入指挥官房间的玛丽发觉到指挥官还未入睡，\n于是讲了一个有关于玩偶“玛丽”的有些恐怖的，怪谈故事。",
		captions_color = "#321a1a",
		story_resource_JP = "soundStory16_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[17] = {
		story_pic = "",
		name = "拉近关系的秘诀",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "春花兰",
		audition_text = "这一定也是一种特别的缘分吧……和你的相遇，一起享受这美好的时光……",
		id = 17,
		ship_id = 70207,
		audition_resource_JP = "ss-70207-1",
		CV_CN = "",
		overview = "温泉之中，正准备依照计划一步步发起进攻的伏罗希洛夫，\n却在关键时刻出了意外……",
		captions_color = "#32353a",
		story_resource_JP = "soundStory17_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[18] = {
		story_pic = "",
		name = "圣夜的惊喜 ",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "巽悠衣子",
		audition_text = "嗯……还可以再用力一点哦，我不怕疼的……！",
		id = 18,
		ship_id = 10324,
		audition_resource_JP = "ss-10324-1",
		CV_CN = "",
		overview = "圣诞夜，打扮成圣诞老人的布莱默顿准备翻窗送上礼物，\n却被安全窗卡住了身体。无奈之下，只能展开一场特殊的“救援”行动……",
		captions_color = "#42342f",
		story_resource_JP = "soundStory18_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[19] = {
		story_pic = "",
		name = "乌冬面的制作方法？！",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "泽田姬",
		audition_text = "这些比较硬的地方……用脚仔细地按下去……如果不老实的话……就再按一按……",
		id = 19,
		ship_id = 39906,
		audition_resource_JP = "ss-39906-1",
		CV_CN = "",
		overview = "体验着传统制作方式来开启新年的龙神大人，\n意外地无法驯服变得越发湿润柔软的面团，\n在如此胶着的状态下，似乎只能施以援手了……",
		captions_color = "#2e2f31",
		story_resource_JP = "soundStory19_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[20] = {
		story_pic = "",
		name = "和你的海滩约会",
		story_resource_CN = "soundStory20_CN",
		audition_resource_CN = "ss-59901-1",
		CV_JP = "法元明菜",
		audition_text = "如果指挥官对我用亲吻盖章不够满意的话，也可以大大方方直说哦？",
		id = 20,
		ship_id = 59901,
		audition_resource_JP = "ss-59901-2",
		CV_CN = "张琦",
		overview = "海滩边的甜蜜约会，从温柔的日光浴到戏水打闹，\n直至夜幕降临，独属于两人的浪漫时光才刚刚开始……",
		captions_color = "#7f574e",
		story_resource_JP = "soundStory20_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[21] = {
		story_pic = "",
		name = "禁忌的午夜告解室",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "Yukana",
		audition_text = "呵呵，我喜欢一点就通的孩子。简直……想和您一起堕落呢♥",
		id = 21,
		ship_id = 20707,
		audition_resource_JP = "ss-20707-1",
		CV_CN = "",
		overview = "月光透过彩窗，身着圣洁修女服的她正静待迷途羔羊的到来。\n这场独特的深夜告解，究竟是救赎还是诱惑呢……",
		captions_color = "#694348",
		story_resource_JP = "soundStory21_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[22] = {
		story_pic = "",
		name = "甜汤中的心意",
		story_resource_CN = "soundStory22_CN",
		audition_resource_CN = "ss-50207-1",
		CV_JP = "伊达朱里纱",
		audition_text = "唔嗯……指挥官……这个感觉有、有点突然……",
		id = 22,
		ship_id = 50207,
		audition_resource_JP = "ss-50207-2",
		CV_CN = "菊花花",
		overview = "海天端着自己精心炖煮的甜汤，轻手轻脚地推开指挥官办公室的门。\n然而海天不慎摔倒，甜汤洒在了她的身上……",
		captions_color = "#182a5d",
		story_resource_JP = "soundStory22_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[23] = {
		story_pic = "",
		name = "桑拿房中的耐力训练！……？",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "日野麻里",
		audition_text = "我快要受不了了……这种惩罚……对我来说实在太难熬了……",
		id = 23,
		ship_id = 90107,
		audition_resource_JP = "ss-90107-1",
		CV_CN = "",
		overview = "指挥官为帮助莫加多尔提升对高温的忍耐能力，设计了一场特殊的训练。\n在桑拿房蒸腾的热气中，一场“严苛”？的耐热训练正在进行……",
		captions_color = "#61422b",
		story_resource_JP = "soundStory23_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[24] = {
		story_pic = "",
		name = "保养“藏品”的方式",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "HINATA YUKA",
		audition_text = "呵呵……怎么又在发抖了，我可爱的“藏品”，还冷的话，就紧紧的抱住我吧？",
		id = 24,
		ship_id = 960003,
		audition_resource_JP = "ss-960003-1",
		CV_CN = "",
		overview = "指挥官向金鹿寻求保养藏品方法，\n金鹿号决定将保养的方法亲自演示给指挥官看，就用她最宝贵的“那个”藏品……",
		captions_color = "#57515e",
		story_resource_JP = "soundStory24_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[25] = {
		story_pic = "",
		name = "下次也一起约会吧！",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "新井里美",
		audition_text = "好舒服啊,指挥官也别站着了,快来一起躺下吧!",
		id = 25,
		ship_id = 40152,
		audition_resource_JP = "ss-40152-1",
		CV_CN = "",
		overview = "柯妮与指挥官在外玩了一天，终于到了要轻松一下的时候。\n躺到床上的柯妮舒展着身体，并邀请指挥官一起躺下……",
		captions_color = "#4c4240",
		story_resource_JP = "soundStory25_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[26] = {
		story_pic = "",
		name = "“深海魔物”进食观察",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "柚木燕",
		audition_text = "就不怕我会吃掉您吗……美味的指挥官……？",
		id = 26,
		ship_id = 960008,
		audition_resource_JP = "ss-960008-1",
		CV_CN = "",
		overview = "听闻幻想号在港区吃了一些奇怪的东西，于是前来关心她的状况。\n然而却被幻想号留下来，观察她的今日进食，并且详细解析了自己的进食方式。",
		captions_color = "#274576",
		story_resource_JP = "soundStory26_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[27] = {
		story_pic = "",
		name = "令人着迷的休憩之处",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "Lynn",
		audition_text = "那么就把这里，交给指挥官吧……",
		id = 27,
		ship_id = 30510,
		audition_resource_JP = "ss-30510-1",
		CV_CN = "",
		overview = "令人感到着迷、安心、舒适、可以尽情入睡之处，究竟在哪里呢？\n鳄的尾巴轻轻摆动，似乎已经完美回答了这个问题……",
		captions_color = "#3a343a",
		story_resource_JP = "soundStory27_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[28] = {
		story_pic = "",
		name = "温柔的安眠时分",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "大木咲绘子",
		audition_text = "就让我一直这样……陪在您身边说话……",
		id = 28,
		ship_id = 40211,
		audition_resource_JP = "ss-40211-1",
		CV_CN = "",
		overview = "指挥官因为太过疲倦趴在桌上睡着了，恍惚间感受到多琳妮娅来到了身边……\n在她轻柔的抚慰和温柔的声音里，指挥官又一次沉沉睡去……",
		captions_color = "#302c2c",
		story_resource_JP = "soundStory28_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[29] = {
		story_pic = "",
		name = "浴室中的亲密接触",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "十二稜子",
		audition_text = "唔……有一种好难形容的感觉！",
		id = 29,
		ship_id = 960010,
		audition_resource_JP = "ss-960010-1",
		CV_CN = "",
		overview = "游泳结束后前往浴室，听到洗澡间里传来快乐的哼歌声……但是此刻想要离开的话，已经来不及了~",
		captions_color = "#5d2528",
		story_resource_JP = "soundStory29_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					12,
					10
				},
				{
					12,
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
	pg.base.soundstory_template[30] = {
		story_pic = "",
		name = "今夜的身体检查",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "鹫见友美Jiena",
		audition_text = "您这是…想直接通过我的心跳来确认答案么？",
		id = 30,
		ship_id = 40406,
		audition_resource_JP = "ss-40406-1",
		CV_CN = "",
		overview = "指挥官近期一直忙于加班，错过了港区的身体检查，只能在夜晚独自前往医务室进行自检……\n就在指挥官躺在检查床上等待时，亚尔薇特拉开了床边的帘子……",
		captions_color = "#4c505b",
		story_resource_JP = "soundStory30_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					7,
					30
				},
				{
					12,
					0,
					0
				}
			},
			{
				{
					2026,
					8,
					5
				},
				{
					23,
					59,
					59
				}
			}
		}
	}
	pg.base.soundstory_template[31] = {
		story_pic = "",
		name = "专属占卜时间",
		story_resource_CN = "",
		audition_resource_CN = "",
		CV_JP = "凉花水濑",
		audition_text = "想象我，感知我，然后将这种触感……投射到水晶球中……",
		id = 31,
		ship_id = 960019,
		audition_resource_JP = "ss-960019-1",
		CV_CN = "",
		overview = "今天是指挥官许诺留给塞利米耶号的“专属占卜时间”，\n塞利米耶将用自己的水晶球去探索指挥官心中的一切……",
		captions_color = "#2c2952",
		story_resource_JP = "soundStory31_JP",
		order = 2,
		cost1 = {
			1,
			14,
			120
		},
		cost2 = {
			1,
			15,
			3
		},
		time = {
			"timer",
			{
				{
					2026,
					10,
					22
				},
				{
					12,
					0,
					0
				}
			},
			{
				{
					2026,
					10,
					28
				},
				{
					23,
					59,
					59
				}
			}
		}
	}
end)()
