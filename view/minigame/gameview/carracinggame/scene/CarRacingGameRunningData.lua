local var_0_0 = class("CarRacingGameRunningData")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._tpl = arg_1_1
	arg_1_0._sceneMaskTF = arg_1_2
	arg_1_0._gameVo = arg_1_3

	arg_1_0:Init()
end

function var_0_0.Init(arg_2_0)
	arg_2_0.sceneBgTF = arg_2_0._sceneMaskTF:Find("sceneContainer/sceneBg_end")
	arg_2_0.roadTF = arg_2_0._sceneMaskTF:Find("sceneContainer/scene_background/content/road")
	arg_2_0.roadBgTF = arg_2_0._sceneMaskTF:Find("sceneContainer/scene_background/content/road_bg")
	arg_2_0.endLinePos = arg_2_0.sceneBgTF:Find("linePos")
	arg_2_0.endStopPosTF = arg_2_0.sceneBgTF:Find("stopPos")
	arg_2_0.endPosTF = arg_2_0.sceneBgTF:Find("endPos")
	arg_2_0.endLine = arg_2_0.roadTF:Find("end_line")
	arg_2_0.roadList = {}
	arg_2_0.carTpl = {}
	arg_2_0.carList = {}
	arg_2_0.itemTpl = {}
	arg_2_0.itemList = {}
	arg_2_0.bossPos = arg_2_0.roadTF:Find("bossPos")
	arg_2_0.bossTpl = arg_2_0._tpl:Find("boss_tpl")
	arg_2_0.kill_line = arg_2_0._tpl:Find("kill_line")
	arg_2_0._clearCnt = 0
	arg_2_0._moveCnt = 0

	local var_2_0 = arg_2_0._sceneMaskTF:Find("sceneContainer")
	local var_2_1 = var_2_0:Find("sceneBg_start")
	local var_2_2 = var_2_0:Find("sceneBg_end")
	local var_2_3 = {
		var_2_0:Find("sceneBg_racing_1"),
		var_2_0:Find("sceneBg_racing_2")
	}

	for iter_2_0, iter_2_1 in ipairs(var_2_3) do
		setActive(iter_2_1, false)
	end

	arg_2_0._mapSegments = {}

	local var_2_4 = var_2_1.anchoredPosition.x + var_2_1.rect.width * (1 - var_2_1.pivot.x)
	local var_2_5 = var_2_1.anchoredPosition.y

	arg_2_0._roadLen = CarRacingGameConst.CAR_RACING_LEN[1] + CarRacingGameConst.CAR_RACING_REDUCE_LEN

	for iter_2_2, iter_2_3 in ipairs(CarRacingGameConst.CAR_RACING_MAP) do
		local var_2_6 = CarRacingGameConst.CAR_RACING_LEN[iter_2_3]
		local var_2_7 = var_2_3[iter_2_3]
		local var_2_8 = tf(instantiate(go(var_2_7)))

		table.insert(arg_2_0._mapSegments, var_2_8)

		var_2_8.name = "sceneBg_racing_" .. iter_2_3 .. "_" .. iter_2_2

		setParent(var_2_8, var_2_0)

		var_2_8.sizeDelta = Vector2(var_2_6, var_2_7.sizeDelta.y)

		setAnchoredPosition(var_2_8, {
			x = var_2_4 + var_2_6 * var_2_8.pivot.x,
			y = var_2_5
		})
		var_2_8:SetSiblingIndex(var_2_2:GetSiblingIndex())
		setActive(var_2_8, true)

		var_2_4 = var_2_4 + var_2_6
		arg_2_0._roadLen = arg_2_0._roadLen + var_2_6
	end

	setAnchoredPosition(var_2_2, {
		x = var_2_4 + var_2_2.rect.width * var_2_2.pivot.x,
		y = var_2_5
	})

	local var_2_9 = arg_2_0.roadTF:InverseTransformPoint(arg_2_0.endLinePos.position)

	setAnchoredPosition(arg_2_0.endLine, {
		x = var_2_9.x,
		y = var_2_9.y
	})

	for iter_2_4 = 1, #CarRacingGameConst.CAR_TPL do
		local var_2_10 = arg_2_0.roadTF:Find(tostring(iter_2_4))
		local var_2_11 = arg_2_0.roadBgTF:Find(tostring(iter_2_4))

		table.insert(arg_2_0.roadList, CarRacingGameRoad.New(var_2_10, iter_2_4, arg_2_0._roadLen, var_2_11))
		table.insert(arg_2_0.carTpl, arg_2_0._tpl:Find(CarRacingGameConst.CAR_TPL[iter_2_4]))

		arg_2_0.itemList[iter_2_4] = {}
	end

	for iter_2_5 = 1, #CarRacingGameConst.ITEM_TPL do
		table.insert(arg_2_0.itemTpl, arg_2_0._tpl:Find(CarRacingGameConst.ITEM_TPL[iter_2_5]))
	end

	arg_2_0.endPosX = arg_2_0.roadTF:InverseTransformPoint(arg_2_0.endPosTF.position).x
	arg_2_0.stopPosX = arg_2_0.roadTF:InverseTransformPoint(arg_2_0.endStopPosTF.position).x
end

function var_0_0.GetBossKilLine(arg_3_0)
	return arg_3_0.kill_line
end

function var_0_0.GetSpeedUpCnt(arg_4_0)
	return arg_4_0._moveCnt
end

function var_0_0.AddSpeedUpCnt(arg_5_0)
	arg_5_0._moveCnt = arg_5_0._moveCnt + 1
end

function var_0_0.GetClearItemCnt(arg_6_0)
	return arg_6_0._clearCnt
end

function var_0_0.AddClearItemCnt(arg_7_0)
	arg_7_0._clearCnt = arg_7_0._clearCnt + 1
end

function var_0_0.GetCarTplList(arg_8_0)
	return arg_8_0.carTpl
end

function var_0_0.GetItemTpl(arg_9_0, arg_9_1)
	return arg_9_0.itemTpl[arg_9_1]
end

function var_0_0.GetItemList(arg_10_0)
	return arg_10_0.itemList
end

function var_0_0.GetBossTplAndPos(arg_11_0)
	return arg_11_0.bossTpl, arg_11_0.bossPos
end

function var_0_0.GetRoadTF(arg_12_0)
	return arg_12_0.roadTF
end

function var_0_0.GetRoadLen(arg_13_0)
	return arg_13_0._roadLen
end

function var_0_0.GetEndPosX(arg_14_0)
	return arg_14_0.endPosX
end

function var_0_0.GetStopPosX(arg_15_0)
	return arg_15_0.stopPosX
end

function var_0_0.RemoveItem(arg_16_0, arg_16_1, arg_16_2)
	local var_16_0 = arg_16_0.itemList[arg_16_1]

	if var_16_0[1] == arg_16_2 then
		table.remove(var_16_0, 1)

		return
	end

	for iter_16_0 = 2, #var_16_0 do
		if var_16_0[iter_16_0] == arg_16_2 then
			table.remove(var_16_0, iter_16_0)

			return
		end
	end
end

function var_0_0.GetCollisionItem(arg_17_0, arg_17_1)
	local var_17_0 = arg_17_0.itemList[arg_17_1:GetID()][1]

	if var_17_0 and var_17_0:GetState() == CarRacingGameItem.State.normal and arg_17_0.roadList[arg_17_1:GetID()]:GetCarItemDistance() >= var_17_0:GetDistance() then
		return var_17_0
	end
end

function var_0_0.GetRoadList(arg_18_0)
	return arg_18_0.roadList
end

function var_0_0.SetCarList(arg_19_0, arg_19_1)
	arg_19_0.carList = arg_19_1
end

function var_0_0.GetCarList(arg_20_0)
	return arg_20_0.carList
end

function var_0_0.GetCarPosx(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_1:GetPosX()
	local var_21_1 = arg_21_0.roadList[arg_21_1:GetID()]:GetRoadPos().x
	local var_21_2 = arg_21_1:GetWeiBuPos().x

	return var_21_0 + var_21_1 + var_21_2
end

function var_0_0.GetCarPosY(arg_22_0, arg_22_1)
	local var_22_0 = arg_22_1:GetPosY()
	local var_22_1 = arg_22_0.roadList[arg_22_1:GetID()]:GetRoadPos().y
	local var_22_2 = arg_22_1:GetWeiBuPos().y

	return var_22_0 + var_22_1 + var_22_2
end

function var_0_0.IsPaused(arg_23_0)
	return arg_23_0._gameVo:IsPaused()
end

function var_0_0.IsSettlement(arg_24_0)
	return arg_24_0._gameVo:IsSettlement()
end

function var_0_0.AddItemList(arg_25_0, arg_25_1, arg_25_2)
	table.insert(arg_25_0.itemList[arg_25_1], arg_25_2)
	table.sort(arg_25_0.itemList[arg_25_1], function(arg_26_0, arg_26_1)
		return arg_26_0.pos < arg_26_1.pos
	end)
end

function var_0_0.GetNearCar(arg_27_0)
	local var_27_0 = CarRacingGameConst.BIG_NUM
	local var_27_1 = arg_27_0.carList[1]

	for iter_27_0, iter_27_1 in ipairs(arg_27_0.carList) do
		local var_27_2 = iter_27_1:GetDistance()

		if var_27_2 < var_27_0 then
			var_27_0 = var_27_2
			var_27_1 = iter_27_1
		end
	end

	return var_27_1
end

function var_0_0.GetFarCar(arg_28_0)
	local var_28_0 = -CarRacingGameConst.BIG_NUM
	local var_28_1 = arg_28_0.carList[1]

	for iter_28_0, iter_28_1 in ipairs(arg_28_0.carList) do
		local var_28_2 = iter_28_1:GetDistance()

		if var_28_0 < var_28_2 then
			var_28_0 = var_28_2
			var_28_1 = iter_28_1
		end
	end

	return var_28_1
end

function var_0_0.Clear(arg_29_0)
	for iter_29_0, iter_29_1 in ipairs(arg_29_0.roadList) do
		iter_29_1:Clear()
	end

	for iter_29_2, iter_29_3 in ipairs(arg_29_0.carTpl) do
		setParent(iter_29_3, arg_29_0._tpl)
	end

	if arg_29_0.bossTpl then
		setParent(arg_29_0.bossTpl, arg_29_0._tpl)
	end

	if arg_29_0.kill_line then
		setParent(arg_29_0.kill_line, arg_29_0._tpl)
	end
end

function var_0_0.Dispose(arg_30_0)
	arg_30_0:Clear()

	arg_30_0._mapSegments = {}
	arg_30_0.carList = {}
	arg_30_0.carTpl = {}
	arg_30_0.roadList = {}
	arg_30_0._gameVo = nil
	arg_30_0._tpl = nil
	arg_30_0._sceneMaskTF = nil
end

return var_0_0
