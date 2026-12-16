local var_0_0 = class("LevelGrid", import("..base.BasePanel"))

var_0_0.MapDefaultPos = Vector3(420, -1000, -1000)

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

function var_0_0.init(arg_2_0)
	var_0_0.super.init(arg_2_0)

	arg_2_0.levelCam = GameObject.Find("LevelCamera"):GetComponent(typeof(Camera))
	GameObject.Find("LevelCamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder = ChapterConst.PriorityMin - 1
	arg_2_0.quadTws = {}
	arg_2_0.presentTws = {}
	arg_2_0.markTws = {}
	arg_2_0.tweens = {}
	arg_2_0.markQuads = {}
	arg_2_0.pools = {}
	arg_2_0.edgePools = {}
	arg_2_0.poolParent = GameObject.Find("__Pool__")
	arg_2_0.opBtns = {}
	arg_2_0.itemCells = {}
	arg_2_0.attachmentCells = {}
	arg_2_0.extraAttachmentCells = {}
	arg_2_0.weatherCells = {}
	arg_2_0.onShipStepChange = nil
	arg_2_0.onShipArrived = nil
	arg_2_0.lastSelectedId = -1
	arg_2_0.quadState = -1
	arg_2_0.subTeleportTargetLine = nil
	arg_2_0.missileStrikeTargetLine = nil
	arg_2_0.cellEdges = {}
	arg_2_0.walls = {}
	arg_2_0.material_Add = LoadAny("artresource/effect/common/material/add", "", typeof(Material))
end

function var_0_0.ExtendItem(arg_3_0, arg_3_1, arg_3_2)
	if IsNil(arg_3_0[arg_3_1]) then
		arg_3_0[arg_3_1] = arg_3_2
	end
end

function var_0_0.getFleetPool(arg_4_0, arg_4_1)
	local var_4_0 = "fleet_" .. arg_4_1
	local var_4_1 = arg_4_0.pools[var_4_0]

	if not var_4_1 then
		local var_4_2 = arg_4_0.shipTpl

		if arg_4_1 == FleetType.Submarine then
			var_4_2 = arg_4_0.subTpl
		elseif arg_4_1 == FleetType.Transport then
			var_4_2 = arg_4_0.transportTpl
		end

		var_4_1 = PoolUtil.New(var_4_2.gameObject, 2)
		arg_4_0.pools[var_4_0] = var_4_1
	end

	return var_4_1
end

function var_0_0.getChampionPool(arg_5_0, arg_5_1)
	local var_5_0 = "champion_" .. arg_5_1
	local var_5_1 = arg_5_0.pools[var_5_0]

	if not var_5_1 then
		local var_5_2 = arg_5_0.championTpl

		if arg_5_1 == ChapterConst.TemplateOni then
			var_5_2 = arg_5_0.oniTpl
		elseif arg_5_1 == ChapterConst.TemplateEnemy then
			var_5_2 = arg_5_0.enemyTpl
		end

		var_5_1 = PoolUtil.New(var_5_2.gameObject, 3)
		arg_5_0.pools[var_5_0] = var_5_1
	end

	return var_5_1
end

function var_0_0.AddEdgePool(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5)
	if arg_6_0.edgePools[arg_6_1] then
		return
	end

	local var_6_0 = GameObject.New(arg_6_1)

	var_6_0:AddComponent(typeof(Image)).enabled = false
	arg_6_0.edgePools[arg_6_1] = PoolUtil.New(var_6_0, 32)

	local var_6_1

	parallelAsync({
		function(arg_7_0)
			if not arg_6_3 then
				arg_7_0()

				return
			end

			arg_6_0:GetLoader():GetAsset(arg_6_2, arg_6_3, typeof(Sprite), true, function(arg_8_0)
				var_6_1 = arg_8_0

				arg_7_0()
			end)
		end
	}, function()
		if not arg_6_0.edgePools then
			return
		end

		local function var_9_0(arg_10_0)
			local var_10_0 = go(arg_10_0):GetComponent(typeof(Image))

			var_10_0.enabled = true
			var_10_0.color = type(arg_6_4) == "table" and Color.New(unpack(arg_6_4)) or Color.white
			var_10_0.sprite = arg_6_3 and var_6_1 or nil
			var_10_0.material = arg_6_5 or nil
		end

		local var_9_1 = arg_6_0.edgePools[arg_6_1]

		if var_9_1.prefab then
			var_9_0(var_9_1.prefab)
		end

		if var_9_1.items then
			for iter_9_0, iter_9_1 in pairs(var_9_1.items) do
				var_9_0(iter_9_1)
			end
		end

		if arg_6_0.cellEdges[arg_6_1] and next(arg_6_0.cellEdges[arg_6_1]) then
			for iter_9_2, iter_9_3 in pairs(arg_6_0.cellEdges[arg_6_1]) do
				var_9_0(iter_9_3)
			end
		end
	end)
end

function var_0_0.GetEdgePool(arg_11_0, arg_11_1)
	assert(arg_11_1, "Missing Key")

	local var_11_0 = arg_11_0.edgePools[arg_11_1]

	assert(var_11_0, "Must Create Pool before Using")

	return var_11_0
end

function var_0_0.initAll(arg_12_0, arg_12_1)
	seriesAsync({
		function(arg_13_0)
			arg_12_0:initPlane()
			arg_12_0:initDrag()
			onNextTick(arg_13_0)
		end,
		function(arg_14_0)
			if arg_12_0.exited then
				return
			end

			arg_12_0:initTargetArrow()
			arg_12_0:InitDestinationMark()
			onNextTick(arg_14_0)
		end,
		function(arg_15_0)
			if arg_12_0.exited then
				return
			end

			for iter_15_0 = 0, ChapterConst.MaxRow - 1 do
				for iter_15_1 = 0, ChapterConst.MaxColumn - 1 do
					arg_12_0:initCell(iter_15_0, iter_15_1)
				end
			end

			arg_12_0:UpdateItemCells()
			arg_12_0:updateQuadCells(ChapterConst.QuadStateFrozen)
			onNextTick(arg_15_0)
		end,
		function(arg_16_0)
			if arg_12_0.exited then
				return
			end

			arg_12_0:AddEdgePool("SubmarineHunting", "ui/commonUI_atlas", "white_dot", {
				1,
				0,
				0
			}, arg_12_0.material_Add)
			arg_12_0:updateAttachments()
			arg_12_0:UpdateFloor()
			arg_12_0:UpdateWeatherCells()
			arg_12_0:InitWalls()
			arg_12_0:InitIdolsAnim()
			onNextTick(arg_16_0)
		end,
		function(arg_17_0)
			if arg_12_0.exited then
				return
			end

			parallelAsync({
				function(arg_18_0)
					arg_12_0:initFleets(arg_18_0)
				end,
				function(arg_19_0)
					arg_12_0:initChampions(arg_19_0)
				end
			}, arg_17_0)
		end,
		function()
			arg_12_0:OnChangeSubAutoAttack()
			arg_12_0:updateQuadCells(ChapterConst.QuadStateNormal)
			existCall(arg_12_1)
		end
	})
end

function var_0_0.clearAll(arg_21_0)
	for iter_21_0, iter_21_1 in pairs(arg_21_0.tweens) do
		LeanTween.cancel(iter_21_0)
	end

	table.clear(arg_21_0.tweens)

	if not IsNil(arg_21_0.cellRoot) then
		arg_21_0:clearFleets()
		arg_21_0:clearChampions()
		arg_21_0:clearTargetArrow()
		arg_21_0:ClearDestinationMark()
		arg_21_0:ClearIdolsAnim()

		for iter_21_2, iter_21_3 in pairs(arg_21_0.itemCells) do
			iter_21_3:Clear()
		end

		table.clear(arg_21_0.itemCells)

		for iter_21_4, iter_21_5 in pairs(arg_21_0.attachmentCells) do
			iter_21_5:Clear()
		end

		table.clear(arg_21_0.attachmentCells)

		for iter_21_6, iter_21_7 in pairs(arg_21_0.extraAttachmentCells) do
			iter_21_7:Clear()
		end

		table.clear(arg_21_0.extraAttachmentCells)

		for iter_21_8, iter_21_9 in pairs(arg_21_0.weatherCells) do
			iter_21_9:Clear()
		end

		table.clear(arg_21_0.weatherCells)

		for iter_21_10 = 0, ChapterConst.MaxRow - 1 do
			for iter_21_11 = 0, ChapterConst.MaxColumn - 1 do
				arg_21_0:clearCell(iter_21_10, iter_21_11)
			end
		end

		for iter_21_12, iter_21_13 in pairs(arg_21_0.walls) do
			iter_21_13:Clear()
		end

		table.clear(arg_21_0.walls)
		arg_21_0:GetLoader():RemoveInst(arg_21_0.cellRoot)
		arg_21_0:GetLoader():RemoveInst(arg_21_0.quadRoot)
		arg_21_0:GetLoader():RemoveInst(arg_21_0.UIFXList)
		arg_21_0:clearPlane()
	end

	arg_21_0.material_Add = nil

	for iter_21_14, iter_21_15 in pairs(arg_21_0.edgePools) do
		iter_21_15:ClearItems()
	end

	arg_21_0.edgePools = nil

	for iter_21_16, iter_21_17 in pairs(arg_21_0.pools) do
		iter_21_17:ClearItems()
	end

	arg_21_0.pools = nil
	GetOrAddComponent(arg_21_0._tf, "EventTriggerListener").enabled = false

	if arg_21_0.dragTrigger then
		ClearEventTrigger(arg_21_0.dragTrigger)

		arg_21_0.dragTrigger = nil
	end

	LeanTween.cancel(arg_21_0._tf)
end

local var_0_1 = 640

function var_0_0.initDrag(arg_22_0)
	local var_22_0, var_22_1, var_22_2 = getSizeRate()
	local var_22_3 = arg_22_0.contextData.chapterVO
	local var_22_4 = var_22_3.theme
	local var_22_5 = var_22_2 * 0.5 / math.tan(math.deg2Rad * var_22_4.fov * 0.5)
	local var_22_6 = math.deg2Rad * var_22_4.angle
	local var_22_7 = Vector3(0, -math.sin(var_22_6), -math.cos(var_22_6))
	local var_22_8 = Vector3(var_22_4.offsetx, var_22_4.offsety, var_22_4.offsetz) + var_0_0.MapDefaultPos
	local var_22_9 = Vector3.Dot(var_22_7, var_22_8)
	local var_22_10 = var_22_0 * math.clamp((var_22_5 - var_22_9) / var_22_5, 0, 1)
	local var_22_11 = arg_22_0.plane:Find("display").anchoredPosition
	local var_22_12 = var_0_1 - var_22_8.x - var_22_11.x
	local var_22_13 = var_0_0.MapDefaultPos.y - var_22_8.y - var_22_11.y
	local var_22_14, var_22_15, var_22_16, var_22_17 = var_22_3:getDragExtend()

	arg_22_0.leftBound = var_22_12 - var_22_15
	arg_22_0.rightBound = var_22_12 + var_22_14
	arg_22_0.topBound = var_22_13 + var_22_17
	arg_22_0.bottomBound = var_22_13 - var_22_16
	arg_22_0._tf.sizeDelta = Vector2(var_22_1 * 2, var_22_2 * 2)
	arg_22_0.dragTrigger = GetOrAddComponent(arg_22_0._tf, "EventTriggerListener")
	arg_22_0.dragTrigger.enabled = true

	arg_22_0.dragTrigger:AddDragFunc(function(arg_23_0, arg_23_1)
		local var_23_0 = arg_22_0._tf.anchoredPosition

		var_23_0.x = math.clamp(var_23_0.x + arg_23_1.delta.x * var_22_10.x, arg_22_0.leftBound, arg_22_0.rightBound)
		var_23_0.y = math.clamp(var_23_0.y + arg_23_1.delta.y * var_22_10.y / math.cos(var_22_6), arg_22_0.bottomBound, arg_22_0.topBound)
		arg_22_0._tf.anchoredPosition = var_23_0
	end)
end

function var_0_0.initPlane(arg_24_0)
	local var_24_0 = arg_24_0.contextData.chapterVO
	local var_24_1 = var_24_0.theme

	arg_24_0.levelCam.fieldOfView = var_24_1.fov

	assert(not arg_24_0:GetLoader():GetInstRequest(arg_24_0._tf))

	local var_24_2

	arg_24_0:GetLoader():RegisterInst(arg_24_0._tf, arg_24_0:GetLoader():GetPrefab("chapter/plane", "", false, function(arg_25_0)
		var_24_2 = arg_25_0.transform
	end))

	arg_24_0.plane = var_24_2
	var_24_2.name = ChapterConst.PlaneName

	var_24_2:SetParent(arg_24_0._tf, false)

	var_24_2.anchoredPosition3D = Vector3(var_24_1.offsetx, var_24_1.offsety, var_24_1.offsetz) + var_0_0.MapDefaultPos
	arg_24_0.cellRoot = var_24_2:Find("cells")
	arg_24_0.quadRoot = var_24_2:Find("quads")
	arg_24_0.bottomMarkRoot = var_24_2:Find("buttomMarks")
	arg_24_0.topMarkRoot = var_24_2:Find("topMarks")
	arg_24_0.restrictMap = var_24_2:Find("restrictMap")
	arg_24_0.UIFXList = var_24_2:Find("UI_FX_list")

	for iter_24_0 = 1, arg_24_0.UIFXList.childCount do
		local var_24_3 = arg_24_0.UIFXList:GetChild(iter_24_0 - 1)

		setActive(var_24_3, false)
	end

	local var_24_4 = arg_24_0.UIFXList:Find(var_24_0:getConfig("uifx"))

	if var_24_4 then
		setActive(var_24_4, true)
	end

	local var_24_5 = var_24_0:getConfig("chapter_fx")

	if type(var_24_5) == "table" then
		for iter_24_1, iter_24_2 in pairs(var_24_5) do
			if #iter_24_1 <= 0 then
				return
			end

			arg_24_0:GetLoader():RegisterInst(arg_24_0.UIFXList, arg_24_0:GetLoader():GetPrefab("effect/" .. iter_24_1, iter_24_1, true, function(arg_26_0)
				setParent(arg_26_0, arg_24_0.UIFXList)

				if iter_24_2.offset then
					tf(arg_26_0).localPosition = Vector3(unpack(iter_24_2.offset))
				end

				if iter_24_2.rotation then
					tf(arg_26_0).localRotation = Quaternion.Euler(unpack(iter_24_2.rotation))
				end
			end))
		end
	end

	local var_24_6 = var_24_2:Find("display")
	local var_24_7 = var_24_6:Find("mask/sea")

	GetImageSpriteFromAtlasAsync("chapter/pic/" .. var_24_1.assetSea, var_24_1.assetSea, var_24_7)

	arg_24_0.indexMin, arg_24_0.indexMax = var_24_0.indexMin, var_24_0.indexMax

	local var_24_8 = Vector2(arg_24_0.indexMin.y, ChapterConst.MaxRow * 0.5 - arg_24_0.indexMax.x - 1)
	local var_24_9 = Vector2(arg_24_0.indexMax.y - arg_24_0.indexMin.y + 1, arg_24_0.indexMax.x - arg_24_0.indexMin.x + 1)
	local var_24_10 = var_24_1.cellSize + var_24_1.cellSpace
	local var_24_11 = Vector2.Scale(var_24_8, var_24_10)
	local var_24_12 = Vector2.Scale(var_24_9, var_24_10)

	var_24_6.anchoredPosition = var_24_11 + var_24_12 * 0.5
	var_24_6.sizeDelta = var_24_12
	arg_24_0.restrictMap.anchoredPosition = var_24_11 + var_24_12 * 0.5
	arg_24_0.restrictMap.sizeDelta = var_24_12

	local var_24_13 = Vector2(math.floor(var_24_6.sizeDelta.x / var_24_10.x), math.floor(var_24_6.sizeDelta.y / var_24_10.y))
	local var_24_14 = var_24_6:Find("ABC")
	local var_24_15 = var_24_14:GetChild(0)
	local var_24_16 = var_24_14:GetComponent(typeof(GridLayoutGroup))

	var_24_16.cellSize = Vector2(var_24_1.cellSize.x, var_24_1.cellSize.y)
	var_24_16.spacing = Vector2(var_24_1.cellSpace.x, var_24_1.cellSpace.y)
	var_24_16.padding.left = var_24_1.cellSpace.x

	for iter_24_3 = var_24_14.childCount - 1, var_24_13.x, -1 do
		Destroy(var_24_14:GetChild(iter_24_3))
	end

	for iter_24_4 = var_24_14.childCount, var_24_13.x - 1 do
		Instantiate(var_24_15).transform:SetParent(var_24_14, false)
	end

	for iter_24_5 = 0, var_24_13.x - 1 do
		setText(var_24_14:GetChild(iter_24_5), string.char(string.byte("A") + iter_24_5))
	end

	local var_24_17 = var_24_6:Find("123")
	local var_24_18 = var_24_17:GetChild(0)
	local var_24_19 = var_24_17:GetComponent(typeof(GridLayoutGroup))

	var_24_19.cellSize = Vector2(var_24_1.cellSize.x, var_24_1.cellSize.y)
	var_24_19.spacing = Vector2(var_24_1.cellSpace.x, var_24_1.cellSpace.y)
	var_24_19.padding.top = var_24_1.cellSpace.y

	for iter_24_6 = var_24_17.childCount - 1, var_24_13.y, -1 do
		Destroy(var_24_17:GetChild(iter_24_6))
	end

	for iter_24_7 = var_24_17.childCount, var_24_13.y - 1 do
		Instantiate(var_24_18).transform:SetParent(var_24_17, false)
	end

	for iter_24_8 = 0, var_24_13.y - 1 do
		setText(var_24_17:GetChild(iter_24_8), 1 + iter_24_8)
	end

	local var_24_20 = var_24_6:Find("linev")
	local var_24_21 = var_24_20:GetChild(0)
	local var_24_22 = var_24_20:GetComponent(typeof(GridLayoutGroup))

	var_24_22.cellSize = Vector2(ChapterConst.LineCross, var_24_6.sizeDelta.y)
	var_24_22.spacing = Vector2(var_24_10.x - ChapterConst.LineCross, 0)
	var_24_22.padding.left = math.floor(var_24_22.spacing.x)

	for iter_24_9 = var_24_20.childCount - 1, math.max(var_24_13.x - 1, 0), -1 do
		if iter_24_9 > 0 then
			Destroy(var_24_20:GetChild(iter_24_9))
		end
	end

	for iter_24_10 = var_24_20.childCount, var_24_13.x - 2 do
		Instantiate(var_24_21).transform:SetParent(var_24_20, false)
	end

	local var_24_23 = var_24_6:Find("lineh")
	local var_24_24 = var_24_23:GetChild(0)
	local var_24_25 = var_24_23:GetComponent(typeof(GridLayoutGroup))

	var_24_25.cellSize = Vector2(var_24_6.sizeDelta.x, ChapterConst.LineCross)
	var_24_25.spacing = Vector2(0, var_24_10.y - ChapterConst.LineCross)
	var_24_25.padding.top = math.floor(var_24_25.spacing.y)

	for iter_24_11 = var_24_23.childCount - 1, math.max(var_24_13.y - 1, 0), -1 do
		if iter_24_11 > 0 then
			Destroy(var_24_23:GetChild(iter_24_11))
		end
	end

	for iter_24_12 = var_24_23.childCount, var_24_13.y - 2 do
		Instantiate(var_24_24).transform:SetParent(var_24_23, false)
	end

	local var_24_26 = GetOrAddComponent(var_24_6:Find("mask"), "RawImage")
	local var_24_27 = var_24_6:Find("seaBase/sea")

	if var_24_1.seaBase and var_24_1.seaBase ~= "" then
		setActive(var_24_27, true)
		GetImageSpriteFromAtlasAsync("chapter/pic/" .. var_24_1.seaBase, var_24_1.seaBase, var_24_27)

		var_24_26.enabled = true
		var_24_26.uvRect = UnityEngine.Rect.New(0, 0, 1, -1)
	else
		setActive(var_24_27, false)

		var_24_26.enabled = false
	end
end

function var_0_0.updatePoisonArea(arg_27_0)
	local var_27_0 = arg_27_0._tf:Find("plane/display/mask")
	local var_27_1 = GetOrAddComponent(var_27_0, "RawImage")

	if not var_27_1.enabled then
		return
	end

	var_27_1.texture = arg_27_0:getPoisonTex()
end

function var_0_0.getPoisonTex(arg_28_0)
	local var_28_0 = arg_28_0.contextData.chapterVO
	local var_28_1 = arg_28_0._tf:Find("plane/display")
	local var_28_2 = var_28_1.sizeDelta.x / var_28_1.sizeDelta.y
	local var_28_3 = 256
	local var_28_4 = math.floor(var_28_3 / var_28_2)
	local var_28_5

	if arg_28_0.preChapterId ~= var_28_0.id then
		var_28_5 = UnityEngine.Texture2D.New(var_28_3, var_28_4)
		arg_28_0.maskTexture = var_28_5
		arg_28_0.preChapterId = var_28_0.id
	else
		var_28_5 = arg_28_0.maskTexture
	end

	local var_28_6 = {}
	local var_28_7 = var_28_0:getPoisonArea(var_28_3 / var_28_1.sizeDelta.x)

	if arg_28_0.poisonRectDir == nil then
		var_28_6 = var_28_7
	else
		for iter_28_0, iter_28_1 in pairs(var_28_7) do
			if arg_28_0.poisonRectDir[iter_28_0] == nil then
				var_28_6[iter_28_0] = iter_28_1
			end
		end
	end

	local function var_28_8(arg_29_0)
		for iter_29_0 = arg_29_0.x, arg_29_0.w + arg_29_0.x do
			for iter_29_1 = arg_29_0.y, arg_29_0.h + arg_29_0.y do
				var_28_5:SetPixel(iter_29_0, iter_29_1, Color.New(1, 1, 1, 0))
			end
		end
	end

	for iter_28_2, iter_28_3 in pairs(var_28_6) do
		var_28_8(iter_28_3)
	end

	var_28_5:Apply()

	arg_28_0.poisonRectDir = var_28_7

	return var_28_5
end

function var_0_0.showFleetPoisonDamage(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = arg_30_0.contextData.chapterVO.fleets[arg_30_1].id
	local var_30_1 = arg_30_0.cellFleets[var_30_0]

	if var_30_1 then
		var_30_1:showPoisonDamage(arg_30_2)
	end
end

function var_0_0.clearPlane(arg_31_0)
	arg_31_0:killQuadTws()
	arg_31_0:killPresentTws()
	arg_31_0:ClearEdges()
	arg_31_0:hideQuadMark()

	arg_31_0.cellRoot = nil
	arg_31_0.quadRoot = nil
	arg_31_0.bottomMarkRoot = nil
	arg_31_0.topMarkRoot = nil
	arg_31_0.restrictMap = nil

	local var_31_0 = arg_31_0._tf:Find(ChapterConst.PlaneName):Find("display/seaBase/sea")

	clearImageSprite(var_31_0)
	arg_31_0:GetLoader():RemoveInst(arg_31_0._tf)
end

function var_0_0.initFleets(arg_32_0, arg_32_1)
	if arg_32_0.cellFleets then
		existCall(arg_32_1)

		return
	end

	local var_32_0 = arg_32_0.contextData.chapterVO

	arg_32_0.cellFleets = {}

	table.ParallelIpairsAsync(var_32_0.fleets, function(arg_33_0, arg_33_1, arg_33_2)
		if arg_33_1:getFleetType() == FleetType.Support then
			return arg_33_2()
		end

		arg_32_0:InitFleetCell(arg_33_1.id, arg_33_2)
	end, arg_32_1)
end

function var_0_0.InitFleetCell(arg_34_0, arg_34_1, arg_34_2)
	local var_34_0 = arg_34_0.contextData.chapterVO
	local var_34_1 = var_34_0:getFleetById(arg_34_1)

	if not var_34_1:isValid() then
		existCall(arg_34_2)

		return
	end

	local var_34_2
	local var_34_3 = arg_34_0:getFleetPool(var_34_1:getFleetType()):Dequeue()

	var_34_3.transform.localEulerAngles = Vector3(-var_34_0.theme.angle, 0, 0)

	setParent(var_34_3, arg_34_0.cellRoot, false)
	setActive(var_34_3, true)

	local var_34_4 = var_34_1:getFleetType()
	local var_34_5

	if var_34_4 == FleetType.Transport then
		var_34_5 = TransportCellView
	elseif var_34_4 == FleetType.Submarine then
		var_34_5 = SubCellView
	else
		var_34_5 = FleetCellView
	end

	local var_34_6 = var_34_5.New(var_34_3)

	var_34_6.fleetType = var_34_4

	if var_34_4 == FleetType.Normal or var_34_4 == FleetType.Submarine then
		var_34_6:SetAction(ChapterConst.ShipIdleAction)
	end

	var_34_6.tf.localPosition = var_34_0.theme:GetLinePosition(var_34_1.line.row, var_34_1.line.column)
	arg_34_0.cellFleets[arg_34_1] = var_34_6

	arg_34_0:RefreshFleetCell(arg_34_1, arg_34_2)
end

function var_0_0.RefreshFleetCells(arg_35_0, arg_35_1)
	if not arg_35_0.cellFleets then
		arg_35_0:initFleets(arg_35_1)

		return
	end

	local var_35_0 = arg_35_0.contextData.chapterVO
	local var_35_1 = {}

	for iter_35_0, iter_35_1 in pairs(arg_35_0.cellFleets) do
		if not var_35_0:getFleetById(iter_35_0) then
			table.insert(var_35_1, iter_35_0)
		end
	end

	for iter_35_2, iter_35_3 in pairs(var_35_1) do
		arg_35_0:ClearFleetCell(iter_35_3)
	end

	table.ParallelIpairsAsync(var_35_0.fleets, function(arg_36_0, arg_36_1, arg_36_2)
		if arg_36_1:getFleetType() == FleetType.Support then
			return arg_36_2()
		end

		if not arg_35_0.cellFleets[arg_36_1.id] then
			arg_35_0:InitFleetCell(arg_36_1.id, arg_36_2)
		else
			arg_35_0:RefreshFleetCell(arg_36_1.id, arg_36_2)
		end
	end, arg_35_1)
end

function var_0_0.RefreshFleetCell(arg_37_0, arg_37_1, arg_37_2)
	local var_37_0 = arg_37_0.contextData.chapterVO
	local var_37_1 = var_37_0:getFleetById(arg_37_1)
	local var_37_2 = arg_37_0.cellFleets[arg_37_1]
	local var_37_3
	local var_37_4

	if var_37_1:isValid() then
		if var_37_1:getFleetType() == FleetType.Transport then
			var_37_3 = var_37_1:getPrefab()
		else
			local var_37_5 = var_37_0:getMapShip(var_37_1)

			if var_37_5 then
				var_37_3 = var_37_5:getPrefab()
				var_37_4 = var_37_5:getAttachmentPrefab()
			end
		end
	end

	if not var_37_3 then
		arg_37_0:ClearFleetCell(arg_37_1)
		existCall(arg_37_2)

		return
	end

	var_37_2.go.name = "cell_fleet_" .. var_37_3

	var_37_2:SetLine(var_37_1.line)

	if var_37_2.fleetType == FleetType.Transport then
		var_37_2:LoadIcon(var_37_3, function()
			var_37_2:GetRotatePivot().transform.localRotation = var_37_1.rotation

			arg_37_0:updateFleet(arg_37_1, arg_37_2)
		end)
	else
		var_37_2:LoadSpine(var_37_3, nil, var_37_4, function()
			var_37_2:GetRotatePivot().transform.localRotation = var_37_1.rotation

			arg_37_0:updateFleet(arg_37_1, arg_37_2)
		end)
	end
end

function var_0_0.clearFleets(arg_40_0)
	if arg_40_0.cellFleets then
		for iter_40_0, iter_40_1 in pairs(arg_40_0.cellFleets) do
			arg_40_0:ClearFleetCell(iter_40_0)
		end

		arg_40_0.cellFleets = nil
	end
end

function var_0_0.ClearFleetCell(arg_41_0, arg_41_1)
	local var_41_0 = arg_41_0.cellFleets[arg_41_1]

	if not var_41_0 then
		return
	end

	var_41_0:Clear()
	LeanTween.cancel(var_41_0.go)
	setActive(var_41_0.go, false)
	setParent(var_41_0.go, arg_41_0.poolParent, false)
	arg_41_0:getFleetPool(var_41_0.fleetType):Enqueue(var_41_0.go, false)

	if arg_41_0.opBtns[arg_41_1] then
		Destroy(arg_41_0.opBtns[arg_41_1].gameObject)

		arg_41_0.opBtns[arg_41_1] = nil
	end

	arg_41_0.cellFleets[arg_41_1] = nil
end

function var_0_0.UpdateFleets(arg_42_0, arg_42_1)
	local var_42_0 = arg_42_0.contextData.chapterVO

	table.ParallelIpairsAsync(var_42_0.fleets, function(arg_43_0, arg_43_1, arg_43_2)
		if arg_43_1:getFleetType() == FleetType.Support then
			return arg_43_2()
		end

		arg_42_0:updateFleet(arg_43_1.id, arg_43_2)
	end, arg_42_1)
end

function var_0_0.updateFleet(arg_44_0, arg_44_1, arg_44_2)
	local var_44_0 = arg_44_0.contextData.chapterVO
	local var_44_1 = arg_44_0.cellFleets[arg_44_1]
	local var_44_2 = var_44_0:getFleetById(arg_44_1)

	if var_44_1 then
		local var_44_3 = var_44_2.line
		local var_44_4 = var_44_2:isValid()

		setActive(var_44_1.go, var_44_4)
		var_44_1:RefreshLinePosition(var_44_0, var_44_3)

		local var_44_5 = var_44_2:getFleetType()

		if var_44_5 == FleetType.Normal then
			local var_44_6 = var_44_0:GetEnemy(var_44_3.row, var_44_3.column)
			local var_44_7 = tobool(var_44_6)
			local var_44_8 = var_44_6 and var_44_6.attachment or nil
			local var_44_9 = var_44_0:existFleet(FleetType.Transport, var_44_3.row, var_44_3.column)

			var_44_1:SetSpineVisible(not var_44_7 and not var_44_9)

			local var_44_10 = table.indexof(var_44_0.fleets, var_44_2) == var_44_0.findex

			setActive(var_44_1.tfArrow, var_44_10)
			setActive(var_44_1.tfOp, false)

			local var_44_11 = arg_44_0.opBtns[arg_44_1]

			if not var_44_11 then
				var_44_11 = tf(Instantiate(var_44_1.tfOp))
				var_44_11.name = "op" .. arg_44_1

				var_44_11:SetParent(arg_44_0._tf, false)

				var_44_11.localEulerAngles = Vector3(-var_44_0.theme.angle, 0, 0)

				local var_44_12 = GetOrAddComponent(var_44_11, typeof(Canvas))

				GetOrAddComponent(go(var_44_11), typeof(GraphicRaycaster))

				var_44_12.overrideSorting = true
				var_44_12.sortingOrder = ChapterConst.PriorityMax
				arg_44_0.opBtns[arg_44_1] = var_44_11

				arg_44_0:UpdateOpBtns()
			end

			var_44_11.position = var_44_1.tfOp.position

			local var_44_13 = var_44_6 and ChapterConst.IsBossCell(var_44_6)
			local var_44_14 = false

			if var_44_7 and var_44_8 == ChapterConst.AttachChampion then
				local var_44_15 = var_44_0:getChampion(var_44_3.row, var_44_3.column):GetLastID()
				local var_44_16 = pg.expedition_data_template[var_44_15]

				if var_44_16 then
					var_44_14 = var_44_16.ai == ChapterConst.ExpeditionAILair
				end
			end

			var_44_13 = var_44_13 or var_44_14

			local var_44_17 = _.any(var_44_0.fleets, function(arg_45_0)
				return arg_45_0.id ~= var_44_2.id and arg_45_0:getFleetType() == FleetType.Normal and arg_45_0:isValid()
			end)
			local var_44_18 = var_44_10 and var_44_4 and var_44_7
			local var_44_19 = var_44_11:Find("retreat")

			setActive(var_44_19:Find("retreat"), var_44_18 and not var_44_13 and var_44_17)
			setActive(var_44_19:Find("escape"), var_44_18 and var_44_13)
			setActive(var_44_19, var_44_19:Find("retreat").gameObject.activeSelf or var_44_19:Find("escape").gameObject.activeSelf)

			if var_44_19.gameObject.activeSelf then
				onButton(arg_44_0, var_44_19, function()
					if arg_44_0.parent:isfrozen() then
						return
					end

					if var_44_13 then
						(function()
							local var_47_0 = {
								{
									1,
									0
								},
								{
									-1,
									0
								},
								{
									0,
									1
								},
								{
									0,
									-1
								}
							}

							for iter_47_0, iter_47_1 in ipairs(var_47_0) do
								if var_44_0:considerAsStayPoint(ChapterConst.SubjectPlayer, var_44_3.row + iter_47_1[1], var_44_3.column + iter_47_1[2]) and not var_44_0:existEnemy(ChapterConst.SubjectPlayer, var_44_3.row + iter_47_1[1], var_44_3.column + iter_47_1[2]) then
									arg_44_0:emit(LevelMediator2.ON_OP, {
										type = ChapterConst.OpMove,
										id = var_44_2.id,
										arg1 = var_44_3.row + iter_47_1[1],
										arg2 = var_44_3.column + iter_47_1[2],
										ordLine = var_44_2.line
									})

									return false
								end
							end

							pg.TipsMgr.GetInstance():ShowTips(i18n("no_way_to_escape"))

							return true
						end)()
					else
						pg.MsgboxMgr.GetInstance():ShowMsgBox({
							content = i18n("levelScene_who_to_retreat", var_44_2.name),
							onYes = function()
								arg_44_0:emit(LevelMediator2.ON_OP, {
									type = ChapterConst.OpRetreat,
									id = var_44_2.id
								})
							end
						})
					end
				end, SFX_UI_WEIGHANCHOR_WITHDRAW)
			end

			local var_44_20 = var_44_11:Find("exchange")

			setActive(var_44_20, false)
			setActive(var_44_1.tfAmmo, not var_44_9)

			local var_44_21, var_44_22 = var_44_0:getFleetAmmo(var_44_2)
			local var_44_23 = var_44_22 .. "/" .. var_44_21

			if var_44_22 == 0 then
				var_44_23 = setColorStr(var_44_23, COLOR_RED)
			end

			setText(var_44_1.tfAmmoText, var_44_23)

			if var_44_7 or var_44_9 then
				local var_44_24 = var_44_0:getChampion(var_44_3.row, var_44_3.column)

				if var_44_7 and var_44_8 == ChapterConst.AttachChampion and var_44_24:getPoolType() == ChapterConst.TemplateChampion then
					var_44_1.tfArrow.anchoredPosition = Vector2(0, 180)
					var_44_1.tfAmmo.anchoredPosition = Vector2(60, 100)
				else
					var_44_1.tfArrow.anchoredPosition = Vector2(0, 100)
					var_44_1.tfAmmo.anchoredPosition = Vector2(22, 56)
				end

				var_44_1.tfAmmo:SetAsLastSibling()
			else
				var_44_1.tfArrow.anchoredPosition = Vector2(0, 175)
				var_44_1.tfAmmo.anchoredPosition = Vector2(-60, 85)
			end

			if var_44_1:GetSpineRole() and var_44_10 and arg_44_0.lastSelectedId ~= var_44_2.id then
				if not var_44_7 and not var_44_9 and arg_44_0.lastSelectedId ~= -1 then
					var_44_1:TweenShining()
				end

				arg_44_0.lastSelectedId = var_44_2.id
			end

			local var_44_25 = var_44_0:existBarrier(var_44_3.row, var_44_3.column)

			var_44_1:SetActiveNoPassIcon(var_44_25)

			local var_44_26 = table.contains(var_44_2:GetStatusStrategy(), ChapterConst.StrategyIntelligenceRecorded)

			var_44_1:UpdateIconRecordedFlag(var_44_26)
		elseif var_44_5 == FleetType.Submarine then
			local var_44_27 = var_44_0:existEnemy(ChapterConst.SubjectPlayer, var_44_3.row, var_44_3.column) or var_44_0:existAlly(var_44_2)
			local var_44_28 = var_44_0.subAutoAttack == 1

			var_44_1:SetActiveModel(not var_44_27 and var_44_28)
			setActive(var_44_1.tfAmmo, not var_44_27)

			local var_44_29, var_44_30 = var_44_0:getFleetAmmo(var_44_2)
			local var_44_31 = var_44_30 .. "/" .. var_44_29

			if var_44_30 == 0 then
				var_44_31 = setColorStr(var_44_31, COLOR_RED)
			end

			setText(var_44_1.tfAmmoText, var_44_31)
		elseif var_44_5 == FleetType.Transport then
			setText(var_44_1.tfHpText, var_44_2:getRestHp() .. "/" .. var_44_2:getTotalHp())

			local var_44_32 = var_44_0:existEnemy(ChapterConst.SubjectPlayer, var_44_3.row, var_44_3.column)

			GetImageSpriteFromAtlasAsync("enemies/" .. var_44_2:getPrefab(), "", var_44_1.tfIcon, true)
			setActive(var_44_1.tfFighting, var_44_32)
		end
	end

	existCall(arg_44_2)
end

function var_0_0.UpdateOpBtns(arg_49_0)
	table.Foreach(arg_49_0.opBtns, function(arg_50_0, arg_50_1)
		setActive(arg_50_1, arg_49_0.quadState == ChapterConst.QuadStateNormal)
	end)
end

function var_0_0.GetCellFleet(arg_51_0, arg_51_1)
	return arg_51_0.cellFleets[arg_51_1]
end

function var_0_0.initTargetArrow(arg_52_0)
	local var_52_0 = arg_52_0.contextData.chapterVO

	arg_52_0.arrowTarget = cloneTplTo(arg_52_0.arrowTpl, arg_52_0._tf)

	local var_52_1 = arg_52_0.arrowTarget

	pg.ViewUtils.SetLayer(tf(var_52_1), Layer.UI)

	GetOrAddComponent(var_52_1, typeof(Canvas)).overrideSorting = true
	arg_52_0.arrowTarget.localEulerAngles = Vector3(-var_52_0.theme.angle, 0, 0)

	setActive(arg_52_0.arrowTarget, false)
end

function var_0_0.updateTargetArrow(arg_53_0, arg_53_1)
	local var_53_0 = arg_53_0.contextData.chapterVO
	local var_53_1 = ChapterCell.Line2Name(arg_53_1.row, arg_53_1.column)
	local var_53_2 = arg_53_0.cellRoot:Find(var_53_1)

	arg_53_0.arrowTarget:SetParent(var_53_2)

	local var_53_3, var_53_4 = (function()
		local var_54_0, var_54_1 = var_53_0:existEnemy(ChapterConst.SubjectPlayer, arg_53_1.row, arg_53_1.column)

		if not var_54_0 then
			return false
		end

		if var_54_1 == ChapterConst.AttachChampion then
			local var_54_2 = var_53_0:getChampion(arg_53_1.row, arg_53_1.column)

			if not var_54_2 then
				return false
			end

			return var_54_2:getPoolType() == "common", var_54_2:getScale() / 100
		elseif ChapterConst.IsEnemyAttach(var_54_1) then
			local var_54_3 = var_53_0:getChapterCell(arg_53_1.row, arg_53_1.column)

			if not var_54_3 or var_54_3.flag ~= ChapterConst.CellFlagActive then
				return false
			end

			local var_54_4 = pg.expedition_data_template[var_54_3.attachmentId]

			return var_54_4.icon_type == 2, var_54_4.scale / 100
		end
	end)()

	if var_53_3 then
		arg_53_0.arrowTarget.localPosition = Vector3(0, 20 + 80 * var_53_4, -80 * var_53_4)
	else
		arg_53_0.arrowTarget.localPosition = Vector3(0, 20, 0)
	end

	local var_53_5 = arg_53_0.arrowTarget:GetComponent(typeof(Canvas))

	if var_53_5 then
		var_53_5.sortingOrder = arg_53_1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityTopMark
	end
end

function var_0_0.clearTargetArrow(arg_55_0)
	if not IsNil(arg_55_0.arrowTarget) then
		Destroy(arg_55_0.arrowTarget)

		arg_55_0.arrowTarget = nil
	end
end

function var_0_0.InitDestinationMark(arg_56_0)
	local var_56_0 = cloneTplTo(arg_56_0.destinationMarkTpl, arg_56_0._tf)

	pg.ViewUtils.SetLayer(tf(var_56_0), Layer.UI)

	GetOrAddComponent(var_56_0, typeof(Canvas)).overrideSorting = true

	setActive(var_56_0, false)

	local var_56_1 = arg_56_0.contextData.chapterVO

	tf(var_56_0).localEulerAngles = Vector3(-var_56_1.theme.angle, 0, 0)
	arg_56_0.destinationMark = tf(var_56_0)
end

function var_0_0.UpdateDestinationMark(arg_57_0, arg_57_1)
	if not arg_57_1 then
		arg_57_0.destinationMark:SetParent(arg_57_0._tf)
		setActive(go(arg_57_0.destinationMark), false)

		return
	end

	setActive(go(arg_57_0.destinationMark), true)

	local var_57_0 = ChapterCell.Line2Name(arg_57_1.row, arg_57_1.column)
	local var_57_1 = arg_57_0.cellRoot:Find(var_57_0)

	arg_57_0.destinationMark:SetParent(var_57_1)

	arg_57_0.destinationMark.localPosition = Vector3(0, 40, -40)

	local var_57_2 = arg_57_0.destinationMark:GetComponent(typeof(Canvas))

	if var_57_2 then
		var_57_2.sortingOrder = arg_57_1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityTopMark
	end
end

function var_0_0.ClearDestinationMark(arg_58_0)
	if not IsNil(arg_58_0.destinationMark) then
		Destroy(arg_58_0.destinationMark)

		arg_58_0.destinationMark = nil
	end
end

function var_0_0.initChampions(arg_59_0, arg_59_1)
	if arg_59_0.cellChampions then
		existCall(arg_59_1)

		return
	end

	arg_59_0.cellChampions = {}

	local var_59_0 = arg_59_0.contextData.chapterVO

	table.ParallelIpairsAsync(var_59_0.champions, function(arg_60_0, arg_60_1, arg_60_2)
		arg_59_0.cellChampions[arg_60_0] = false

		if arg_60_1.flag ~= ChapterConst.CellFlagDisabled then
			arg_59_0:InitChampion(arg_60_0, arg_60_2)
		else
			arg_60_2()
		end
	end, arg_59_1)
end

function var_0_0.InitChampion(arg_61_0, arg_61_1, arg_61_2)
	local var_61_0 = arg_61_0.contextData.chapterVO
	local var_61_1 = var_61_0.champions[arg_61_1]
	local var_61_2 = var_61_1:getPoolType()
	local var_61_3 = arg_61_0:getChampionPool(var_61_2):Dequeue()

	var_61_3.name = "cell_champion_" .. var_61_1:getPrefab()
	var_61_3.transform.localEulerAngles = Vector3(-var_61_0.theme.angle, 0, 0)

	setParent(var_61_3, arg_61_0.cellRoot, false)
	setActive(var_61_3, true)

	local var_61_4

	if var_61_2 == ChapterConst.TemplateChampion then
		var_61_4 = DynamicChampionCellView
	elseif var_61_2 == ChapterConst.TemplateEnemy then
		var_61_4 = DynamicEggCellView
	elseif var_61_2 == ChapterConst.TemplateOni then
		var_61_4 = OniCellView
	end

	local var_61_5 = var_61_4.New(var_61_3)

	arg_61_0.cellChampions[arg_61_1] = var_61_5

	var_61_5:SetLine({
		row = var_61_1.row,
		column = var_61_1.column
	})
	var_61_5:SetPoolType(var_61_2)

	if var_61_5.GetRotatePivot then
		tf(var_61_5:GetRotatePivot()).localRotation = var_61_1.rotation
	end

	if var_61_2 == ChapterConst.TemplateChampion then
		var_61_5:SetAction(ChapterConst.ShipIdleAction)

		if var_61_1.flag == ChapterConst.CellFlagDiving then
			var_61_5:SetAction(ChapterConst.ShipSwimAction)
		end

		var_61_5:LoadSpine(var_61_1:getPrefab(), var_61_1:getScale(), var_61_1:getConfig("effect_prefab"), function()
			arg_61_0:updateChampion(arg_61_1, arg_61_2)
		end)
	elseif var_61_2 == ChapterConst.TemplateEnemy then
		var_61_5:LoadIcon(var_61_1:getPrefab(), var_61_1:getConfigTable(), function()
			arg_61_0:updateChampion(arg_61_1, arg_61_2)
		end)
	elseif var_61_2 == ChapterConst.TemplateOni then
		arg_61_0:updateChampion(arg_61_1, arg_61_2)
	end
end

function var_0_0.updateChampions(arg_64_0, arg_64_1)
	table.ParallelIpairsAsync(arg_64_0.cellChampions, function(arg_65_0, arg_65_1, arg_65_2)
		arg_64_0:updateChampion(arg_65_0, arg_65_2)
	end, arg_64_1)
end

function var_0_0.updateChampion(arg_66_0, arg_66_1, arg_66_2)
	local var_66_0 = arg_66_0.contextData.chapterVO
	local var_66_1 = arg_66_0.cellChampions[arg_66_1]
	local var_66_2 = var_66_0.champions[arg_66_1]

	if var_66_1 and var_66_2 then
		var_66_1:UpdateChampionCell(var_66_0, var_66_2, arg_66_2)
	end
end

function var_0_0.updateOni(arg_67_0)
	local var_67_0 = arg_67_0.contextData.chapterVO
	local var_67_1

	for iter_67_0, iter_67_1 in ipairs(var_67_0.champions) do
		if iter_67_1.attachment == ChapterConst.AttachOni then
			var_67_1 = iter_67_0

			break
		end
	end

	if var_67_1 then
		arg_67_0:updateChampion(var_67_1)
	end
end

function var_0_0.clearChampions(arg_68_0)
	if arg_68_0.cellChampions then
		for iter_68_0, iter_68_1 in ipairs(arg_68_0.cellChampions) do
			if iter_68_1 then
				iter_68_1:Clear()
				LeanTween.cancel(iter_68_1.go)
				setActive(iter_68_1.go, false)
				setParent(iter_68_1.go, arg_68_0.poolParent, false)
				arg_68_0:getChampionPool(iter_68_1:GetPoolType()):Enqueue(iter_68_1.go, false)
			end
		end

		arg_68_0.cellChampions = nil
	end
end

function var_0_0.initCell(arg_69_0, arg_69_1, arg_69_2)
	local var_69_0 = arg_69_0.contextData.chapterVO
	local var_69_1 = var_69_0:getChapterCell(arg_69_1, arg_69_2)

	if var_69_1 then
		local var_69_2 = var_69_0.theme.cellSize
		local var_69_3 = ChapterCell.Line2QuadName(arg_69_1, arg_69_2)
		local var_69_4

		if var_69_1:IsWalkable() then
			arg_69_0:GetLoader():RegisterInst(arg_69_0.quadRoot, arg_69_0:GetLoader():GetPrefab("chapter/cell_quad", "", false, function(arg_70_0)
				var_69_4 = arg_70_0.transform
			end))

			var_69_4.name = var_69_3

			var_69_4:SetParent(arg_69_0.quadRoot, false)

			var_69_4.sizeDelta = var_69_2
			var_69_4.anchoredPosition = var_69_0.theme:GetLinePosition(arg_69_1, arg_69_2)

			var_69_4:SetAsLastSibling()
			onButton(arg_69_0, var_69_4, function()
				if arg_69_0:isfrozen() then
					return
				end

				arg_69_0:ClickGridCell(var_69_1)
			end, SFX_CONFIRM)
		end

		local var_69_5 = ChapterCell.Line2Name(arg_69_1, arg_69_2)
		local var_69_6

		arg_69_0:GetLoader():RegisterInst(arg_69_0.cellRoot, arg_69_0:GetLoader():GetPrefab("chapter/cell", "", false, function(arg_72_0)
			var_69_6 = arg_72_0.transform
		end))

		var_69_6.name = var_69_5

		var_69_6:SetParent(arg_69_0.cellRoot, false)

		var_69_6.sizeDelta = var_69_2
		var_69_6.anchoredPosition = var_69_0.theme:GetLinePosition(arg_69_1, arg_69_2)

		var_69_6:SetAsLastSibling()

		local var_69_7 = var_69_6:Find(ChapterConst.ChildItem)

		var_69_7.localEulerAngles = Vector3(-var_69_0.theme.angle, 0, 0)

		setActive(var_69_7, var_69_1.item)

		local var_69_8 = ItemCell.New(var_69_7, arg_69_1, arg_69_2)

		arg_69_0.itemCells[ChapterCell.Line2Name(arg_69_1, arg_69_2)] = var_69_8

		var_69_8:Init(var_69_1)

		var_69_6:Find(ChapterConst.ChildAttachment).localEulerAngles = Vector3(-var_69_0.theme.angle, 0, 0)
	end
end

function var_0_0.clearCell(arg_73_0, arg_73_1, arg_73_2)
	local var_73_0 = ChapterCell.Line2Name(arg_73_1, arg_73_2)
	local var_73_1 = ChapterCell.Line2QuadName(arg_73_1, arg_73_2)
	local var_73_2 = arg_73_0.cellRoot:Find(var_73_0)
	local var_73_3 = arg_73_0.quadRoot:Find(var_73_1)

	if not IsNil(var_73_3) then
		if arg_73_0.quadTws[var_73_1] then
			LeanTween.cancel(arg_73_0.quadTws[var_73_1].uniqueId)

			arg_73_0.quadTws[var_73_1] = nil
		end

		local var_73_4 = var_73_3:Find("grid"):GetComponent(typeof(Image))

		var_73_4.sprite = LoadSprite("chapter/pic/cellgrid", "cell_grid")
		var_73_4.material = nil
	end
end

function var_0_0.UpdateItemCells(arg_74_0)
	local var_74_0 = arg_74_0.contextData.chapterVO

	if not var_74_0 then
		return
	end

	for iter_74_0, iter_74_1 in pairs(arg_74_0.itemCells) do
		local var_74_1 = iter_74_1:GetOriginalInfo()
		local var_74_2 = var_74_1 and var_74_1.item
		local var_74_3 = ItemCell.TransformItemAsset(var_74_0, var_74_2)

		iter_74_1:UpdateAsset(var_74_3)
	end
end

function var_0_0.updateAttachments(arg_75_0)
	for iter_75_0 = 0, ChapterConst.MaxRow - 1 do
		for iter_75_1 = 0, ChapterConst.MaxColumn - 1 do
			arg_75_0:updateAttachment(iter_75_0, iter_75_1)
		end
	end

	arg_75_0:updateExtraAttachments()
	arg_75_0:updateCoastalGunAttachArea()
	arg_75_0:displayEscapeGrid()
end

function var_0_0.UpdateFloor(arg_76_0)
	local var_76_0 = arg_76_0.contextData.chapterVO
	local var_76_1 = var_76_0.cells
	local var_76_2 = {}

	for iter_76_0, iter_76_1 in pairs(var_76_1) do
		local var_76_3 = iter_76_1:GetFlagList()

		for iter_76_2, iter_76_3 in pairs(var_76_3) do
			var_76_2[iter_76_3] = var_76_2[iter_76_3] or {}

			table.insert(var_76_2[iter_76_3], iter_76_1)
		end
	end

	if var_76_2[ChapterConst.FlagBanaiAirStrike] and next(var_76_2[ChapterConst.FlagBanaiAirStrike]) then
		arg_76_0:hideQuadMark(ChapterConst.MarkBanaiAirStrike)
		arg_76_0:showQuadMark(var_76_2[ChapterConst.FlagBanaiAirStrike], ChapterConst.MarkBanaiAirStrike, "cell_coastal_gun", Vector2(110, 110), nil, true)
	end

	arg_76_0:updatePoisonArea()

	if var_76_2[ChapterConst.FlagLava] and next(var_76_2[ChapterConst.FlagLava]) then
		arg_76_0:hideQuadMark(ChapterConst.MarkLava)
		arg_76_0:showQuadMark(var_76_2[ChapterConst.FlagLava], ChapterConst.MarkLava, "cell_lava", Vector2(110, 110), nil, true)
	end

	if var_76_2[ChapterConst.FlagNightmare] and next(var_76_2[ChapterConst.FlagNightmare]) then
		arg_76_0:hideQuadMark(ChapterConst.MarkNightMare)
		arg_76_0:hideQuadMark(ChapterConst.MarkHideNight)

		local var_76_4 = var_76_0:getExtraFlags()

		if table.contains(var_76_4, ChapterConst.StatusDay) then
			arg_76_0:showQuadMark(var_76_2[ChapterConst.FlagNightmare], ChapterConst.MarkHideNight, "cell_hidden_nightmare", Vector2(110, 110), nil, true)
		elseif table.contains(var_76_4, ChapterConst.StatusNight) then
			arg_76_0:showQuadMark(var_76_2[ChapterConst.FlagNightmare], ChapterConst.MarkNightMare, "cell_nightmare", Vector2(110, 110), nil, true)
		end
	end

	local var_76_5 = {}

	for iter_76_4, iter_76_5 in pairs(var_76_0:GetChapterCellAttachemnts()) do
		if iter_76_5.data == ChapterConst.StoryTrigger then
			local var_76_6 = pg.map_event_template[iter_76_5.attachmentId]

			assert(var_76_6, "map_event_template not exists " .. iter_76_5.attachmentId)

			if var_76_6 and var_76_6.c_type == ChapterConst.EvtType_AdditionalFloor then
				var_76_5[var_76_6.icon] = var_76_5[var_76_6.icon] or {}

				table.insert(var_76_5[var_76_6.icon], iter_76_5)
			end
		end
	end

	for iter_76_6, iter_76_7 in pairs(var_76_5) do
		arg_76_0:hideQuadMark(iter_76_6)
		arg_76_0:showQuadMark(iter_76_7, iter_76_6, iter_76_6, Vector2(110, 110), nil, true)
	end

	local var_76_7 = var_76_0:getConfig("alarm_cell")

	if var_76_7 and #var_76_7 > 0 then
		local var_76_8 = var_76_7[3]

		arg_76_0:ClearEdges(var_76_8)
		arg_76_0:ClearEdges(var_76_8 .. "corner")
		arg_76_0:AddEdgePool(var_76_8, "chapter/celltexture/" .. var_76_8, "")
		arg_76_0:AddEdgePool(var_76_8 .. "_corner", "chapter/celltexture/" .. var_76_8 .. "_corner", "")

		local var_76_9 = _.map(var_76_7[1], function(arg_77_0)
			return {
				row = arg_77_0[1],
				column = arg_77_0[2]
			}
		end)

		arg_76_0:AddOutlines(var_76_9, nil, var_76_7[5], var_76_7[4], var_76_8)

		local var_76_10 = var_76_7[2]

		arg_76_0:hideQuadMark(var_76_10)
		arg_76_0:showQuadMark(var_76_9, var_76_10, var_76_10, Vector2(104, 104), nil, true)
	end

	arg_76_0:HideMissileAimingMarks()

	if var_76_2[ChapterConst.FlagMissleAiming] and next(var_76_2[ChapterConst.FlagMissleAiming]) then
		arg_76_0:ShowMissileAimingMarks(var_76_2[ChapterConst.FlagMissleAiming])
	end

	local var_76_11 = var_76_0.fleet

	if var_76_0:isPlayingWithBombEnemy() then
		local var_76_12 = _.map({
			{
				-1,
				0
			},
			{
				1,
				0
			},
			{
				0,
				-1
			},
			{
				0,
				1
			}
		}, function(arg_78_0)
			return {
				row = arg_78_0[1] + var_76_11.line.row,
				column = arg_78_0[2] + var_76_11.line.column
			}
		end)

		arg_76_0:showQuadMark(var_76_12, ChapterConst.MarkBomb, "cell_bomb", Vector2(100, 100), nil, true)
	end
end

function var_0_0.updateExtraAttachments(arg_79_0)
	local var_79_0 = arg_79_0.contextData.chapterVO
	local var_79_1 = var_79_0:GetChapterCellAttachemnts()

	for iter_79_0, iter_79_1 in pairs(var_79_1) do
		local var_79_2 = iter_79_1.row
		local var_79_3 = iter_79_1.column
		local var_79_4 = arg_79_0.cellRoot:Find(iter_79_0):Find(ChapterConst.ChildAttachment)
		local var_79_5 = pg.map_event_template[iter_79_1.attachmentId]
		local var_79_6 = iter_79_1.data
		local var_79_7

		if var_79_6 == ChapterConst.StoryTrigger and var_79_5.c_type ~= ChapterConst.EvtType_AdditionalFloor then
			var_79_7 = MapEventStoryTriggerCellView
		end

		local var_79_8 = arg_79_0.extraAttachmentCells[iter_79_0]

		if var_79_8 and var_79_8.class ~= var_79_7 then
			var_79_8:Clear()

			var_79_8 = nil
			arg_79_0.extraAttachmentCells[iter_79_0] = nil
		end

		if var_79_7 then
			if not var_79_8 then
				var_79_8 = var_79_7.New(var_79_4)
				arg_79_0.extraAttachmentCells[iter_79_0] = var_79_8
			end

			var_79_8.info = iter_79_1
			var_79_8.chapter = var_79_0

			var_79_8:SetLine({
				row = var_79_2,
				column = var_79_3
			})
			var_79_8:Update()
		end
	end
end

function var_0_0.updateAttachment(arg_80_0, arg_80_1, arg_80_2)
	local var_80_0 = arg_80_0.contextData.chapterVO
	local var_80_1 = var_80_0:getChapterCell(arg_80_1, arg_80_2)

	if not var_80_1 then
		return
	end

	local var_80_2 = ChapterCell.Line2Name(arg_80_1, arg_80_2)
	local var_80_3 = arg_80_0.cellRoot:Find(var_80_2):Find(ChapterConst.ChildAttachment)
	local var_80_4
	local var_80_5 = {}

	if ChapterConst.IsEnemyAttach(var_80_1.attachment) then
		local var_80_6 = pg.expedition_data_template[var_80_1.attachmentId]

		assert(var_80_6, "expedition_data_template not exist: " .. var_80_1.attachmentId)

		if var_80_1.flag == ChapterConst.CellFlagDisabled then
			if var_80_1.attachment ~= ChapterConst.AttachAmbush then
				var_80_4 = EnemyDeadCellView
				var_80_5.chapter = var_80_0
				var_80_5.config = var_80_6
			end
		elseif var_80_1.flag == ChapterConst.CellFlagActive then
			var_80_4 = var_80_6.icon_type == 1 and StaticEggCellView or StaticChampionCellView
			var_80_5.config = var_80_6
			var_80_5.chapter = var_80_0
			var_80_5.viewParent = arg_80_0
		end
	elseif var_80_1.attachment == ChapterConst.AttachBox then
		var_80_4 = AttachmentBoxCell
	elseif var_80_1.attachment == ChapterConst.AttachSupply then
		var_80_4 = AttachmentSupplyCell
	elseif var_80_1.attachment == ChapterConst.AttachTransport_Target then
		var_80_4 = AttachmentTransportTargetCell
	elseif var_80_1.attachment == ChapterConst.AttachStory then
		if var_80_1.data == ChapterConst.Story then
			var_80_4 = MapEventStoryCellView
		elseif var_80_1.data == ChapterConst.StoryObstacle then
			var_80_4 = MapEventStoryObstacleCellView
			var_80_5.chapter = var_80_0
		end
	elseif var_80_1.attachment == ChapterConst.AttachBomb_Enemy then
		var_80_4 = AttachmentBombEnemyCell
	elseif var_80_1.attachment == ChapterConst.AttachLandbase then
		local var_80_7 = pg.land_based_template[var_80_1.attachmentId]

		assert(var_80_7, "land_based_template not exist: " .. var_80_1.attachmentId)

		if var_80_7.type == ChapterConst.LBCoastalGun then
			var_80_4 = AttachmentLBCoastalGunCell
		elseif var_80_7.type == ChapterConst.LBHarbor then
			var_80_4 = AttachmentLBHarborCell
		elseif var_80_7.type == ChapterConst.LBDock then
			var_80_4 = AttachmentLBDockCell
			var_80_5.chapter = var_80_0
		elseif var_80_7.type == ChapterConst.LBAntiAir then
			var_80_4 = AttachmentLBAntiAirCell
			var_80_5.info = var_80_1
			var_80_5.chapter = var_80_0
			var_80_5.grid = arg_80_0
		elseif var_80_7.type == ChapterConst.LBFogLightBase then
			var_80_4 = AttachmentLBFogLightBase
		elseif var_80_7.type == ChapterConst.LBIdle and var_80_1.attachmentId == ChapterConst.LBIDAirport then
			var_80_4 = AttachmentLBAirport
			var_80_5.extraFlagList = var_80_0:getExtraFlags()
		end
	elseif var_80_1.attachment == ChapterConst.AttachBarrier then
		var_80_4 = AttachmentBarrierCell
	elseif var_80_1.attachment == ChapterConst.AttachNone then
		var_80_5.fadeAnim = (function()
			local var_81_0 = arg_80_0.attachmentCells[var_80_2]

			if not var_81_0 then
				return
			end

			if var_81_0.class ~= StaticEggCellView and var_81_0.class ~= StaticChampionCellView then
				return
			end

			local var_81_1 = var_81_0.info

			if not var_81_1 then
				return
			end

			return pg.expedition_data_template[var_81_1.attachmentId].dungeon_id == 0
		end)()
	end

	if var_80_5.fadeAnim then
		arg_80_0:PlayAttachmentEffect(arg_80_1, arg_80_2, "miwuxiaosan")
	end

	local var_80_8 = arg_80_0.attachmentCells[var_80_2]

	if var_80_8 and var_80_8.class ~= var_80_4 then
		var_80_8:Clear()

		var_80_8 = nil
		arg_80_0.attachmentCells[var_80_2] = nil
	end

	if var_80_4 then
		if not var_80_8 then
			var_80_8 = var_80_4.New(var_80_3)

			var_80_8:SetLine({
				row = arg_80_1,
				column = arg_80_2
			})

			arg_80_0.attachmentCells[var_80_2] = var_80_8
		end

		var_80_8.info = var_80_1

		for iter_80_0, iter_80_1 in pairs(var_80_5) do
			var_80_8[iter_80_0] = iter_80_1
		end

		var_80_8:Update()
	end
end

function var_0_0.InitWalls(arg_82_0)
	local var_82_0 = arg_82_0.contextData.chapterVO

	for iter_82_0 = arg_82_0.indexMin.x, arg_82_0.indexMax.x do
		for iter_82_1 = arg_82_0.indexMin.y, arg_82_0.indexMax.y do
			local var_82_1 = var_82_0:GetRawChapterCell(iter_82_0, iter_82_1)

			if var_82_1 then
				local var_82_2 = ChapterConst.ForbiddenUp

				while var_82_2 > 0 do
					arg_82_0:InitWallDirection(var_82_1, var_82_2)

					var_82_2 = var_82_2 / 2
				end
			end
		end
	end

	for iter_82_2, iter_82_3 in pairs(arg_82_0.walls) do
		if iter_82_3.WallPrefabs then
			iter_82_3:SetAsset(iter_82_3.WallPrefabs[5 - iter_82_3.BanCount])
		end
	end
end

local var_0_2 = {
	[ChapterConst.ForbiddenUp] = {
		-1,
		0
	},
	[ChapterConst.ForbiddenDown] = {
		1,
		0
	},
	[ChapterConst.ForbiddenLeft] = {
		0,
		-1
	},
	[ChapterConst.ForbiddenRight] = {
		0,
		1
	}
}

function var_0_0.InitWallDirection(arg_83_0, arg_83_1, arg_83_2)
	local var_83_0 = arg_83_0.contextData.chapterVO

	if bit.band(arg_83_1.forbiddenDirections, arg_83_2) == 0 then
		return
	end

	if arg_83_1.walkable == false then
		return
	end

	local var_83_1 = var_0_2[arg_83_2]
	local var_83_2 = 2 * arg_83_1.row + var_83_1[1]
	local var_83_3 = 2 * arg_83_1.column + var_83_1[2]
	local var_83_4 = var_83_0:GetRawChapterCell(arg_83_1.row + var_83_1[1], arg_83_1.column + var_83_1[2])
	local var_83_5 = not var_83_4 or var_83_4.walkable == false
	local var_83_6 = var_83_2 .. "_" .. var_83_3
	local var_83_7 = arg_83_0.walls[var_83_6]

	if not var_83_7 then
		local var_83_8 = var_83_0.theme:GetLinePosition(arg_83_1.row, arg_83_1.column)

		var_83_8.x = var_83_8.x + var_83_1[2] * (var_83_0.theme.cellSize.x + var_83_0.theme.cellSpace.x) * 0.5
		var_83_8.y = var_83_8.y - var_83_1[1] * (var_83_0.theme.cellSize.y + var_83_0.theme.cellSpace.y) * 0.5

		local var_83_9 = WallCell.New(var_83_2, var_83_3, bit.band(arg_83_2, ChapterConst.ForbiddenRow) > 0, var_83_8)

		var_83_9.girdParent = arg_83_0
		arg_83_0.walls[var_83_6] = var_83_9
		var_83_7 = var_83_9

		local var_83_10 = var_83_0.wallAssets[arg_83_1.row .. "_" .. arg_83_1.column]

		if var_83_10 then
			var_83_7.WallPrefabs = var_83_10
		end
	end

	var_83_7.BanCount = var_83_7.BanCount + (var_83_5 and 2 or 1)
end

function var_0_0.UpdateWeatherCells(arg_84_0, arg_84_1)
	local var_84_0 = arg_84_0.contextData.chapterVO

	arg_84_1 = arg_84_1 or underscore.keys(var_84_0.cells)

	local var_84_1 = var_84_0:IsFogStage()

	for iter_84_0, iter_84_1 in ipairs(arg_84_1) do
		local var_84_2 = var_84_0.cells[iter_84_1]
		local var_84_3
		local var_84_4 = var_84_2:GetWeatherFlagList()

		if #var_84_4 > 0 then
			var_84_3 = MapWeatherCellView
		end

		local var_84_5 = arg_84_0.weatherCells[iter_84_1]

		if var_84_5 and var_84_5.class ~= var_84_3 then
			var_84_5:Clear()

			var_84_5 = nil
			arg_84_0.weatherCells[iter_84_1] = nil
		end

		if var_84_3 then
			if not var_84_5 then
				local var_84_6 = arg_84_0.cellRoot:Find(iter_84_1):Find(ChapterConst.ChildAttachment)

				var_84_5 = var_84_3.New(var_84_6)

				var_84_5:SetLine({
					row = var_84_2.row,
					column = var_84_2.column
				})

				arg_84_0.weatherCells[iter_84_1] = var_84_5
			end

			var_84_5.info = var_84_2

			var_84_5:Update(var_84_4)
		end

		if var_84_1 then
			local var_84_7 = var_84_0:GetEnemy(var_84_2.row, var_84_2.column)

			if tobool(var_84_7) then
				arg_84_0:updateAttachment(var_84_2.row, var_84_2.column)
			end
		end
	end
end

function var_0_0.updateFogCells(arg_85_0)
	local var_85_0 = arg_85_0.contextData.chapterVO

	for iter_85_0, iter_85_1 in pairs(var_85_0.cells) do
		local var_85_1 = ChapterCell.Line2Name(iter_85_1.row, iter_85_1.column)
		local var_85_2 = arg_85_0.cellRoot:Find(var_85_1)

		setImageAlpha(var_85_2:Find(ChapterConst.ChildVisible .. "/mask"), iter_85_1:IsVisible() and 0 or 0.4)
	end
end

function var_0_0.updateQuadCells(arg_86_0, arg_86_1)
	arg_86_1 = arg_86_1 or ChapterConst.QuadStateNormal
	arg_86_0.quadState = arg_86_1

	arg_86_0:updateQuadBase()

	if arg_86_1 == ChapterConst.QuadStateNormal then
		arg_86_0:UpdateQuadStateNormal()
	elseif arg_86_1 == ChapterConst.QuadStateBarrierSetting then
		arg_86_0:UpdateQuadStateBarrierSetting()
	elseif arg_86_1 == ChapterConst.QuadStateTeleportSub then
		arg_86_0:UpdateQuadStateTeleportSub()
	elseif arg_86_1 == ChapterConst.QuadStateMissileStrike or arg_86_1 == ChapterConst.QuadStateAirSuport then
		arg_86_0:UpdateQuadStateMissileStrike()
	elseif arg_86_1 == ChapterConst.QuadStateExpel then
		arg_86_0:UpdateQuadStateAirExpel()
	end

	arg_86_0:UpdateOpBtns()
end

function var_0_0.PlayQuadsParallelAnim(arg_87_0, arg_87_1)
	arg_87_0:frozen()
	table.ParallelIpairsAsync(arg_87_1, function(arg_88_0, arg_88_1, arg_88_2)
		local var_88_0 = ChapterCell.Line2QuadName(arg_88_1.row, arg_88_1.column)
		local var_88_1 = arg_87_0.quadRoot:Find(var_88_0)

		arg_87_0:cancelQuadTween(var_88_0, var_88_1)
		setImageAlpha(var_88_1, 0.4)

		local var_88_2 = LeanTween.scale(var_88_1, Vector3.one, 0.2):setFrom(Vector3.zero):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(arg_88_2))

		arg_87_0.presentTws[var_88_0] = {
			uniqueId = var_88_2.uniqueId
		}
	end, function()
		arg_87_0:unfrozen()
	end)
end

function var_0_0.updateQuadBase(arg_90_0)
	local var_90_0 = arg_90_0.contextData.chapterVO

	if var_90_0.fleet == nil then
		return
	end

	arg_90_0:killPresentTws()

	local function var_90_1(arg_91_0)
		if not arg_91_0 or not arg_91_0:IsWalkable() then
			return
		end

		local var_91_0 = arg_91_0.row
		local var_91_1 = arg_91_0.column
		local var_91_2 = ChapterCell.Line2QuadName(var_91_0, var_91_1)
		local var_91_3 = arg_90_0.quadRoot:Find(var_91_2)

		var_91_3.localScale = Vector3.one

		local var_91_4 = var_91_3:Find("grid"):GetComponent(typeof(Image))
		local var_91_5 = var_90_0:getChampion(var_91_0, var_91_1)

		if var_91_5 and var_91_5.flag == ChapterConst.CellFlagActive and var_91_5.trait ~= ChapterConst.TraitLurk and var_90_0:getChampionVisibility(var_91_5) and not var_90_0:existFleet(FleetType.Transport, var_91_0, var_91_1) then
			arg_90_0:startQuadTween(var_91_2, var_91_3)
			setImageSprite(var_91_3, LoadSprite("chapter/pic/cellgrid", "cell_enemy"))
			setImageSprite(var_91_3:Find("grid"), LoadSprite("chapter/pic/cellgrid", "cell_enemy_grid"))

			var_91_4.material = arg_90_0.material_Add

			return
		end

		local var_91_6 = var_90_0:GetRawChapterAttachemnt(var_91_0, var_91_1)

		if var_91_6 then
			local var_91_7 = var_90_0:getQuadCellPic(var_91_6)

			if var_91_7 then
				arg_90_0:startQuadTween(var_91_2, var_91_3)
				setImageSprite(var_91_3, LoadSprite("chapter/pic/cellgrid", var_91_7))

				return
			end
		end

		if var_90_0:getChapterCell(var_91_0, var_91_1) then
			local var_91_8 = var_90_0:getQuadCellPic(arg_91_0)

			if var_91_8 then
				arg_90_0:startQuadTween(var_91_2, var_91_3)

				if var_91_8 == "cell_enemy" then
					setImageSprite(var_91_3:Find("grid"), LoadSprite("chapter/pic/cellgrid", "cell_enemy_grid"))

					var_91_4.material = arg_90_0.material_Add
				else
					setImageSprite(var_91_3:Find("grid"), LoadSprite("chapter/pic/cellgrid", "cell_grid"))

					var_91_4.material = nil
				end

				setImageSprite(var_91_3, LoadSprite("chapter/pic/cellgrid", var_91_8))

				return
			end
		end

		arg_90_0:cancelQuadTween(var_91_2, var_91_3)
		setImageAlpha(var_91_3, ChapterConst.CellEaseOutAlpha)
		setImageSprite(var_91_3, LoadSprite("chapter/pic/cellgrid", "cell_normal"))
		setImageSprite(var_91_3:Find("grid"), LoadSprite("chapter/pic/cellgrid", "cell_grid"))

		var_91_4.material = nil
	end

	for iter_90_0, iter_90_1 in pairs(var_90_0.cells) do
		var_90_1(iter_90_1)
	end

	if var_90_0:isPlayingWithBombEnemy() then
		arg_90_0:hideQuadMark(ChapterConst.MarkBomb)
	end
end

function var_0_0.UpdateQuadStateNormal(arg_92_0)
	local var_92_0 = arg_92_0.contextData.chapterVO
	local var_92_1 = var_92_0.fleet
	local var_92_2

	if var_92_0:existMoveLimit() and not var_92_0:checkAnyInteractive() then
		var_92_2 = var_92_0:calcWalkableCells(ChapterConst.SubjectPlayer, var_92_1.line.row, var_92_1.line.column, var_92_1:getSpeed())
	end

	if not var_92_2 or #var_92_2 == 0 then
		return
	end

	local var_92_3 = _.min(var_92_2, function(arg_93_0)
		return ManhattonDist(arg_93_0, var_92_1.line)
	end)
	local var_92_4 = ManhattonDist(var_92_3, var_92_1.line)

	_.each(var_92_2, function(arg_94_0)
		local var_94_0 = ChapterCell.Line2QuadName(arg_94_0.row, arg_94_0.column)
		local var_94_1 = arg_92_0.quadRoot:Find(var_94_0)

		arg_92_0:cancelQuadTween(var_94_0, var_94_1)
		setImageSprite(var_94_1, LoadSprite("chapter/pic/cellgrid", "cell_normal"))

		local var_94_2 = var_94_1:Find("grid"):GetComponent(typeof(Image))

		var_94_2.sprite = LoadSprite("chapter/pic/cellgrid", "cell_grid")
		var_94_2.material = nil

		local var_94_3 = var_92_0:getRound() == ChapterConst.RoundPlayer

		setImageAlpha(var_94_1, var_94_3 and 1 or ChapterConst.CellEaseOutAlpha)

		var_94_1.localScale = Vector3.zero

		local var_94_4 = LeanTween.scale(var_94_1, Vector3.one, 0.2):setFrom(Vector3.zero):setEase(LeanTweenType.easeInOutSine):setDelay((ManhattonDist(arg_94_0, var_92_1.line) - var_92_4) * 0.1)

		arg_92_0.presentTws[var_94_0] = {
			uniqueId = var_94_4.uniqueId
		}
	end)
end

function var_0_0.UpdateQuadStateBarrierSetting(arg_95_0)
	local var_95_0 = 1
	local var_95_1 = arg_95_0.contextData.chapterVO
	local var_95_2 = var_95_1.fleet
	local var_95_3 = var_95_2.line
	local var_95_4 = var_95_1:calcSquareBarrierCells(var_95_3.row, var_95_3.column, var_95_0)

	if not var_95_4 or #var_95_4 == 0 then
		return
	end

	local var_95_5 = _.min(var_95_4, function(arg_96_0)
		return ManhattonDist(arg_96_0, var_95_2.line)
	end)
	local var_95_6 = ManhattonDist(var_95_5, var_95_2.line)

	_.each(var_95_4, function(arg_97_0)
		local var_97_0 = ChapterCell.Line2QuadName(arg_97_0.row, arg_97_0.column)
		local var_97_1 = arg_95_0.quadRoot:Find(var_97_0)

		arg_95_0:cancelQuadTween(var_97_0, var_97_1)
		setImageSprite(var_97_1, LoadSprite("chapter/pic/cellgrid", "cell_barrier_select"))

		local var_97_2 = var_97_1:Find("grid"):GetComponent(typeof(Image))

		var_97_2.sprite = LoadSprite("chapter/pic/cellgrid", "cell_grid")
		var_97_2.material = nil

		setImageAlpha(var_97_1, 1)

		var_97_1.localScale = Vector3.zero

		local var_97_3 = LeanTween.scale(var_97_1, Vector3.one, 0.2):setFrom(Vector3.zero):setEase(LeanTweenType.easeInOutSine):setDelay((ManhattonDist(arg_97_0, var_95_2.line) - var_95_6) * 0.1)

		arg_95_0.presentTws[var_97_0] = {
			uniqueId = var_97_3.uniqueId
		}
	end)
end

function var_0_0.UpdateQuadStateTeleportSub(arg_98_0)
	local var_98_0 = arg_98_0.contextData.chapterVO
	local var_98_1 = _.detect(var_98_0.fleets, function(arg_99_0)
		return arg_99_0:getFleetType() == FleetType.Submarine
	end)

	if not var_98_1 then
		return
	end

	local var_98_2 = var_98_0:calcWalkableCells(nil, var_98_1.line.row, var_98_1.line.column, ChapterConst.MaxStep)
	local var_98_3 = _.filter(var_98_2, function(arg_100_0)
		return not var_98_0:getQuadCellPic(var_98_0:getChapterCell(arg_100_0.row, arg_100_0.column))
	end)

	arg_98_0:PlayQuadsParallelAnim(var_98_3)
end

function var_0_0.UpdateQuadStateMissileStrike(arg_101_0)
	local var_101_0 = arg_101_0.contextData.chapterVO
	local var_101_1 = _.filter(_.values(var_101_0.cells), function(arg_102_0)
		return arg_102_0:IsWalkable() and not var_101_0:getQuadCellPic(arg_102_0)
	end)

	arg_101_0:PlayQuadsParallelAnim(var_101_1)
end

function var_0_0.UpdateQuadStateAirExpel(arg_103_0)
	local var_103_0 = arg_103_0.contextData.chapterVO
	local var_103_1 = arg_103_0.airSupportTarget

	if not var_103_1 or not var_103_1.source then
		local var_103_2 = _.filter(_.values(var_103_0.cells), function(arg_104_0)
			return arg_104_0:IsWalkable() and not var_103_0:getQuadCellPic(arg_104_0)
		end)

		arg_103_0:PlayQuadsParallelAnim(var_103_2)

		return
	end

	local var_103_3 = var_103_1.source
	local var_103_4 = var_103_0:calcWalkableCells(ChapterConst.SubjectChampion, var_103_3.row, var_103_3.column, 1)

	arg_103_0:PlayQuadsParallelAnim(var_103_4)
end

function var_0_0.ClickGridCell(arg_105_0, arg_105_1)
	if arg_105_0.quadState == ChapterConst.QuadStateBarrierSetting then
		arg_105_0:OnBarrierSetting(arg_105_1)
	elseif arg_105_0.quadState == ChapterConst.QuadStateTeleportSub then
		arg_105_0:OnTeleportConfirm(arg_105_1)
	elseif arg_105_0.quadState == ChapterConst.QuadStateMissileStrike then
		arg_105_0:OnMissileAiming(arg_105_1)
	elseif arg_105_0.quadState == ChapterConst.QuadStateAirSuport then
		arg_105_0:OnAirSupportAiming(arg_105_1)
	elseif arg_105_0.quadState == ChapterConst.QuadStateExpel then
		arg_105_0:OnAirExpelSelect(arg_105_1)
	else
		arg_105_0:emit(LevelUIConst.ON_CLICK_GRID_QUAD, arg_105_1)
	end
end

function var_0_0.OnBarrierSetting(arg_106_0, arg_106_1)
	local var_106_0 = 1
	local var_106_1 = arg_106_0.contextData.chapterVO
	local var_106_2 = var_106_1.fleet.line
	local var_106_3 = var_106_1:calcSquareBarrierCells(var_106_2.row, var_106_2.column, var_106_0)

	if not _.any(var_106_3, function(arg_107_0)
		return arg_107_0.row == arg_106_1.row and arg_107_0.column == arg_106_1.column
	end) then
		return
	end

	;(function(arg_108_0, arg_108_1)
		newChapterVO = arg_106_0.contextData.chapterVO

		if not newChapterVO:existBarrier(arg_108_0, arg_108_1) and newChapterVO.modelCount <= 0 then
			return
		end

		arg_106_0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpBarrier,
			id = newChapterVO.fleet.id,
			arg1 = arg_108_0,
			arg2 = arg_108_1
		})
	end)(arg_106_1.row, arg_106_1.column)
end

function var_0_0.PrepareSubTeleport(arg_109_0)
	local var_109_0 = arg_109_0.contextData.chapterVO
	local var_109_1 = var_109_0:GetSubmarineFleet()
	local var_109_2 = arg_109_0.cellFleets[var_109_1.id]
	local var_109_3 = var_109_1.startPos

	for iter_109_0, iter_109_1 in pairs(var_109_0.fleets) do
		if iter_109_1:getFleetType() == FleetType.Normal then
			arg_109_0:updateFleet(iter_109_1.id)
		end
	end

	local var_109_4 = var_109_0:existEnemy(ChapterConst.SubjectPlayer, var_109_3.row, var_109_3.column) or var_109_0:existFleet(FleetType.Normal, var_109_3.row, var_109_3.column)

	setActive(var_109_2.tfAmmo, not var_109_4)
	var_109_2:SetActiveModel(true)

	if not (var_109_0.subAutoAttack == 1) then
		arg_109_0:PlaySubAnimation(var_109_2, false, function()
			var_109_2:SetActiveModel(not var_109_4)
		end)
	else
		var_109_2:SetActiveModel(not var_109_4)
	end

	var_109_2.tf.localPosition = var_109_0.theme:GetLinePosition(var_109_3.row, var_109_3.column)

	var_109_2:ResetCanvasOrder()
end

function var_0_0.TurnOffSubTeleport(arg_111_0)
	arg_111_0.subTeleportTargetLine = nil

	local var_111_0 = arg_111_0.contextData.chapterVO

	arg_111_0:hideQuadMark(ChapterConst.MarkMovePathArrow)
	arg_111_0:hideQuadMark(ChapterConst.MarkHuntingRange)
	arg_111_0:ClearEdges("SubmarineHunting")
	arg_111_0:UpdateDestinationMark()

	local var_111_1 = var_111_0:GetSubmarineFleet()
	local var_111_2 = arg_111_0.cellFleets[var_111_1.id]
	local var_111_3 = var_111_0.subAutoAttack == 1

	var_111_2:SetActiveModel(var_111_3)

	if not var_111_3 then
		arg_111_0:PlaySubAnimation(var_111_2, true, function()
			arg_111_0:updateFleet(var_111_1.id)
		end)
	else
		arg_111_0:updateFleet(var_111_1.id)
	end

	arg_111_0:ShowHuntingRange()
end

function var_0_0.OnTeleportConfirm(arg_113_0, arg_113_1)
	local var_113_0 = arg_113_0.contextData.chapterVO
	local var_113_1 = var_113_0:getChapterCell(arg_113_1.row, arg_113_1.column)

	if var_113_1 and var_113_1:IsWalkable() and not var_113_0:existBarrier(arg_113_1.row, arg_113_1.column) then
		local var_113_2 = var_113_0:GetSubmarineFleet()

		if var_113_2.startPos.row == arg_113_1.row and var_113_2.startPos.column == arg_113_1.column then
			return
		end

		local var_113_3, var_113_4 = var_113_0:findPath(nil, var_113_2.startPos, arg_113_1)

		if var_113_3 >= PathFinding.PrioObstacle or arg_113_1.row ~= var_113_4[#var_113_4].row or arg_113_1.column ~= var_113_4[#var_113_4].column then
			return
		end

		arg_113_0:ShowTargetHuntingRange(arg_113_1)
		arg_113_0:UpdateDestinationMark(arg_113_1)

		if var_113_3 > 0 then
			arg_113_0:ShowPathInArrows(var_113_4)

			arg_113_0.subTeleportTargetLine = arg_113_1
		end
	end
end

function var_0_0.ShowPathInArrows(arg_114_0, arg_114_1)
	local var_114_0 = arg_114_0.contextData.chapterVO
	local var_114_1 = Clone(arg_114_1)

	table.remove(var_114_1, #var_114_1)

	for iter_114_0 = #var_114_1, 1, -1 do
		local var_114_2 = var_114_1[iter_114_0]

		if var_114_0:existEnemy(ChapterConst.SubjectPlayer, var_114_2.row, var_114_2.column) or var_114_0:getFleet(FleetType.Normal, var_114_2.row, var_114_2.column) then
			table.remove(var_114_1, iter_114_0)
		end
	end

	arg_114_0:hideQuadMark(ChapterConst.MarkMovePathArrow)
	arg_114_0:showQuadMark(var_114_1, ChapterConst.MarkMovePathArrow, "cell_path_arrow", Vector2(100, 100), nil, true)

	local var_114_3 = arg_114_0.markQuads[ChapterConst.MarkMovePathArrow]

	for iter_114_1 = #arg_114_1, 1, -1 do
		local var_114_4 = arg_114_1[iter_114_1]
		local var_114_5 = ChapterCell.Line2MarkName(var_114_4.row, var_114_4.column, ChapterConst.MarkMovePathArrow)
		local var_114_6 = var_114_3 and var_114_3[var_114_5]

		if var_114_6 then
			local var_114_7 = arg_114_1[iter_114_1 + 1]
			local var_114_8 = Vector3.Normalize(Vector3(var_114_7.column - var_114_4.column, var_114_4.row - var_114_7.row, 0))
			local var_114_9 = Vector3.Dot(var_114_8, Vector3.up)
			local var_114_10 = Mathf.Acos(var_114_9) * Mathf.Rad2Deg
			local var_114_11 = Vector3.Cross(Vector3.up, var_114_8).z > 0 and 1 or -1

			var_114_6.localEulerAngles = Vector3(0, 0, var_114_10 * var_114_11)
		end
	end
end

function var_0_0.ShowMissileAimingMarks(arg_115_0, arg_115_1)
	arg_115_0.groupRequest = arg_115_0.groupRequest or {}

	_.each(arg_115_1, function(arg_116_0)
		table.insert(arg_115_0.groupRequest, arg_115_0:GetLoader():GetPrefab("ui/miaozhun02", "miaozhun02", true, function(arg_117_0)
			setParent(arg_117_0, arg_115_0.restrictMap)

			local var_117_0 = arg_115_0.contextData.chapterVO.theme:GetLinePosition(arg_116_0.row, arg_116_0.column)
			local var_117_1 = arg_115_0.restrictMap.anchoredPosition

			tf(arg_117_0).anchoredPosition = Vector2(var_117_0.x - var_117_1.x, var_117_0.y - var_117_1.y)
		end))
	end)
end

function var_0_0.HideMissileAimingMarks(arg_118_0)
	for iter_118_0, iter_118_1 in ipairs(arg_118_0.groupRequest or {}) do
		arg_118_0:GetLoader():CancelRequest(iter_118_1)
	end

	arg_118_0.groupRequest = {}
end

function var_0_0.ShowMissileAimingMark(arg_119_0, arg_119_1)
	if arg_119_0.MissileAimingMark then
		arg_119_0:GetLoader():CancelRequest(arg_119_0.MissileAimingMark)

		arg_119_0.MissileAimingMark = nil
	end

	arg_119_0.MissileAimingMark = arg_119_0:GetLoader():GetPrefab("ui/miaozhun02", "miaozhun02", true, function(arg_120_0)
		setParent(arg_120_0, arg_119_0.restrictMap)

		local var_120_0 = arg_119_0.contextData.chapterVO.theme:GetLinePosition(arg_119_1.row, arg_119_1.column)
		local var_120_1 = arg_119_0.restrictMap.anchoredPosition

		tf(arg_120_0).anchoredPosition = Vector2(var_120_0.x - var_120_1.x, var_120_0.y - var_120_1.y)
	end)
end

function var_0_0.HideMissileAimingMark(arg_121_0)
	if arg_121_0.MissileAimingMark then
		arg_121_0:GetLoader():CancelRequest(arg_121_0.MissileAimingMark)

		arg_121_0.MissileAimingMark = nil
	end
end

function var_0_0.OnMissileAiming(arg_122_0, arg_122_1)
	arg_122_0:HideMissileAimingMark()
	arg_122_0:ShowMissileAimingMark(arg_122_1)

	arg_122_0.missileStrikeTargetLine = arg_122_1
end

function var_0_0.ShowAirSupportAimingMark(arg_123_0, arg_123_1)
	if arg_123_0.AirSupportAimingMark then
		arg_123_0:GetLoader():CancelRequest(arg_123_0.AirSupportAimingMark)

		arg_123_0.AirSupportAimingMark = nil
	end

	arg_123_0.AirSupportAimingMark = arg_123_0:GetLoader():GetPrefab("ui/miaozhun03", "miaozhun03", true, function(arg_124_0)
		setParent(arg_124_0, arg_123_0.restrictMap)

		local var_124_0 = arg_123_0.contextData.chapterVO.theme:GetLinePosition(arg_123_1.row - 0.5, arg_123_1.column)
		local var_124_1 = arg_123_0.restrictMap.anchoredPosition

		tf(arg_124_0).anchoredPosition = Vector2(var_124_0.x - var_124_1.x, var_124_0.y - var_124_1.y)
	end)
end

function var_0_0.HideAirSupportAimingMark(arg_125_0)
	if arg_125_0.AirSupportAimingMark then
		arg_125_0:GetLoader():CancelRequest(arg_125_0.AirSupportAimingMark)

		arg_125_0.AirSupportAimingMark = nil
	end
end

function var_0_0.OnAirSupportAiming(arg_126_0, arg_126_1)
	arg_126_0:HideAirSupportAimingMark()
	arg_126_0:ShowAirSupportAimingMark(arg_126_1)

	arg_126_0.missileStrikeTargetLine = arg_126_1
end

function var_0_0.ShowAirExpelAimingMark(arg_127_0)
	local var_127_0 = arg_127_0.airSupportTarget

	if not var_127_0 or not var_127_0.source then
		return
	end

	local var_127_1 = var_127_0.source
	local var_127_2 = ChapterCell.Line2Name(var_127_1.row, var_127_1.column)
	local var_127_3 = arg_127_0.cellRoot:Find(var_127_2)

	local function var_127_4(arg_128_0, arg_128_1)
		setParent(arg_128_0, var_127_3)

		GetOrAddComponent(arg_128_0, typeof(Canvas)).overrideSorting = true

		if not arg_128_1 then
			return
		end

		local var_128_0 = arg_127_0.contextData.chapterVO

		tf(arg_128_0).localEulerAngles = Vector3(-var_128_0.theme.angle, 0, 0)
	end

	arg_127_0.AirExpelAimingMark = arg_127_0.AirExpelAimingMark or {}

	table.insert(arg_127_0.AirExpelAimingMark, arg_127_0:GetLoader():GetPrefab("leveluiview/tpl_airsupportmark", "tpl_airsupportmark", true, function(arg_129_0)
		var_127_4(arg_129_0, true)
	end))
	table.insert(arg_127_0.AirExpelAimingMark, arg_127_0:GetLoader():GetPrefab("leveluiview/tpl_airsupportdirection", "tpl_airsupportdirection", true, function(arg_130_0)
		var_127_4(arg_130_0)

		local var_130_0 = arg_127_0.contextData.chapterVO
		local var_130_1 = {
			{
				-1,
				0
			},
			{
				0,
				1
			},
			{
				1,
				0
			},
			{
				0,
				-1
			}
		}

		for iter_130_0 = 1, 4 do
			local var_130_2 = tf(arg_130_0):Find(iter_130_0)
			local var_130_3 = var_127_0 and var_130_0:considerAsStayPoint(ChapterConst.SubjectChampion, var_127_1.row + var_130_1[iter_130_0][1], var_127_1.column + var_130_1[iter_130_0][2])

			setActive(var_130_2, var_130_3)
		end
	end))
end

function var_0_0.HideAirExpelAimingMark(arg_131_0)
	for iter_131_0, iter_131_1 in ipairs(arg_131_0.AirExpelAimingMark or {}) do
		arg_131_0:GetLoader():CancelRequest(iter_131_1)
	end

	arg_131_0.AirExpelAimingMark = {}
end

function var_0_0.OnAirExpelSelect(arg_132_0, arg_132_1)
	local var_132_0 = arg_132_0.contextData.chapterVO

	local function var_132_1()
		arg_132_0:HideAirExpelAimingMark()
		arg_132_0:ShowAirExpelAimingMark()
		arg_132_0:updateQuadBase()
		arg_132_0:UpdateQuadStateAirExpel()
	end

	arg_132_0.airSupportTarget = arg_132_0.airSupportTarget or {}

	local var_132_2 = arg_132_0.airSupportTarget
	local var_132_3 = var_132_0:GetEnemy(arg_132_1.row, arg_132_1.column)

	if var_132_3 then
		if ChapterConst.IsBossCell(var_132_3) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelscene_airexpel_select_boss"))

			return
		end

		if var_132_0:existFleet(FleetType.Normal, arg_132_1.row, arg_132_1.column) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelscene_airexpel_select_battle"))

			return
		end

		if var_132_2.source and table.equal(var_132_2.source:GetLine(), var_132_3:GetLine()) then
			var_132_3 = nil
		end

		var_132_2.source = var_132_3

		var_132_1()
	elseif not var_132_2.source then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelscene_airexpel_select_enemy"))
	elseif ManhattonDist(var_132_2.source, arg_132_1) > 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelscene_airexpel_outrange"))
	elseif not var_132_0:considerAsStayPoint(ChapterConst.SubjectChampion, arg_132_1.row, arg_132_1.column) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelscene_airexpel_outrange"))
	else
		local var_132_4 = arg_132_0.airSupportTarget.source
		local var_132_5 = arg_132_1

		if not var_132_4 or not var_132_5 then
			return
		end

		local var_132_6 = {
			arg_132_1.row - var_132_4.row,
			arg_132_1.column - var_132_4.column
		}
		local var_132_7 = {
			"up",
			"right",
			"down",
			"left"
		}
		local var_132_8

		if var_132_6[1] ~= 0 then
			var_132_8 = var_132_6[1] + 2
		else
			var_132_8 = 3 - var_132_6[2]
		end

		local var_132_9 = var_132_7[var_132_8]
		local var_132_10 = var_132_0:getChapterSupportFleet()

		local function var_132_11()
			arg_132_0:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = var_132_10.id,
				arg1 = ChapterConst.StrategyExpel,
				arg2 = var_132_4.row,
				arg3 = var_132_4.column,
				arg4 = var_132_5.row,
				arg5 = var_132_5.column
			})
		end

		local var_132_12 = var_132_4.attachmentId
		local var_132_13 = pg.expedition_data_template[var_132_12].name

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			content = i18n("levelscene_airexpel_select_confirm_" .. var_132_9, var_132_13),
			onYes = var_132_11
		})
	end
end

function var_0_0.CleanAirSupport(arg_135_0)
	arg_135_0.airSupportTarget = nil
end

function var_0_0.startQuadTween(arg_136_0, arg_136_1, arg_136_2, arg_136_3, arg_136_4)
	if arg_136_0.presentTws[arg_136_1] then
		LeanTween.cancel(arg_136_0.presentTws[arg_136_1].uniqueId)

		arg_136_0.presentTws[arg_136_1] = nil
	end

	if not arg_136_0.quadTws[arg_136_1] then
		arg_136_3 = arg_136_3 or 1
		arg_136_4 = arg_136_4 or ChapterConst.CellEaseOutAlpha

		setImageAlpha(arg_136_2, arg_136_3)

		local var_136_0 = LeanTween.alpha(arg_136_2, arg_136_4, 1):setLoopPingPong()

		arg_136_0.quadTws[arg_136_1] = {
			tw = var_136_0,
			uniqueId = var_136_0.uniqueId
		}
	end
end

function var_0_0.cancelQuadTween(arg_137_0, arg_137_1, arg_137_2)
	if arg_137_0.quadTws[arg_137_1] then
		LeanTween.cancel(arg_137_0.quadTws[arg_137_1].uniqueId)

		arg_137_0.quadTws[arg_137_1] = nil
	end

	setImageAlpha(arg_137_2, ChapterConst.CellEaseOutAlpha)
end

function var_0_0.killQuadTws(arg_138_0)
	for iter_138_0, iter_138_1 in pairs(arg_138_0.quadTws) do
		LeanTween.cancel(iter_138_1.uniqueId)
	end

	arg_138_0.quadTws = {}
end

function var_0_0.killPresentTws(arg_139_0)
	for iter_139_0, iter_139_1 in pairs(arg_139_0.presentTws) do
		LeanTween.cancel(iter_139_1.uniqueId)
	end

	arg_139_0.presentTws = {}
end

function var_0_0.startMarkTween(arg_140_0, arg_140_1, arg_140_2, arg_140_3, arg_140_4)
	if not arg_140_0.markTws[arg_140_1] then
		arg_140_3 = arg_140_3 or 1
		arg_140_4 = arg_140_4 or 0.2

		setImageAlpha(arg_140_2, arg_140_3)

		local var_140_0 = LeanTween.alpha(arg_140_2, arg_140_4, 0.7):setLoopPingPong():setEase(LeanTweenType.easeInOutSine):setDelay(1)

		arg_140_0.markTws[arg_140_1] = {
			tw = var_140_0,
			uniqueId = var_140_0.uniqueId
		}
	end
end

function var_0_0.cancelMarkTween(arg_141_0, arg_141_1, arg_141_2, arg_141_3)
	if arg_141_0.markTws[arg_141_1] then
		LeanTween.cancel(arg_141_0.markTws[arg_141_1].uniqueId)

		arg_141_0.markTws[arg_141_1] = nil
	end

	setImageAlpha(arg_141_2, arg_141_3 or ChapterConst.CellEaseOutAlpha)
end

function var_0_0.moveFleet(arg_142_0, arg_142_1, arg_142_2, arg_142_3, arg_142_4)
	local var_142_0 = arg_142_0.contextData.chapterVO
	local var_142_1 = var_142_0:IsFogStage()
	local var_142_2 = var_142_0.fleet
	local var_142_3 = var_142_2.id
	local var_142_4 = arg_142_0.cellFleets[var_142_3]

	var_142_4:SetSpineVisible(true)
	setActive(var_142_4.tfShadow, true)
	setActive(arg_142_0.arrowTarget, true)
	arg_142_0:updateTargetArrow(arg_142_2[#arg_142_2])

	if arg_142_3 then
		arg_142_0:updateAttachment(arg_142_3.row, arg_142_3.column)
	end

	local function var_142_5(arg_143_0)
		if var_142_1 then
			local var_143_0 = var_142_0:UpdateCellsVisible(var_142_2, arg_143_0)

			arg_142_0:UpdateWeatherCells(var_143_0)
		end
	end

	local function var_142_6(arg_144_0)
		var_142_2.step = var_142_2.step + 1

		var_142_5(arg_144_0)
		existCall(arg_142_0.onShipStepChange, arg_144_0)
	end

	local function var_142_7(arg_145_0)
		return
	end

	local function var_142_8()
		setActive(arg_142_0.arrowTarget, false)

		local var_146_0 = var_142_0.fleet.line
		local var_146_1 = var_142_0:getChapterCell(var_146_0.row, var_146_0.column)

		if ChapterConst.NeedClearStep(var_146_1) then
			var_142_2.step = 0
		end

		var_142_2.rotation = var_142_4:GetRotatePivot().transform.localRotation

		arg_142_0:updateAttachment(var_146_0.row, var_146_0.column)
		arg_142_0:updateFleet(var_142_3)
		arg_142_0:updateOni()

		local var_146_2 = var_142_0:getChampionIndex(var_146_0.row, var_146_0.column)

		if var_146_2 then
			arg_142_0:updateChampion(var_146_2)
		end

		if arg_142_0.onShipArrived then
			arg_142_0.onShipArrived()
		end

		if arg_142_4 then
			arg_142_4()
		end
	end

	arg_142_0:updateQuadCells(ChapterConst.QuadStateFrozen)
	var_142_5(var_142_4:GetLine())
	arg_142_0:moveCellView(var_142_4, arg_142_1, arg_142_2, var_142_6, var_142_7, var_142_8)
end

function var_0_0.moveSub(arg_147_0, arg_147_1, arg_147_2, arg_147_3, arg_147_4)
	local var_147_0 = arg_147_0.contextData.chapterVO
	local var_147_1 = var_147_0.fleets[arg_147_1]
	local var_147_2 = arg_147_0.cellFleets[var_147_1.id]
	local var_147_3 = arg_147_2[#arg_147_2]

	local function var_147_4(arg_148_0)
		return
	end

	local function var_147_5(arg_149_0)
		return
	end

	local function var_147_6()
		local var_150_0 = var_147_0:existEnemy(ChapterConst.SubjectPlayer, var_147_3.row, var_147_3.column) or var_147_0:existAlly(var_147_1)
		local var_150_1 = var_147_0.subAutoAttack == 1

		var_147_2:SetActiveModel(not var_150_0 and var_150_1)

		var_147_1.rotation = var_147_2:GetRotatePivot().transform.localRotation

		if arg_147_4 then
			arg_147_4()
		end
	end

	arg_147_0:updateQuadCells(ChapterConst.QuadStateFrozen)
	arg_147_0:teleportSubView(var_147_2, var_147_2:GetLine(), var_147_3, var_147_4, var_147_5, var_147_6)
end

function var_0_0.moveChampion(arg_151_0, arg_151_1, arg_151_2, arg_151_3, arg_151_4)
	local var_151_0 = arg_151_0.contextData.chapterVO
	local var_151_1 = var_151_0.champions[arg_151_1]
	local var_151_2 = arg_151_0.cellChampions[arg_151_1]

	local function var_151_3(arg_152_0)
		return
	end

	local function var_151_4(arg_153_0)
		return
	end

	local function var_151_5()
		if var_151_2.GetRotatePivot then
			var_151_1.rotation = var_151_2:GetRotatePivot().transform.localRotation
		end

		if arg_151_4 then
			arg_151_4()
		end
	end

	if var_151_0:getChampionVisibility(var_151_1) then
		arg_151_0:moveCellView(var_151_2, arg_151_2, arg_151_3, var_151_3, var_151_4, var_151_5)
	else
		local var_151_6 = arg_151_2[#arg_151_2]

		var_151_2:RefreshLinePosition(var_151_0, var_151_6)
		var_151_5()
	end
end

function var_0_0.moveTransport(arg_155_0, arg_155_1, arg_155_2, arg_155_3, arg_155_4)
	local var_155_0 = arg_155_0.contextData.chapterVO.fleets[arg_155_1]
	local var_155_1 = arg_155_0.cellFleets[var_155_0.id]

	local function var_155_2(arg_156_0)
		return
	end

	local function var_155_3(arg_157_0)
		return
	end

	local function var_155_4()
		var_155_0.rotation = var_155_1:GetRotatePivot().transform.localRotation

		arg_155_0:updateFleet(var_155_0.id)
		existCall(arg_155_4)
	end

	arg_155_0:updateQuadCells(ChapterConst.QuadStateFrozen)
	arg_155_0:moveCellView(var_155_1, arg_155_2, arg_155_3, var_155_2, var_155_3, var_155_4)
end

function var_0_0.moveCellView(arg_159_0, arg_159_1, arg_159_2, arg_159_3, arg_159_4, arg_159_5, arg_159_6)
	local var_159_0 = arg_159_0.contextData.chapterVO
	local var_159_1

	local function var_159_2()
		if var_159_1 and coroutine.status(var_159_1) == "suspended" then
			local var_160_0, var_160_1 = coroutine.resume(var_159_1)

			assert(var_160_0, debug.traceback(var_159_1, var_160_1))
		end
	end

	var_159_1 = coroutine.create(function()
		arg_159_0:frozen()

		local var_161_0 = var_159_0:GetQuickPlayFlag() and ChapterConst.ShipStepQuickPlayScale or 1
		local var_161_1 = 0.3 * var_161_0
		local var_161_2 = ChapterConst.ShipStepDuration * ChapterConst.ShipMoveTailLength * var_161_0
		local var_161_3 = 0.1 * var_161_0
		local var_161_4 = 0

		table.insert(arg_159_3, 1, arg_159_1:GetLine())
		_.each(arg_159_3, function(arg_162_0)
			local var_162_0 = var_159_0:getChapterCell(arg_162_0.row, arg_162_0.column)

			if ChapterConst.NeedEasePathCell(var_162_0) then
				local var_162_1 = ChapterCell.Line2QuadName(var_162_0.row, var_162_0.column)
				local var_162_2 = arg_159_0.quadRoot:Find(var_162_1)

				arg_159_0:cancelQuadTween(var_162_1, var_162_2)
				LeanTween.alpha(var_162_2, 1, var_161_1):setDelay(var_161_4)

				var_161_4 = var_161_4 + var_161_3
			end
		end)
		_.each(arg_159_2, function(arg_163_0)
			arg_159_0:moveStep(arg_159_1, arg_163_0, arg_159_3[#arg_159_3], function()
				local var_164_0 = arg_159_1:GetLine()
				local var_164_1 = var_159_0:getChapterCell(var_164_0.row, var_164_0.column)

				if ChapterConst.NeedEasePathCell(var_164_1) then
					local var_164_2 = ChapterCell.Line2QuadName(var_164_1.row, var_164_1.column)
					local var_164_3 = arg_159_0.quadRoot:Find(var_164_2)

					LeanTween.scale(var_164_3, Vector3.zero, var_161_2)
				end

				arg_159_4(arg_163_0)
				arg_159_1:SetLine(arg_163_0)
				arg_159_1:ResetCanvasOrder()
			end, function()
				arg_159_5(arg_163_0)
				var_159_2()
			end)
			coroutine.yield()
		end)
		_.each(arg_159_3, function(arg_166_0)
			local var_166_0 = var_159_0:getChapterCell(arg_166_0.row, arg_166_0.column)

			if ChapterConst.NeedEasePathCell(var_166_0) then
				local var_166_1 = ChapterCell.Line2QuadName(var_166_0.row, var_166_0.column)
				local var_166_2 = arg_159_0.quadRoot:Find(var_166_1)

				LeanTween.cancel(var_166_2.gameObject)
				setImageAlpha(var_166_2, ChapterConst.CellEaseOutAlpha)

				var_166_2.localScale = Vector3.one
			end
		end)

		if arg_159_0.exited then
			return
		end

		if arg_159_1.GetAction then
			arg_159_1:SetAction(ChapterConst.ShipIdleAction)
		end

		arg_159_6()
		arg_159_0:unfrozen()
	end)

	var_159_2()
end

function var_0_0.moveStep(arg_167_0, arg_167_1, arg_167_2, arg_167_3, arg_167_4, arg_167_5)
	local var_167_0 = arg_167_0.contextData.chapterVO
	local var_167_1 = var_167_0:GetQuickPlayFlag() and ChapterConst.ShipStepQuickPlayScale or 1
	local var_167_2

	if arg_167_1.GetRotatePivot then
		var_167_2 = arg_167_1:GetRotatePivot()
	end

	local var_167_3 = arg_167_1:GetLine()

	if arg_167_1.GetAction then
		arg_167_1:SetAction(ChapterConst.ShipMoveAction)
	end

	if not IsNil(var_167_2) and (arg_167_2.column ~= var_167_3.column or arg_167_3.column ~= var_167_3.column) then
		tf(var_167_2).localRotation = Quaternion.identity

		if arg_167_2.column < var_167_3.column or arg_167_2.column == var_167_3.column and arg_167_3.column < var_167_3.column then
			tf(var_167_2).localRotation = Quaternion.Euler(0, 180, 0)
		end
	end

	local var_167_4 = arg_167_1.tf.localPosition
	local var_167_5 = var_167_0.theme:GetLinePosition(arg_167_2.row, arg_167_2.column)
	local var_167_6 = 0

	LeanTween.value(arg_167_1.go, 0, 1, ChapterConst.ShipStepDuration * var_167_1):setOnComplete(System.Action(arg_167_5)):setOnUpdate(System.Action_float(function(arg_168_0)
		arg_167_1.tf.localPosition = Vector3.Lerp(var_167_4, var_167_5, arg_168_0)

		if var_167_6 <= 0.5 and arg_168_0 > 0.5 then
			arg_167_4()
		end

		var_167_6 = arg_168_0
	end))
end

function var_0_0.teleportSubView(arg_169_0, arg_169_1, arg_169_2, arg_169_3, arg_169_4, arg_169_5, arg_169_6)
	local var_169_0 = arg_169_0.contextData.chapterVO

	local function var_169_1()
		arg_169_4(arg_169_3)
		arg_169_1:RefreshLinePosition(var_169_0, arg_169_3)
		arg_169_5(arg_169_3)
		arg_169_0:PlaySubAnimation(arg_169_1, false, arg_169_6)
	end

	arg_169_0:PlaySubAnimation(arg_169_1, true, var_169_1)
end

function var_0_0.CellToScreen(arg_171_0, arg_171_1, arg_171_2)
	local var_171_0 = arg_171_0._tf:Find(ChapterConst.PlaneName .. "/cells")

	assert(var_171_0, "plane not exist.")

	local var_171_1 = arg_171_0.contextData.chapterVO.theme
	local var_171_2 = var_171_1:GetLinePosition(arg_171_1, arg_171_2)
	local var_171_3 = var_171_2.y

	var_171_2.y = var_171_3 * math.cos(math.pi / 180 * var_171_1.angle)
	var_171_2.z = var_171_3 * math.sin(math.pi / 180 * var_171_1.angle)

	local var_171_4 = arg_171_0.levelCam.transform:GetChild(0)
	local var_171_5 = var_171_0.transform.lossyScale.x
	local var_171_6 = var_171_0.position + var_171_2 * var_171_5
	local var_171_7 = arg_171_0.levelCam:WorldToViewportPoint(var_171_6)

	return Vector3(var_171_4.rect.width * (var_171_7.x - 0.5), var_171_4.rect.height * (var_171_7.y - 0.5))
end

local var_0_3 = {
	{
		1,
		0
	},
	{
		0,
		-1
	},
	{
		-1,
		0
	},
	{
		0,
		1
	}
}
local var_0_4 = {
	{
		1,
		1
	},
	{
		1,
		-1
	},
	{
		-1,
		-1
	},
	{
		-1,
		1
	}
}

function var_0_0.AddCellEdge(arg_172_0, arg_172_1, arg_172_2, ...)
	local var_172_0 = 0
	local var_172_1 = 1

	for iter_172_0 = 1, 4 do
		if not _.any(arg_172_1, function(arg_173_0)
			return arg_173_0.row == arg_172_2.row + var_0_3[iter_172_0][1] and arg_173_0.column == arg_172_2.column + var_0_3[iter_172_0][2]
		end) then
			var_172_0 = bit.bor(var_172_0, var_172_1)
		end

		var_172_1 = var_172_1 * 2
	end

	if var_172_0 == 0 then
		return
	end

	arg_172_0:CreateEdge(var_172_0, arg_172_2, ...)
end

function var_0_0.AddOutlines(arg_174_0, arg_174_1, arg_174_2, arg_174_3, arg_174_4, arg_174_5)
	local var_174_0 = {}
	local var_174_1 = {}

	for iter_174_0, iter_174_1 in ipairs(arg_174_1) do
		for iter_174_2 = 1, 4 do
			if not underscore.any(arg_174_1, function(arg_175_0)
				return arg_175_0.row == iter_174_1.row + var_0_3[iter_174_2][1] and arg_175_0.column == iter_174_1.column + var_0_3[iter_174_2][2]
			end) then
				local var_174_2 = 2 * iter_174_1.row + var_0_3[iter_174_2][1]
				local var_174_3 = 2 * iter_174_1.column + var_0_3[iter_174_2][2]

				assert(not var_174_0[var_174_2 .. "_" .. var_174_3], "Multiple outline")

				var_174_0[var_174_2 .. "_" .. var_174_3] = {
					row = var_174_2,
					column = var_174_3,
					normal = iter_174_2
				}
			end

			if not underscore.any(arg_174_1, function(arg_176_0)
				return arg_176_0.row == iter_174_1.row + var_0_4[iter_174_2][1] and arg_176_0.column == iter_174_1.column + var_0_4[iter_174_2][2]
			end) and underscore.any(arg_174_1, function(arg_177_0)
				return arg_177_0.row == iter_174_1.row and arg_177_0.column == iter_174_1.column + var_0_4[iter_174_2][2]
			end) and underscore.any(arg_174_1, function(arg_178_0)
				return arg_178_0.row == iter_174_1.row + var_0_4[iter_174_2][1] and arg_178_0.column == iter_174_1.column
			end) then
				var_174_1[iter_174_1.row .. "_" .. iter_174_1.column .. "_" .. iter_174_2] = {
					row = iter_174_1.row,
					column = iter_174_1.column,
					corner = iter_174_2
				}
			end
		end
	end

	arg_174_0:CreateOutlines(var_174_0, arg_174_2, arg_174_3, arg_174_4, arg_174_5)
	arg_174_0:CreateOutlineCorners(var_174_1, arg_174_2, arg_174_3, arg_174_4, arg_174_5 .. "_corner")
end

function var_0_0.isHuntingRangeVisible(arg_179_0)
	return arg_179_0.contextData.huntingRangeVisibility % 2 == 0
end

function var_0_0.toggleHuntingRange(arg_180_0)
	arg_180_0:hideQuadMark(ChapterConst.MarkHuntingRange)
	arg_180_0:ClearEdges("SubmarineHunting")

	if not arg_180_0:isHuntingRangeVisible() then
		arg_180_0:ShowHuntingRange()
	end

	arg_180_0.contextData.huntingRangeVisibility = 1 - arg_180_0.contextData.huntingRangeVisibility

	arg_180_0:updateAttachments()
	arg_180_0:updateChampions()
end

function var_0_0.ShowHuntingRange(arg_181_0)
	local var_181_0 = arg_181_0.contextData.chapterVO
	local var_181_1 = var_181_0:GetSubmarineFleet()

	if not var_181_1 then
		return
	end

	local var_181_2 = var_181_1:getHuntingRange()
	local var_181_3 = _.filter(var_181_2, function(arg_182_0)
		local var_182_0 = var_181_0:getChapterCell(arg_182_0.row, arg_182_0.column)

		return var_182_0 and var_182_0:IsWalkable()
	end)

	arg_181_0:RefreshHuntingRange(var_181_3, false)
end

function var_0_0.RefreshHuntingRange(arg_183_0, arg_183_1, arg_183_2)
	arg_183_0:showQuadMark(arg_183_1, ChapterConst.MarkHuntingRange, "cell_hunting_range", Vector2(100, 100), arg_183_0.material_Add, arg_183_2)
	_.each(arg_183_1, function(arg_184_0)
		arg_183_0:AddCellEdge(arg_183_1, arg_184_0, not arg_183_2, nil, nil, "SubmarineHunting")
	end)
end

function var_0_0.ShowStaticHuntingRange(arg_185_0)
	arg_185_0:hideQuadMark(ChapterConst.MarkHuntingRange)
	arg_185_0:ClearEdges("SubmarineHunting")

	local var_185_0 = arg_185_0.contextData.chapterVO
	local var_185_1 = var_185_0:GetSubmarineFleet()

	if not arg_185_0:isHuntingRangeVisible() then
		arg_185_0.contextData.huntingRangeVisibility = arg_185_0.contextData.huntingRangeVisibility + 1
	end

	local var_185_2 = var_185_1:getHuntingRange()
	local var_185_3 = _.filter(var_185_2, function(arg_186_0)
		local var_186_0 = var_185_0:getChapterCell(arg_186_0.row, arg_186_0.column)

		return var_186_0 and var_186_0:IsWalkable()
	end)

	arg_185_0:RefreshHuntingRange(var_185_3, true)
end

function var_0_0.ShowTargetHuntingRange(arg_187_0, arg_187_1)
	arg_187_0:hideQuadMark(ChapterConst.MarkHuntingRange)
	arg_187_0:ClearEdges("SubmarineHunting")

	local var_187_0 = arg_187_0.contextData.chapterVO
	local var_187_1 = var_187_0:GetSubmarineFleet()
	local var_187_2 = var_187_1:getHuntingRange(arg_187_1)
	local var_187_3 = _.filter(var_187_2, function(arg_188_0)
		local var_188_0 = var_187_0:getChapterCell(arg_188_0.row, arg_188_0.column)

		return var_188_0 and var_188_0:IsWalkable()
	end)
	local var_187_4 = var_187_1:getHuntingRange()
	local var_187_5 = _.filter(var_187_4, function(arg_189_0)
		local var_189_0 = var_187_0:getChapterCell(arg_189_0.row, arg_189_0.column)

		return var_189_0 and var_189_0:IsWalkable()
	end)
	local var_187_6 = {}

	for iter_187_0, iter_187_1 in pairs(var_187_5) do
		if not table.containsData(var_187_3, iter_187_1) then
			table.insert(var_187_6, iter_187_1)
		end
	end

	arg_187_0:RefreshHuntingRange(var_187_6, true)
	arg_187_0:RefreshHuntingRange(var_187_3, false)
	arg_187_0:updateAttachments()
	arg_187_0:updateChampions()
end

function var_0_0.OnChangeSubAutoAttack(arg_190_0)
	local var_190_0 = arg_190_0.contextData.chapterVO
	local var_190_1 = var_190_0:GetSubmarineFleet()

	if not var_190_1 then
		return
	end

	local var_190_2 = arg_190_0.cellFleets[var_190_1.id]

	if not var_190_2 then
		return
	end

	local var_190_3 = var_190_0.subAutoAttack == 1

	var_190_2:SetActiveModel(not var_190_3)
	arg_190_0:PlaySubAnimation(var_190_2, not var_190_3, function()
		arg_190_0:updateFleet(var_190_1.id)
	end)
end

function var_0_0.displayEscapeGrid(arg_192_0)
	local var_192_0 = arg_192_0.contextData.chapterVO

	if not var_192_0:existOni() then
		return
	end

	local var_192_1 = var_192_0:getOniChapterInfo()

	arg_192_0:hideQuadMark(ChapterConst.MarkEscapeGrid)
	arg_192_0:showQuadMark(_.map(var_192_1.escape_grids, function(arg_193_0)
		return {
			row = arg_193_0[1],
			column = arg_193_0[2]
		}
	end), ChapterConst.MarkEscapeGrid, "cell_escape_grid", Vector2(105, 105))
end

function var_0_0.showQuadMark(arg_194_0, arg_194_1, arg_194_2, arg_194_3, arg_194_4, arg_194_5, arg_194_6)
	arg_194_0:ShowAnyQuadMark(arg_194_1, arg_194_2, arg_194_3, arg_194_4, arg_194_5, false, arg_194_6)
end

function var_0_0.ShowTopQuadMark(arg_195_0, arg_195_1, arg_195_2, arg_195_3, arg_195_4, arg_195_5, arg_195_6)
	arg_195_0:ShowAnyQuadMark(arg_195_1, arg_195_2, arg_195_3, arg_195_4, arg_195_5, true, arg_195_6)
end

function var_0_0.ShowAnyQuadMark(arg_196_0, arg_196_1, arg_196_2, arg_196_3, arg_196_4, arg_196_5, arg_196_6, arg_196_7)
	local var_196_0 = arg_196_0.contextData.chapterVO

	for iter_196_0, iter_196_1 in pairs(arg_196_1) do
		local var_196_1 = var_196_0:getChapterCell(iter_196_1.row, iter_196_1.column)

		if var_196_1 and var_196_1:IsWalkable() then
			local var_196_2 = ChapterCell.Line2MarkName(iter_196_1.row, iter_196_1.column, arg_196_2)

			arg_196_0.markQuads[arg_196_2] = arg_196_0.markQuads[arg_196_2] or {}

			local var_196_3 = arg_196_0.markQuads[arg_196_2][var_196_2]

			if not var_196_3 then
				arg_196_0:GetLoader():RegisterInst(arg_196_0.markQuads[arg_196_2], arg_196_0:GetLoader():GetPrefab("chapter/cell_quad_mark", "", false, function(arg_197_0)
					var_196_3 = arg_197_0.transform
					arg_196_0.markQuads[arg_196_2][var_196_2] = var_196_3
				end))
			else
				arg_196_0:cancelMarkTween(var_196_2, var_196_3, 1)
			end

			var_196_3.name = var_196_2

			var_196_3:SetParent(arg_196_6 and arg_196_0.topMarkRoot or arg_196_0.bottomMarkRoot, false)

			var_196_3.sizeDelta = var_196_0.theme.cellSize
			var_196_3.anchoredPosition = var_196_0.theme:GetLinePosition(iter_196_1.row, iter_196_1.column)
			var_196_3.localScale = Vector3.one

			var_196_3:SetAsLastSibling()

			local var_196_4 = var_196_3:GetComponent(typeof(Image))

			var_196_4.sprite = LoadSprite("chapter/pic/cellgrid", arg_196_3)
			var_196_4.material = arg_196_5
			var_196_3.sizeDelta = arg_196_4

			if not arg_196_7 then
				arg_196_0:startMarkTween(var_196_2, var_196_3)
			else
				arg_196_0:cancelMarkTween(var_196_2, var_196_3, 1)
			end
		end
	end
end

function var_0_0.hideQuadMark(arg_198_0, arg_198_1)
	if arg_198_1 and not arg_198_0.markQuads[arg_198_1] then
		return
	end

	for iter_198_0, iter_198_1 in pairs(arg_198_0.markQuads) do
		if not arg_198_1 or iter_198_0 == arg_198_1 then
			for iter_198_2, iter_198_3 in pairs(iter_198_1) do
				arg_198_0:cancelMarkTween(iter_198_2, iter_198_3)

				iter_198_1[iter_198_2]:GetComponent(typeof(Image)).material = nil
				iter_198_1[iter_198_2] = nil
			end

			arg_198_0:GetLoader():RemoveInst(iter_198_1)

			arg_198_0.markQuads[iter_198_0] = nil
		end
	end
end

function var_0_0.CreateEdgeIndex(arg_199_0, arg_199_1, arg_199_2, arg_199_3)
	return ChapterCell.Line2Name(arg_199_0, arg_199_1) .. (arg_199_3 and "_" .. arg_199_3 or "") .. "_" .. arg_199_2
end

function var_0_0.CreateEdge(arg_200_0, arg_200_1, arg_200_2, arg_200_3, arg_200_4, arg_200_5, arg_200_6)
	if arg_200_1 <= 0 or arg_200_1 >= 16 then
		return
	end

	local var_200_0 = arg_200_0:GetEdgePool(arg_200_6)
	local var_200_1 = arg_200_0.contextData.chapterVO
	local var_200_2 = var_200_1.theme:GetLinePosition(arg_200_2.row, arg_200_2.column)
	local var_200_3 = var_200_1.theme.cellSize

	assert(arg_200_6, "Missing key, Please PM Programmer")

	local var_200_4 = 1
	local var_200_5 = 0

	while var_200_5 < 4 do
		var_200_5 = var_200_5 + 1

		if bit.band(arg_200_1, var_200_4) > 0 then
			local var_200_6 = arg_200_0.CreateEdgeIndex(arg_200_2.row, arg_200_2.column, var_200_5, arg_200_6)

			arg_200_0.cellEdges[arg_200_6] = arg_200_0.cellEdges[arg_200_6] or {}
			arg_200_0.cellEdges[arg_200_6][var_200_6] = arg_200_0.cellEdges[arg_200_6][var_200_6] or tf(var_200_0:Dequeue())

			local var_200_7 = arg_200_0.cellEdges[arg_200_6][var_200_6]

			var_200_7.name = var_200_6

			var_200_7:SetParent(arg_200_0.bottomMarkRoot, false)

			arg_200_4 = arg_200_4 or 0
			arg_200_5 = arg_200_5 or 3

			local var_200_8 = bit.band(var_200_5, 1) == 1 and var_200_3.x - arg_200_4 * 2 or var_200_3.y - arg_200_4 * 2
			local var_200_9 = arg_200_5

			var_200_7.sizeDelta = Vector2.New(var_200_8, var_200_9)
			var_200_7.pivot = Vector2.New(0.5, 0)

			local var_200_10 = math.pi * 0.5 * -var_200_5
			local var_200_11 = math.cos(var_200_10) * (var_200_3.x * 0.5 - arg_200_4)
			local var_200_12 = math.sin(var_200_10) * (var_200_3.y * 0.5 - arg_200_4)

			var_200_7.anchoredPosition = Vector2.New(var_200_11 + var_200_2.x, var_200_12 + var_200_2.y)
			var_200_7.localRotation = Quaternion.Euler(0, 0, (5 - var_200_5) * 90)

			if arg_200_3 then
				arg_200_0:startMarkTween(var_200_6, var_200_7)
			else
				arg_200_0:cancelMarkTween(var_200_6, var_200_7, 1)
			end
		end

		var_200_4 = var_200_4 * 2
	end
end

function var_0_0.ClearEdge(arg_201_0, arg_201_1)
	for iter_201_0, iter_201_1 in pairs(arg_201_0.cellEdges) do
		for iter_201_2 = 1, 4 do
			local var_201_0 = arg_201_0.CreateEdgeIndex(arg_201_1.row, arg_201_1.column, iter_201_2, iter_201_0)

			if iter_201_1[var_201_0] then
				local var_201_1 = arg_201_0:GetEdgePool(iter_201_0)
				local var_201_2 = tf(iter_201_1[var_201_0])

				arg_201_0:cancelMarkTween(var_201_0, var_201_2)
				var_201_1:Enqueue(var_201_2, false)

				iter_201_1[var_201_0] = nil
			end
		end
	end
end

function var_0_0.ClearEdges(arg_202_0, arg_202_1)
	if not next(arg_202_0.cellEdges) then
		return
	end

	for iter_202_0, iter_202_1 in pairs(arg_202_0.cellEdges) do
		if not arg_202_1 or arg_202_1 == iter_202_0 then
			local var_202_0 = arg_202_0:GetEdgePool(iter_202_0)

			for iter_202_2, iter_202_3 in pairs(iter_202_1) do
				arg_202_0:cancelMarkTween(iter_202_2, iter_202_3)
				var_202_0:Enqueue(go(iter_202_3), false)
			end

			arg_202_0.cellEdges[iter_202_0] = nil
		end
	end
end

function var_0_0.CreateOutlines(arg_203_0, arg_203_1, arg_203_2, arg_203_3, arg_203_4, arg_203_5)
	local var_203_0 = arg_203_0.contextData.chapterVO
	local var_203_1 = var_203_0.theme.cellSize + var_203_0.theme.cellSpace

	for iter_203_0, iter_203_1 in pairs(arg_203_1) do
		local var_203_2 = arg_203_0:GetEdgePool(arg_203_5)
		local var_203_3 = var_203_0.theme:GetLinePosition(iter_203_1.row / 2, iter_203_1.column / 2)

		assert(arg_203_5, "Missing key, Please PM Programmer")

		local var_203_4 = arg_203_0.CreateEdgeIndex(iter_203_1.row, iter_203_1.column, 0, arg_203_5)

		arg_203_0.cellEdges[arg_203_5] = arg_203_0.cellEdges[arg_203_5] or {}
		arg_203_0.cellEdges[arg_203_5][var_203_4] = arg_203_0.cellEdges[arg_203_5][var_203_4] or tf(var_203_2:Dequeue())

		local var_203_5 = arg_203_0.cellEdges[arg_203_5][var_203_4]

		var_203_5.name = var_203_4

		var_203_5:SetParent(arg_203_0.bottomMarkRoot, false)

		arg_203_3 = arg_203_3 or 0
		arg_203_4 = arg_203_4 or 3

		local var_203_6 = var_0_3[iter_203_1.normal][1] ~= 0 and var_203_1.x or var_203_1.y
		local var_203_7 = arg_203_4
		local var_203_8 = var_203_6 * 0.5
		local var_203_9 = iter_203_1.normal % 4 + 1
		local var_203_10 = (iter_203_1.normal + 2) % 4 + 1
		local var_203_11 = {
			iter_203_1.row + var_0_3[var_203_9][1],
			iter_203_1.column + var_0_3[var_203_9][2]
		}
		local var_203_12 = arg_203_1[var_203_11[1] + var_0_3[iter_203_1.normal][1] .. "_" .. var_203_11[2] + var_0_3[iter_203_1.normal][2]] or arg_203_1[var_203_11[1] - var_0_3[iter_203_1.normal][1] .. "_" .. var_203_11[2] - var_0_3[iter_203_1.normal][2]]
		local var_203_13 = {
			iter_203_1.row + var_0_3[var_203_10][1],
			iter_203_1.column + var_0_3[var_203_10][2]
		}
		local var_203_14 = arg_203_1[var_203_13[1] + var_0_3[iter_203_1.normal][1] .. "_" .. var_203_13[2] + var_0_3[iter_203_1.normal][2]] or arg_203_1[var_203_13[1] - var_0_3[iter_203_1.normal][1] .. "_" .. var_203_13[2] - var_0_3[iter_203_1.normal][2]]

		if var_203_12 then
			local var_203_15 = iter_203_1.row + var_0_3[iter_203_1.normal][1] == var_203_12.row + var_0_3[var_203_12.normal][1] or iter_203_1.column + var_0_3[iter_203_1.normal][2] == var_203_12.column + var_0_3[var_203_12.normal][2]

			var_203_6 = var_203_15 and var_203_6 + arg_203_3 or var_203_6 - arg_203_3
			var_203_8 = var_203_15 and var_203_8 + arg_203_3 or var_203_8 - arg_203_3
		end

		if var_203_14 then
			var_203_6 = (iter_203_1.row + var_0_3[iter_203_1.normal][1] == var_203_14.row + var_0_3[var_203_14.normal][1] or iter_203_1.column + var_0_3[iter_203_1.normal][2] == var_203_14.column + var_0_3[var_203_14.normal][2]) and var_203_6 + arg_203_3 or var_203_6 - arg_203_3
		end

		var_203_5.sizeDelta = Vector2.New(var_203_6, var_203_7)
		var_203_5.pivot = Vector2.New(var_203_8 / var_203_6, 0)

		local var_203_16 = var_0_3[iter_203_1.normal][2] * -arg_203_3
		local var_203_17 = var_0_3[iter_203_1.normal][1] * arg_203_3

		var_203_5.anchoredPosition = Vector2.New(var_203_16 + var_203_3.x, var_203_17 + var_203_3.y)
		var_203_5.localRotation = Quaternion.Euler(0, 0, (5 - iter_203_1.normal) * 90)

		if arg_203_2 then
			arg_203_0:startMarkTween(var_203_4, var_203_5)
		else
			arg_203_0:cancelMarkTween(var_203_4, var_203_5, 1)
		end
	end
end

function var_0_0.CreateOutlineCorners(arg_204_0, arg_204_1, arg_204_2, arg_204_3, arg_204_4, arg_204_5)
	local var_204_0 = arg_204_0.contextData.chapterVO

	for iter_204_0, iter_204_1 in pairs(arg_204_1) do
		local var_204_1 = arg_204_0:GetEdgePool(arg_204_5)
		local var_204_2 = var_204_0.theme:GetLinePosition(iter_204_1.row + var_0_4[iter_204_1.corner][1] * 0.5, iter_204_1.column + var_0_4[iter_204_1.corner][2] * 0.5)

		assert(arg_204_5, "Missing key, Please PM Programmer")

		local var_204_3 = arg_204_0.CreateEdgeIndex(iter_204_1.row, iter_204_1.column, iter_204_1.corner, arg_204_5)

		arg_204_0.cellEdges[arg_204_5] = arg_204_0.cellEdges[arg_204_5] or {}
		arg_204_0.cellEdges[arg_204_5][var_204_3] = arg_204_0.cellEdges[arg_204_5][var_204_3] or tf(var_204_1:Dequeue())

		local var_204_4 = arg_204_0.cellEdges[arg_204_5][var_204_3]

		var_204_4.name = var_204_3

		var_204_4:SetParent(arg_204_0.bottomMarkRoot, false)

		arg_204_3 = arg_204_3 or 0
		arg_204_4 = arg_204_4 or 3

		local var_204_5 = arg_204_4
		local var_204_6 = arg_204_4

		var_204_4.sizeDelta = Vector2.New(var_204_5, var_204_6)
		var_204_4.pivot = Vector2.New(1, 0)

		local var_204_7 = var_0_4[iter_204_1.corner][2] * -arg_204_3
		local var_204_8 = var_0_4[iter_204_1.corner][1] * arg_204_3

		var_204_4.anchoredPosition = Vector2.New(var_204_7 + var_204_2.x, var_204_8 + var_204_2.y)
		var_204_4.localRotation = Quaternion.Euler(0, 0, (5 - iter_204_1.corner) * 90)

		if arg_204_2 then
			arg_204_0:startMarkTween(var_204_3, var_204_4)
		else
			arg_204_0:cancelMarkTween(var_204_3, var_204_4, 1)
		end
	end
end

function var_0_0.updateCoastalGunAttachArea(arg_205_0)
	local var_205_0 = arg_205_0.contextData.chapterVO:getCoastalGunArea()

	arg_205_0:hideQuadMark(ChapterConst.MarkCoastalGun)
	arg_205_0:showQuadMark(var_205_0, ChapterConst.MarkCoastalGun, "cell_coastal_gun", Vector2(110, 110), nil, false)
end

function var_0_0.InitIdolsAnim(arg_206_0)
	local var_206_0 = arg_206_0.contextData.chapterVO
	local var_206_1 = pg.chapter_pop_template[var_206_0.id]

	if not var_206_1 then
		return
	end

	local var_206_2 = var_206_1.sd_location

	for iter_206_0, iter_206_1 in ipairs(var_206_2) do
		arg_206_0.idols = arg_206_0.idols or {}

		local var_206_3 = ChapterCell.Line2Name(iter_206_1[1][1], iter_206_1[1][2])
		local var_206_4 = arg_206_0.cellRoot:Find(var_206_3 .. "/" .. ChapterConst.ChildAttachment)

		assert(var_206_4, "cant find attachment")

		local var_206_5 = AttachmentSpineAnimationCell.New(var_206_4)

		var_206_5:SetLine({
			row = iter_206_1[1][1],
			column = iter_206_1[1][2]
		})
		table.insert(arg_206_0.idols, var_206_5)
		var_206_5:Set(iter_206_1[2])
		var_206_5:SetRoutine(var_206_1.sd_act[iter_206_0])
	end
end

function var_0_0.ClearIdolsAnim(arg_207_0)
	if arg_207_0.idols then
		for iter_207_0, iter_207_1 in ipairs(arg_207_0.idols) do
			iter_207_1:Clear()
		end

		table.clear(arg_207_0.idols)

		arg_207_0.idols = nil
	end
end

function var_0_0.GetEnemyCellView(arg_208_0, arg_208_1)
	local var_208_0 = _.detect(arg_208_0.cellChampions, function(arg_209_0)
		local var_209_0 = arg_209_0:GetLine()

		return var_209_0.row == arg_208_1.row and var_209_0.column == arg_208_1.column
	end)

	if not var_208_0 then
		local var_208_1 = ChapterCell.Line2Name(arg_208_1.row, arg_208_1.column)

		var_208_0 = arg_208_0.attachmentCells[var_208_1]
	end

	return var_208_0
end

function var_0_0.TransformLine2PlanePos(arg_210_0, arg_210_1)
	local var_210_0 = string.char(string.byte("A") + arg_210_1.column - arg_210_0.indexMin.y)
	local var_210_1 = string.char(string.byte("1") + arg_210_1.row - arg_210_0.indexMin.x)

	return var_210_0 .. var_210_1
end

function var_0_0.AlignListContainer(arg_211_0, arg_211_1)
	local var_211_0 = arg_211_0.childCount

	for iter_211_0 = arg_211_1, var_211_0 - 1 do
		local var_211_1 = arg_211_0:GetChild(iter_211_0)

		setActive(var_211_1, false)
	end

	for iter_211_1 = var_211_0, arg_211_1 - 1 do
		cloneTplTo(arg_211_0:GetChild(0), arg_211_0)
	end

	for iter_211_2 = 0, arg_211_1 - 1 do
		local var_211_2 = arg_211_0:GetChild(iter_211_2)

		setActive(var_211_2, true)
	end
end

function var_0_0.frozen(arg_212_0)
	arg_212_0.forzenCount = (arg_212_0.forzenCount or 0) + 1

	arg_212_0.parent:frozen()
end

function var_0_0.unfrozen(arg_213_0)
	if arg_213_0.exited then
		return
	end

	arg_213_0.forzenCount = (arg_213_0.forzenCount or 0) - 1

	arg_213_0.parent:unfrozen()
end

function var_0_0.isfrozen(arg_214_0)
	return arg_214_0.parent.frozenCount > 0
end

function var_0_0.clear(arg_215_0)
	arg_215_0:clearAll()

	if (arg_215_0.forzenCount or 0) > 0 then
		arg_215_0.parent:unfrozen(arg_215_0.forzenCount)
	end
end

return var_0_0
