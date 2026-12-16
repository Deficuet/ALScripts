return {
	id = "ZHIWODEZHUJUE35",
	mode = 2,
	fadeOut = 1.5,
	scripts = {
		{
			mode = 1,
			stopbgm = true,
			asideType = 3,
			blackBg = true,
			bgm = "story-amahara-stage1",
			flashout = {
				black = true,
				dur = 1,
				alpha = {
					0,
					1
				}
			},
			sequence = {
				{
					"实验场β？",
					1
				},
				{
					"？？？",
					2
				}
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			say = "云海之上的城池外，迎来了一位兴致勃勃的观光客。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			},
			flashin = {
				delay = 0,
				dur = 1,
				black = true,
				alpha = {
					1,
					0
				}
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "天域天原……！",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "这就是传说中的天域天原……！",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			},
			action = {
				{
					type = "shake",
					y = 45,
					delay = 0,
					dur = 0.15,
					x = 0,
					number = 2
				}
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "真没想到，我居然也有进入天域天原游玩的一天。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "老师的实验场β里，有趣的东西真是越来越多了呢~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "总之，先合影留念吧——",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			bgm = "story-unzen-heart",
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			nameColor = "#A9F548FF",
			say = "咔嚓———",
			soundeffect = "event:/ui/kuaimen",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			},
			flashout = {
				black = false,
				dur = 0.5,
				alpha = {
					0,
					1
				}
			},
			flashin = {
				delay = 0.5,
				dur = 0.5,
				black = false,
				alpha = {
					1,
					0
				}
			}
		},
		{
			portrait = 303190,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actorName = "{namecode:294:云仙}",
			say = "站住。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			say = "云海之上，赶来了一位守护者。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 3,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "哎呀，被巡逻的人发现了~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "初次见面，你好呀，{namecode:294:云仙}。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			actor = 303190,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			say = "……你认识我？",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "你是什么人，又是如何来到这里的？",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			actor = 900479,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			say = "唔——我是来观光的呀。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 1,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "走着走着，就来到这里了？",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "然后看到了这座美丽的城堡，一时没忍住，就拍了张照片。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "如果这里不可以拍照的话，抱歉哦~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "……观光？来这里？",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "不……我虽然没有在你身上感受到任何异常气息，但你的存在本身就是异常。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "立刻停下，别再接近了，否则——",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 1,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "哎呀，偷偷靠近也被发现了吗~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "呼……最后警告一次。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_492",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "入侵者，站在原地别动，然后报上名来。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			say = "金色光芒从四面八方涌出，将不请自来的观光客困在正中央。",
			bgm = "story-amahara-stage2",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			},
			flashout = {
				black = false,
				dur = 0.5,
				alpha = {
					0,
					1
				}
			},
			flashin = {
				delay = 0.5,
				dur = 0.5,
				black = false,
				alpha = {
					1,
					0
				}
			}
		},
		{
			expression = 1,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "天域的管理者也来了呢。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 2,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "反应速度倒是不错~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 1,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "但是别担心啦，我真的只是来观光的。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 900479,
			say = "你看，我除了相机之外什么都没带哦~",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			say = "不请自来的观光客抬起了拿着相机的右手，轻轻挥了挥。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			say = "下一刻，一道剑光骤然而至。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			bgName = "star_level_bg_490",
			mode = 1,
			flashout = {
				black = false,
				dur = 0.5,
				alpha = {
					0,
					1
				}
			},
			flashin = {
				delay = 0.5,
				dur = 0.5,
				black = false,
				alpha = {
					1,
					0
				}
			},
			effects = {
				{
					active = true,
					name = "renqitoupiao_daoguang",
					center = true
				}
			},
			sequence = {
				{
					"",
					0
				}
			}
		},
		{
			expression = 5,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			actor = 303190,
			say = "我警告过你了，入侵者。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			nameColor = "#A9F548FF",
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			say = "剑光过后，观光客的身影化作一团黑雾，而后在万丈金光的照射下灰飞烟灭。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			side = 2,
			actorName = "光芒中的声音",
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			nameColor = "#A9F548FF",
			say = "「投影无害，预兆危急」",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			side = 2,
			actorName = "光芒中的声音",
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			nameColor = "#A9F548FF",
			say = "「{namecode:294:云仙}，即刻联系指挥官」",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		},
		{
			actor = 303190,
			side = 2,
			bgName = "star_level_bg_490",
			hidePaintObj = true,
			dir = 1,
			nameColor = "#A9F548FF",
			say = "是。",
			typewriter = {
				speed = 0.05,
				speedUp = 0.01
			}
		}
	}
}
