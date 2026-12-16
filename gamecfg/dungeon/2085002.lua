return {
	id = 2085002,
	stages = {
		{
			timeCount = 300,
			totalArea = {
				-80,
				20,
				90,
				70
			},
			playerArea = {
				-80,
				20,
				60,
				68
			},
			fleetCorrdinate = {
				-80,
				0,
				75
			},
			stageBuff = {
				{
					id = 201250,
					level = 1
				},
				{
					id = 295023,
					level = 1
				},
				{
					id = 295028,
					level = 1
				},
				{
					id = 295025,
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
					triggerParams = {},
					spawn = {
						{
							monsterTemplateID = 16925101,
							delay = 0,
							corrdinate = {
								-10,
								0,
								50
							},
							bossData = {
								hpBarNum = 100,
								icon = ""
							},
							buffList = {},
							phase = {
								{
									switchParam = 1.5,
									switchTo = 1,
									index = 0,
									switchType = 1,
									setAI = 20006
								},
								{
									index = 1,
									switchType = 1,
									switchTo = 2,
									switchParam = 4.5,
									addWeapon = {
										3465101
									}
								},
								{
									index = 2,
									switchType = 1,
									switchTo = 3,
									switchParam = 8,
									addWeapon = {
										3465102
									}
								},
								{
									index = 3,
									switchParam = 4,
									switchTo = 4,
									switchType = 1,
									addWeapon = {
										3465103,
										3465105
									},
									removeWeapon = {
										3465101,
										3465102
									}
								},
								{
									index = 4,
									switchParam = 10,
									switchTo = 5,
									switchType = 1,
									addWeapon = {
										3465104
									},
									removeWeapon = {
										3465103
									}
								},
								{
									index = 5,
									switchType = 1,
									switchTo = 6,
									switchParam = 3,
									removeWeapon = {
										3465105
									}
								},
								{
									index = 6,
									switchType = 1,
									switchTo = 7,
									switchParam = 3,
									addWeapon = {
										3465103
									}
								},
								{
									index = 7,
									switchType = 1,
									switchTo = 8,
									switchParam = 1,
									removeWeapon = {
										3465103,
										3465104
									}
								},
								{
									index = 8,
									switchType = 1,
									switchTo = 9,
									switchParam = 3,
									addWeapon = {
										3465108,
										3465109
									}
								},
								{
									index = 9,
									switchType = 1,
									switchTo = 10,
									switchParam = 4,
									addWeapon = {
										3465106
									}
								},
								{
									index = 10,
									switchType = 1,
									switchTo = 11,
									switchParam = 12,
									addWeapon = {
										3465107
									}
								},
								{
									index = 11,
									switchType = 1,
									switchTo = 1,
									switchParam = 3.5,
									removeWeapon = {
										3465106,
										3465107,
										3465108,
										3465109
									}
								}
							}
						}
					}
				},
				{
					triggerType = 8,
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
