return {
	id = 296372,
	stages = {
		{
			timeCount = 80,
			totalArea = {
				-80,
				20,
				150,
				70
			},
			playerArea = {
				-80,
				20,
				42,
				68
			},
			fleetCorrdinate = {
				-80,
				0,
				75
			},
			stageBuff = {
				{
					id = 295010,
					level = 1
				}
			},
			waves = {
				{
					triggerType = 1,
					waveIndex = 100,
					preWaves = {},
					triggerParams = {
						timeout = 0.5
					}
				},
				{
					triggerType = 0,
					key = true,
					waveIndex = 101,
					conditionType = 1,
					preWaves = {
						100
					},
					triggerParam = {},
					spawn = {
						{
							monsterTemplateID = 295372,
							delay = 0.2,
							sickness = 0.5,
							corrdinate = {
								-10,
								0,
								55
							},
							buffList = {},
							bossData = {
								hpBarNum = 100,
								icon = ""
							},
							phase = {
								{
									switchParam = 0.5,
									switchTo = 1,
									index = 0,
									switchType = 1,
									setAI = 20006
								},
								{
									index = 1,
									switchType = 1,
									switchTo = 2,
									switchParam = 0.5,
									addBuff = {
										201960,
										295031
									}
								},
								{
									index = 2,
									switchType = 1,
									switchTo = 3,
									switchParam = 12,
									addWeapon = {
										2987003,
										2987008
									}
								},
								{
									index = 3,
									switchParam = 12,
									switchTo = 4,
									switchType = 1,
									addWeapon = {
										2987013,
										2987018
									},
									removeWeapon = {
										2987003,
										2987008
									}
								},
								{
									index = 4,
									switchType = 1,
									switchTo = 2,
									switchParam = 1,
									removeWeapon = {
										2987013,
										2987018
									}
								},
								{
									index = 11,
									switchParam = 2,
									switchTo = 12,
									switchType = 1,
									removeBuff = {
										295031
									},
									addBuff = {
										295032
									},
									removeWeapon = {
										2987003,
										2987008,
										2987013,
										2987018
									}
								},
								{
									index = 12,
									switchType = 1,
									switchTo = 13,
									switchParam = 9,
									addWeapon = {
										2987023,
										2987028
									}
								},
								{
									index = 13,
									switchParam = 1,
									switchTo = 14,
									switchType = 1,
									addWeapon = {
										2987033
									},
									removeWeapon = {
										2987023,
										2987028
									}
								},
								{
									index = 14,
									switchType = 1,
									switchTo = 15,
									switchParam = 14,
									addWeapon = {
										2987038
									}
								},
								{
									index = 15,
									switchType = 1,
									switchTo = 12,
									switchParam = 1,
									removeWeapon = {
										2987033,
										2987038
									}
								},
								{
									index = 21,
									switchParam = 2,
									switchTo = 22,
									switchType = 1,
									removeBuff = {
										295032
									},
									addBuff = {
										295033
									},
									removeWeapon = {
										2987023,
										2987028,
										2987033,
										2987038
									}
								},
								{
									index = 22,
									switchType = 1,
									switchTo = 23,
									switchParam = 8,
									addWeapon = {
										2987043,
										2987048
									}
								},
								{
									index = 23,
									switchType = 1,
									switchTo = 24,
									switchParam = 1.5,
									removeWeapon = {
										2987043,
										2987048
									}
								},
								{
									index = 24,
									switchType = 1,
									switchTo = 25,
									switchParam = 3,
									addWeapon = {
										2987053,
										2987058
									}
								},
								{
									index = 25,
									switchType = 1,
									switchTo = 26,
									switchParam = 2,
									addWeapon = {
										2987063
									}
								},
								{
									index = 26,
									switchType = 1,
									switchTo = 27,
									switchParam = 11,
									addWeapon = {
										2987068
									}
								},
								{
									index = 27,
									switchType = 1,
									switchTo = 28,
									switchParam = 2,
									removeWeapon = {
										2987063
									}
								},
								{
									index = 28,
									switchType = 1,
									switchTo = 22,
									switchParam = 2,
									removeWeapon = {
										2987053,
										2987058,
										2987068
									}
								}
							}
						}
					}
				},
				{
					triggerType = 0,
					waveIndex = 2001,
					conditionType = 1,
					preWaves = {
						100
					},
					triggerParam = {},
					spawn = {
						{
							monsterTemplateID = 295996,
							delay = 0,
							corrdinate = {
								-12,
								0,
								83
							},
							buffList = {}
						},
						{
							monsterTemplateID = 295996,
							delay = 0,
							corrdinate = {
								-25,
								0,
								70
							},
							buffList = {}
						},
						{
							monsterTemplateID = 295996,
							delay = 0,
							corrdinate = {
								-25,
								0,
								42
							},
							buffList = {}
						},
						{
							monsterTemplateID = 295996,
							delay = 0,
							corrdinate = {
								-12,
								0,
								29
							},
							buffList = {}
						}
					}
				},
				{
					triggerType = 8,
					key = true,
					waveIndex = 900,
					preWaves = {
						101
					},
					triggerParams = {}
				}
			}
		}
	},
	fleet_prefab = {}
}
