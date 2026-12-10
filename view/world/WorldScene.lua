local var_0_0 = class("WorldScene", import("..base.BaseUI"))

var_0_0.SceneOp = "WorldScene.SceneOp"
var_0_0.Listeners = {
	onAchievementAchieved = "OnAchievementAchieved",
	onUpdateEventTips = "OnUpdateEventTips",
	onSelectFleet = "OnSelectFleet",
	onUpdateSubmarineSupport = "OnUpdateSubmarineSupport",
	onClearMoveQueue = "ClearMoveQueue",
	onModelSelectMap = "OnModelSelectMap",
	onUpdateDaily = "OnUpdateDaily",
	onUpdateProgress = "OnUpdateProgress",
	onUpdateScale = "OnUpdateScale",
	onUpdateRound = "OnUpdateRound",
	onDisposeMap = "OnDisposeMap",
	onFleetSelected = "OnFleetSelected"
}
var_0_0.optionsPath = {
	"top/adapt/top_chapter/option",
	"top/adapt/top_stage/option"
}

function var_0_0.forceGC(arg_1_0)
	return true
end

function var_0_0.getUIName(arg_2_0)
	return "WorldUI"
end

function var_0_0.loaderInfo(arg_3_0)
	return "world", AutoLoader
end

function var_0_0.getBGM(arg_4_0)
	local var_4_0 = {}

	if arg_4_0:GetInMap() == false then
		-- block empty
	else
		table.insert(var_4_0, nowWorld():GetActiveMap():GetBGM() or "")
	end

	for iter_4_0, iter_4_1 in ipairs(var_4_0) do
		if iter_4_1 ~= "" then
			return iter_4_1
		end
	end

	return var_0_0.super.getBGM(arg_4_0)
end

function var_0_0.getResource(arg_5_0)
	local var_5_0 = {
		"scenes/worldmap3d",
		"model/worldmapmodel",
		"world/object/world_plane",
		"ui/darkfog",
		"ui/sairenfog",
		"world/cell/base",
		"world/object/yangliu_shang",
		"world/object/yangliu_you",
		"world/object/yangliu_xia",
		"world/object/yangliu_zuo",
		"world/object/longjuanfeng_shang",
		"world/object/longjuanfeng_you",
		"world/object/longjuanfeng_xia",
		"world/object/longjuanfeng_zuo",
		"world/object/ice",
		"world/object/poison01",
		"world/object/poison02",
		"world/object/longjuanfeng",
		"ui/san_low",
		"weaponframes",
		"shiptype"
	}

	return table.insertto(var_5_0, var_0_0.super.getResource(arg_5_0))
end

function var_0_0.insertResToList(arg_6_0, arg_6_1, arg_6_2)
	if noEmptyStr(arg_6_2) and not table.contains(arg_6_1, arg_6_2) then
		table.insert(arg_6_1, arg_6_2)
	end
end

function var_0_0.insertResListToList(arg_7_0, arg_7_1, arg_7_2)
	for iter_7_0, iter_7_1 in ipairs(arg_7_2 or {}) do
		arg_7_0:insertResToList(arg_7_1, iter_7_1)
	end
end

function var_0_0.insertPrefixResToList(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	if noEmptyStr(arg_8_3) then
		arg_8_0:insertResToList(arg_8_1, arg_8_2 .. arg_8_3)
	end
end

function var_0_0.insertWorldBuffIconRes(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	if arg_9_2 and arg_9_2.config and noEmptyStr(arg_9_2.config.icon) then
		arg_9_0:insertPrefixResToList(arg_9_1, arg_9_3, arg_9_2.config.icon)
	end
end

function var_0_0.downloadWorldResList(arg_10_0, arg_10_1, arg_10_2)
	SplitPackConst.DownloadByLuaArr(arg_10_1, function()
		if arg_10_0.exited then
			return
		end

		return existCall(arg_10_2)
	end)
end

function var_0_0.getAtlasResList(arg_12_0)
	local var_12_0 = {}

	for iter_12_0, iter_12_1 in pairs(WSEntranceTpl.prefabName) do
		arg_12_0:insertPrefixResToList(var_12_0, "world/mark/", iter_12_1)
	end

	arg_12_0:insertResToList(var_12_0, "world/mark/dsj_srgr")

	return var_12_0
end

function var_0_0.getMapCellResList(arg_13_0, arg_13_1)
	local var_13_0 = {}

	if not arg_13_1 then
		return var_13_0
	end

	local var_13_1 = arg_13_1:GetTerrain()

	if var_13_1 == WorldMapCell.TerrainStream or var_13_1 == WorldMapCell.TerrainWind or var_13_1 == WorldMapCell.TerrainIce or var_13_1 == WorldMapCell.TerrainPoison then
		arg_13_0:insertResToList(var_13_0, (WorldConst.GetTerrainEffectRes(var_13_1, arg_13_1.terrainDir, arg_13_1.terrainStrong)))
	end

	local var_13_2 = arg_13_1:GetEmotion()

	if noEmptyStr(var_13_2) then
		arg_13_0:insertResToList(var_13_0, "ui/" .. var_13_2)
	end

	return var_13_0
end

function var_0_0.getMapAttachmentResList(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = {}

	if not arg_14_2 then
		return var_14_0
	end

	if arg_14_2.type == WorldMapAttachment.TypeArtifact then
		local var_14_1 = arg_14_2:GetArtifaceInfo()

		if var_14_1 and noEmptyStr(var_14_1[3]) then
			arg_14_0:insertPrefixResToList(var_14_0, WorldConst.ResChapterPrefab, var_14_1[3])
		end

		return var_14_0
	end

	local var_14_2 = arg_14_2.config

	if not var_14_2 then
		return var_14_0
	end

	if arg_14_2.type == WorldMapAttachment.TypeEvent then
		local var_14_3 = arg_14_2:GetReplaceDisplayEnemyConfig()

		if var_14_3 then
			if arg_14_2:IsAvatar() then
				arg_14_0:insertPrefixResToList(var_14_0, "char/", var_14_3.icon)
			else
				arg_14_0:insertPrefixResToList(var_14_0, "enemies/", var_14_3.icon)

				if noEmptyStr(var_14_3.icon) then
					arg_14_0:insertResToList(var_14_0, "enemies/" .. var_14_3.icon .. "_d_blue")
				end
			end
		elseif arg_14_2:IsAvatar() then
			arg_14_0:insertPrefixResToList(var_14_0, "char/", var_14_2.icon)
		elseif math.floor(var_14_2.enemyicon / 2) == 2 then
			arg_14_0:insertPrefixResToList(var_14_0, WorldConst.ResChapterPrefab, var_14_2.icon)
		elseif math.floor(var_14_2.enemyicon / 2) == 0 then
			arg_14_0:insertPrefixResToList(var_14_0, WorldConst.ResBoxPrefab, var_14_2.icon)
		end
	elseif arg_14_2.type == WorldMapAttachment.TypeBox then
		if arg_14_2:IsAvatar() then
			arg_14_0:insertPrefixResToList(var_14_0, "char/", var_14_2.icon)
		else
			arg_14_0:insertPrefixResToList(var_14_0, WorldConst.ResBoxPrefab, var_14_2.icon)
		end
	elseif WorldMapAttachment.IsEnemyType(arg_14_2.type) then
		if arg_14_2:IsAvatar() then
			arg_14_0:insertPrefixResToList(var_14_0, "char/", var_14_2.icon)
		else
			arg_14_0:insertPrefixResToList(var_14_0, "enemies/", var_14_2.icon)

			if noEmptyStr(var_14_2.icon) then
				arg_14_0:insertResToList(var_14_0, "enemies/" .. var_14_2.icon .. "_d_blue")
			end
		end
	elseif arg_14_2.type == WorldMapAttachment.TypeTransportFleet then
		arg_14_0:insertPrefixResToList(var_14_0, "enemies/", var_14_2.icon)
	elseif arg_14_2.type == WorldMapAttachment.TypeTrap then
		if arg_14_2:IsAvatar() then
			arg_14_0:insertPrefixResToList(var_14_0, "char/", var_14_2.trap_fx)
		else
			arg_14_0:insertPrefixResToList(var_14_0, WorldConst.ResBoxPrefab, var_14_2.trap_fx)
		end
	end

	for iter_14_0, iter_14_1 in ipairs(arg_14_2:GetBuffList()) do
		arg_14_0:insertWorldBuffIconRes(var_14_0, iter_14_1, "world/buff/")
	end

	if arg_14_1 then
		local var_14_4 = arg_14_2:GetRadiationBuffs()

		if #var_14_4 > 0 then
			local var_14_5, var_14_6, var_14_7 = unpack(var_14_4[1])
			local var_14_8 = pg.world_SLGbuff_data[var_14_6]

			if var_14_8 then
				arg_14_0:insertPrefixResToList(var_14_0, "world/mapbuff/", var_14_8.icon)
			end
		else
			for iter_14_2, iter_14_3 in ipairs(arg_14_1:GetBuffList(WorldMap.FactionEnemy, arg_14_2)) do
				arg_14_0:insertWorldBuffIconRes(var_14_0, iter_14_3, "world/mapbuff/")
			end
		end
	end

	return var_14_0
end

function var_0_0.getCarryItemResList(arg_15_0, arg_15_1)
	local var_15_0 = {}

	if arg_15_1 and arg_15_1.config then
		if arg_15_1:IsAvatar() then
			arg_15_0:insertPrefixResToList(var_15_0, "char/", arg_15_1.config.icon)
		else
			arg_15_0:insertPrefixResToList(var_15_0, WorldConst.ResBoxPrefab, arg_15_1.config.icon)
		end
	end

	return var_15_0
end

function var_0_0.getWorldFleetResList(arg_16_0, arg_16_1)
	local var_16_0 = {}

	if not arg_16_1 then
		return var_16_0
	end

	arg_16_0:insertPrefixResToList(var_16_0, "char/", arg_16_1:GetPrefab())

	for iter_16_0, iter_16_1 in ipairs(arg_16_1:GetBuffFxList()) do
		if type(iter_16_1) == "table" then
			for iter_16_2, iter_16_3 in ipairs(iter_16_1) do
				arg_16_0:insertPrefixResToList(var_16_0, "ui/", iter_16_3)
			end
		else
			arg_16_0:insertPrefixResToList(var_16_0, "ui/", iter_16_1)
		end
	end

	for iter_16_4, iter_16_5 in ipairs(arg_16_1:GetCarries()) do
		arg_16_0:insertResListToList(var_16_0, arg_16_0:getCarryItemResList(iter_16_5))
	end

	for iter_16_6, iter_16_7 in ipairs(arg_16_1:GetBuffList()) do
		arg_16_0:insertWorldBuffIconRes(var_16_0, iter_16_7, "world/buff/")
	end

	arg_16_0:insertWorldBuffIconRes(var_16_0, arg_16_1:GetDamageBuff(), "world/buff/")
	arg_16_0:insertWorldBuffIconRes(var_16_0, arg_16_1:GetWatchingBuff(), "world/watchingbuff/")

	if arg_16_1:IsCatSalvage() then
		local var_16_1 = arg_16_1:GetDisplayCommander()

		if var_16_1 then
			arg_16_0:insertPrefixResToList(var_16_0, "commandericon/", var_16_1:getPainting())
		end
	end

	for iter_16_8, iter_16_9 in pairs(arg_16_1:getCommanders()) do
		if iter_16_9 then
			local var_16_2 = iter_16_9:getSkills()[1]

			if var_16_2 then
				arg_16_0:insertPrefixResToList(var_16_0, "commanderskillicon/", var_16_2:getConfig("icon"))
			end
		end
	end

	for iter_16_10, iter_16_11 in ipairs({
		TeamType.Main,
		TeamType.Vanguard
	}) do
		for iter_16_12, iter_16_13 in ipairs(arg_16_1:GetTeamShips(iter_16_11, true)) do
			local var_16_3 = WorldConst.FetchShipVO(iter_16_13.id)

			if var_16_3 then
				arg_16_0:insertPrefixResToList(var_16_0, "SquareIcon/", var_16_3:getPainting())
			end
		end
	end

	return var_16_0
end

function var_0_0.getMapResList(arg_17_0, arg_17_1)
	local var_17_0 = {
		"world/object/world_plane",
		"ui/darkfog",
		"ui/sairenfog",
		"world/cell/base",
		"world/object/yangliu_shang",
		"world/object/yangliu_you",
		"world/object/yangliu_xia",
		"world/object/yangliu_zuo",
		"world/object/longjuanfeng_shang",
		"world/object/longjuanfeng_you",
		"world/object/longjuanfeng_xia",
		"world/object/longjuanfeng_zuo",
		"world/object/ice",
		"world/object/poison01",
		"world/object/poison02",
		"world/object/longjuanfeng",
		"ui/san_low",
		"weaponframes",
		"shiptype"
	}

	if not arg_17_1 then
		return var_17_0
	end

	if arg_17_1.theme and noEmptyStr(arg_17_1.theme.assetSea) then
		arg_17_0:insertPrefixResToList(var_17_0, "chapter/pic/", arg_17_1.theme.assetSea)
	end

	for iter_17_0, iter_17_1 in ipairs(checkExist(arg_17_1, {
		"config"
	}, {
		"float_items"
	}) or {}) do
		arg_17_0:insertPrefixResToList(var_17_0, WorldConst.ResChapterPrefab, iter_17_1[3])
	end

	for iter_17_2, iter_17_3 in pairs(arg_17_1.cells or {}) do
		arg_17_0:insertResListToList(var_17_0, arg_17_0:getMapCellResList(iter_17_3))

		for iter_17_4, iter_17_5 in ipairs(iter_17_3.attachments or {}) do
			arg_17_0:insertResListToList(var_17_0, arg_17_0:getMapAttachmentResList(arg_17_1, iter_17_5))
		end
	end

	for iter_17_6, iter_17_7 in ipairs(arg_17_1:GetNormalFleets()) do
		arg_17_0:insertResListToList(var_17_0, arg_17_0:getWorldFleetResList(iter_17_7))
	end

	for iter_17_8, iter_17_9 in ipairs(nowWorld():GetWorldMapBuffs()) do
		arg_17_0:insertWorldBuffIconRes(var_17_0, iter_17_9, "world/buff/")
	end

	local var_17_1 = WorldBuff.New()

	var_17_1:Setup({
		floor = 0,
		id = WorldConst.MoveLimitBuffId
	})
	arg_17_0:insertWorldBuffIconRes(var_17_0, var_17_1, "world/buff/")

	return var_17_0
end

function var_0_0.getUIAnimResList(arg_18_0, arg_18_1)
	local var_18_0 = {}

	arg_18_0:insertPrefixResToList(var_18_0, "ui/", arg_18_1)

	return var_18_0
end

function var_0_0.getStrikeAnimResList(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = arg_19_0:getUIAnimResList(arg_19_1)

	if arg_19_2 then
		arg_19_0:insertPrefixResToList(var_19_0, "painting/", arg_19_2:getPainting())
		arg_19_0:insertPrefixResToList(var_19_0, "char/", arg_19_2:getPrefab())
	end

	return var_19_0
end

function var_0_0.init(arg_20_0)
	for iter_20_0, iter_20_1 in pairs(var_0_0.Listeners) do
		arg_20_0[iter_20_0] = function(...)
			var_0_0[iter_20_1](arg_20_0, ...)
		end
	end

	arg_20_0:bind(var_0_0.SceneOp, function(arg_22_0, ...)
		arg_20_0:Op(...)
	end)

	arg_20_0.camera = pg.UIMgr.GetInstance().levelCamera:GetComponent(typeof(Camera))
	arg_20_0.rtUIMain = pg.UIMgr.GetInstance().LevelMain

	setActive(arg_20_0.rtUIMain, false)

	arg_20_0.rtGrid = arg_20_0.rtUIMain:Find("LevelGrid")

	setActive(arg_20_0.rtGrid, true)

	arg_20_0.rtDragLayer = arg_20_0.rtGrid:Find("DragLayer")
	arg_20_0.rtEnvBG = arg_20_0._tf:Find("main/bg")
	arg_20_0.rtTop = arg_20_0._tf:Find("top")
	arg_20_0.rtTopAtlas = arg_20_0.rtTop:Find("adapt/top_chapter")

	setActive(arg_20_0.rtTopAtlas, false)

	arg_20_0.rtRightAtlas = arg_20_0.rtTop:Find("adapt/right_chapter")

	setActive(arg_20_0.rtRightAtlas, false)

	arg_20_0.rtBottomAtlas = arg_20_0.rtTop:Find("adapt/bottom_chapter")

	setActive(arg_20_0.rtBottomAtlas, false)

	arg_20_0.rtTransportAtlas = arg_20_0.rtTop:Find("transport_chapter")

	setActive(arg_20_0.rtTransportAtlas, false)

	arg_20_0.rtTopMap = arg_20_0.rtTop:Find("adapt/top_stage")

	setActive(arg_20_0.rtTopMap, false)

	arg_20_0.rtLeftMap = arg_20_0.rtTop:Find("adapt/left_stage")

	setActive(arg_20_0.rtLeftMap, false)

	arg_20_0.rtRightMap = arg_20_0.rtTop:Find("adapt/right_stage")

	setActive(arg_20_0.rtRightMap, false)

	arg_20_0.rtOutMap = arg_20_0.rtTop:Find("effect_stage")

	setActive(arg_20_0.rtOutMap, false)

	arg_20_0.rtClickStop = arg_20_0.rtTop:Find("stop_click")

	onButton(arg_20_0, arg_20_0.rtClickStop:Find("long_move"), function()
		if #arg_20_0.moveQueue > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_fleet_stop"))
			arg_20_0:ClearMoveQueue()
		end
	end)
	onButton(arg_20_0, arg_20_0.rtClickStop:Find("auto_fight"), function()
		local var_24_0 = nowWorld()

		if var_24_0.isAutoFight then
			pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_tip_bigworld_stop"))
			var_24_0:TriggerAutoFight(false)
		else
			assert(false, "stop clicker shouldn't active")
		end
	end)
	setActive(arg_20_0.rtClickStop, false)

	arg_20_0.wsPool = WSPool.New()

	arg_20_0.wsPool:Setup(arg_20_0._tf:Find("resources"))

	arg_20_0.wsAnim = WSAnim.New()

	arg_20_0.wsAnim:Setup()

	arg_20_0.wsTimer = WSTimer.New()

	arg_20_0.wsTimer:Setup()

	arg_20_0.wsDragProxy = WSDragProxy.New()
	arg_20_0.wsDragProxy.transform = arg_20_0.rtDragLayer
	arg_20_0.wsDragProxy.wsTimer = arg_20_0.wsTimer

	arg_20_0.wsDragProxy:Setup({
		clickCall = function(arg_25_0, arg_25_1)
			if arg_20_0.svScannerPanel:isShowing() then
				local var_25_0, var_25_1 = arg_20_0:CheckScannerEnable(arg_20_0:ScreenPos2MapPos(arg_25_1.position))

				if var_25_0 then
					arg_20_0.svScannerPanel:ActionInvoke("DisplayWindow", var_25_0, var_25_1)
				else
					arg_20_0.svScannerPanel:ActionInvoke("HideWindow")
				end
			else
				arg_20_0:OnClickMap(arg_20_0:ScreenPos2MapPos(arg_25_1.position))
			end
		end,
		longPressCall = function()
			arg_20_0:OnLongPressMap(arg_20_0:ScreenPos2MapPos(Vector3(Input.mousePosition.x, Input.mousePosition.y)))
		end
	})

	arg_20_0.wsMapCamera = WSMapCamera.New()
	arg_20_0.wsMapCamera.camera = arg_20_0.camera

	arg_20_0.wsMapCamera:Setup()
	arg_20_0:InitSubView()
	arg_20_0:AddWorldListener()

	arg_20_0.moveQueue = {}
	arg_20_0.achievedList = {}
	arg_20_0.mapOps = {}
	arg_20_0.wsCommands = {}

	WSCommand.Bind(arg_20_0)
	arg_20_0:OpOpen()
end

function var_0_0.InitSubView(arg_27_0)
	arg_27_0.resAtlas = WorldResource.New(arg_27_0.rtTopAtlas:Find("resources"), arg_27_0.event)

	arg_27_0.resAtlas:ExecuteAction("Show")

	arg_27_0.resMap = WorldResource.New(arg_27_0.rtTopMap:Find("resources"), arg_27_0.event)

	arg_27_0.resMap:ExecuteAction("Show")

	arg_27_0.rtPanelList = arg_27_0._tf:Find("panel_list")
	arg_27_0.svOrderPanel = SVOrderPanel.New(arg_27_0.rtPanelList, arg_27_0.event, {
		wsPool = arg_27_0.wsPool
	})
	arg_27_0.svScannerPanel = SVScannerPanel.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0:bind(SVScannerPanel.ShowView, function(arg_28_0)
		arg_27_0.wsMap:ShowScannerMap(true)
		setActive(arg_27_0.wsMap.rtTop, false)
		arg_27_0:HideMapUI()
	end)
	arg_27_0:bind(SVScannerPanel.HideView, function(arg_29_0)
		arg_27_0.wsMap:ShowScannerMap(false)
		setActive(arg_27_0.wsMap.rtTop, true)
		arg_27_0:DisplayMapUI()
	end)
	arg_27_0:bind(SVScannerPanel.HideGoing, function(arg_30_0, arg_30_1, arg_30_2)
		arg_27_0.wsMap:ShowScannerMap(false)
		setActive(arg_27_0.wsMap.rtTop, true)
		arg_27_0:DisplayMapUI()
		arg_27_0:OnClickCell(arg_30_1, arg_30_2)
	end)

	arg_27_0.svRealmPanel = SVRealmPanel.New(arg_27_0.rtPanelList, arg_27_0.event)
	arg_27_0.svAchievement = SVAchievement.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0:bind(SVAchievement.HideView, function(arg_31_0)
		table.remove(arg_27_0.achievedList, 1)

		return (#arg_27_0.achievedList > 0 and function()
			arg_27_0:ShowSubView("Achievement", arg_27_0.achievedList[1])
		end or function()
			arg_27_0:Op("OpInteractive")
		end)()
	end)

	arg_27_0.svDebugPanel = SVDebugPanel.New(arg_27_0.rtPanelList, arg_27_0.event)
	arg_27_0.svFloatPanel = SVFloatPanel.New(arg_27_0.rtTop, arg_27_0.event)

	arg_27_0:bind(SVFloatPanel.ReturnCall, function(arg_34_0, arg_34_1)
		arg_27_0:Op("OpCall", function(arg_35_0)
			arg_35_0()

			local var_35_0 = nowWorld():GetActiveEntrance()

			if arg_34_1.id == var_35_0.id then
				arg_27_0.wsAtlas:UpdateSelect()
				arg_27_0.wsAtlas:UpdateSelect(arg_34_1)
			else
				arg_27_0:ClickAtlas(var_35_0)
			end
		end)
	end)
	arg_27_0:bind(SVFloatPanel.DelegateCall, function(arg_36_0, arg_36_1)
		local var_36_0, var_36_1 = nowWorld():CanDelegate()

		if not var_36_0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n(var_36_1))

			return
		end

		arg_27_0.svSingleDelegatePanel:ExecuteAction("Show", arg_36_1)
	end)

	arg_27_0.svPoisonPanel = SVPoisonPanel.New(arg_27_0.rtPanelList, arg_27_0.event)
	arg_27_0.svGlobalBuff = SVGlobalBuff.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0:bind(SVGlobalBuff.HideView, function(arg_37_0, arg_37_1)
		return existCall(arg_37_1)
	end)

	arg_27_0.svBossProgress = SVBossProgress.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0:bind(SVBossProgress.HideView, function(arg_38_0, arg_38_1)
		return existCall(arg_38_1)
	end)

	arg_27_0.svSalvageResult = SVSalvageResult.New(arg_27_0.rtPanelList, arg_27_0.event)
	arg_27_0.svDelegatePanel = ChapterAutoPanelTypeWorld.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0.svDelegatePanel:RegisterView(arg_27_0)

	arg_27_0.svSingleDelegatePanel = ChapterAutoPanelTypeWorldSingle.New(arg_27_0.rtPanelList, arg_27_0.event)

	arg_27_0.svSingleDelegatePanel:RegisterView(arg_27_0)
end

function var_0_0.didEnter(arg_39_0)
	arg_39_0:OverlayPanel(arg_39_0.rtTop)

	arg_39_0.warningSairen = not arg_39_0.contextData.inSave

	if getProxy(ChapterAutoProxy):HasTypeCommission(ChapterAutoProxy.TYPE.WORLD) or arg_39_0.contextData.inWorld then
		arg_39_0:Op("OpSetInMap", false, function()
			arg_39_0.wsAtlas:UpdateSelect(nowWorld():GetActiveEntrance())
		end)
	else
		arg_39_0:Op("OpSetInMap", true)
	end
end

function var_0_0.onBackPressed(arg_41_0)
	if arg_41_0.inCutIn then
		return
	elseif arg_41_0.svDebugPanel:isShowing() then
		arg_41_0:HideSubView("DebugPanel")
	elseif arg_41_0.svAchievement:isShowing() then
		arg_41_0:HideSubView("Achievement")
	elseif arg_41_0.svGlobalBuff:isShowing() then
		arg_41_0:HideSubView("GlobalBuff")
	elseif arg_41_0.svBossProgress:isShowing() then
		arg_41_0:HideSubView("BossProgress")
	elseif arg_41_0.svOrderPanel:isShowing() then
		arg_41_0:HideSubView("OrderPanel")
	elseif arg_41_0.svScannerPanel:isShowing() then
		arg_41_0:HideSubView("ScannerPanel")
	elseif arg_41_0.svPoisonPanel:isShowing() then
		arg_41_0:HideSubView("PoisonPanel")
	elseif arg_41_0.svSalvageResult:isShowing() then
		arg_41_0:HideSubView("SalvageResult")
	elseif arg_41_0.svDelegatePanel:isShowing() then
		arg_41_0:HideSubView("DelegatePanel")
	elseif arg_41_0.svSingleDelegatePanel:isShowing() then
		arg_41_0:HideSubView("SingleDelegatePanel")
	elseif arg_41_0.wsMapLeft and isActive(arg_41_0.wsMapLeft.toggleMask) then
		arg_41_0.wsMapLeft:HideToggleMask()
	elseif not arg_41_0:GetInMap() then
		triggerButton(arg_41_0.rtTopAtlas:Find("back_button"))
	else
		triggerButton(arg_41_0.wsMapTop.btnBack)
	end
end

function var_0_0.quickExitFunc(arg_42_0)
	arg_42_0:Op("OpCall", function(arg_43_0)
		arg_43_0()

		local var_43_0 = {}

		if nowWorld():CheckReset() then
			table.insert(var_43_0, function(arg_44_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("world_recycle_notice"),
					onYes = arg_44_0
				})
			end)
		end

		seriesAsync(var_43_0, function()
			var_0_0.super.quickExitFunc(arg_42_0)
		end)
	end)
end

function var_0_0.ExitWorld(arg_46_0, arg_46_1, arg_46_2)
	local var_46_0 = {}

	if not arg_46_2 then
		table.insert(var_46_0, function(arg_47_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("world_exit_tip"),
				onYes = arg_47_0,
				onNo = function()
					return existCall(arg_46_1)
				end
			})
		end)
	end

	if not arg_46_2 and nowWorld():CheckReset() then
		table.insert(var_46_0, function(arg_49_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("world_recycle_notice"),
				onYes = arg_49_0,
				onNo = function()
					return existCall(arg_46_1)
				end
			})
		end)
	end

	table.insert(var_46_0, function(arg_51_0)
		if arg_46_0:GetInMap() then
			arg_46_0:EaseOutMapUI(arg_51_0)
		else
			arg_46_0:EaseOutAtlasUI(arg_51_0)
		end
	end)
	seriesAsync(var_46_0, function()
		existCall(arg_46_1)
		arg_46_0:closeView()
	end)
end

function var_0_0.SaveState(arg_53_0)
	arg_53_0.contextData.inSave = true
	arg_53_0.contextData.inWorld = arg_53_0:GetInMap() == false
	arg_53_0.contextData.inShop = false
	arg_53_0.contextData.inPort = false
end

function var_0_0.willExit(arg_54_0)
	arg_54_0:SaveState()
	arg_54_0:RemoveWorldListener()
	arg_54_0:UnOverlayPanel(arg_54_0.rtTop, arg_54_0._tf)
	arg_54_0.svOrderPanel:Destroy()
	arg_54_0.svScannerPanel:Destroy()
	arg_54_0.svAchievement:Destroy()
	arg_54_0.svRealmPanel:Destroy()
	arg_54_0.svDebugPanel:Destroy()
	arg_54_0.svFloatPanel:Destroy()
	arg_54_0.svPoisonPanel:Destroy()
	arg_54_0.svGlobalBuff:Destroy()
	arg_54_0.svBossProgress:Destroy()
	arg_54_0.svDelegatePanel:Destroy()
	arg_54_0.svSingleDelegatePanel:Destroy()
	arg_54_0.resAtlas:Destroy()

	arg_54_0.resAtlas = nil

	arg_54_0.resMap:Destroy()

	arg_54_0.resMap = nil

	arg_54_0:DisposeAtlas()
	arg_54_0:DisposeAtlasUI()
	arg_54_0:DisposeMap()
	arg_54_0:DisposeMapUI()
	arg_54_0.wsPool:Dispose()

	arg_54_0.wsPool = nil

	arg_54_0.wsAnim:Dispose()

	arg_54_0.wsAnim = nil

	arg_54_0.wsTimer:Dispose()

	arg_54_0.wsTimer = nil

	arg_54_0.wsDragProxy:Dispose()

	arg_54_0.wsDragProxy = nil

	arg_54_0.wsMapCamera:Dispose()

	arg_54_0.wsMapCamera = nil

	arg_54_0:VerifyMapOp()
	arg_54_0:OpDispose()
	WSCommand.Unbind(arg_54_0)
	WBank:Recycle(WorldMapOp)
end

function var_0_0.SetPlayer(arg_55_0, arg_55_1)
	arg_55_0.player = arg_55_1

	arg_55_0.resAtlas:ActionInvoke("setPlayer", arg_55_0.player)
	arg_55_0.resMap:ActionInvoke("setPlayer", arg_55_0.player)
end

function var_0_0.AddWorldListener(arg_56_0)
	local var_56_0 = nowWorld()

	var_56_0:AddListener(World.EventUpdateProgress, arg_56_0.onUpdateProgress)
	var_56_0:GetTaskProxy():AddListener(WorldTaskProxy.EventUpdateDailyTaskIds, arg_56_0.onUpdateDaily)
end

function var_0_0.RemoveWorldListener(arg_57_0)
	local var_57_0 = nowWorld()

	var_57_0:RemoveListener(World.EventUpdateProgress, arg_57_0.onUpdateProgress)
	var_57_0:GetTaskProxy():RemoveListener(WorldTaskProxy.EventUpdateDailyTaskIds, arg_57_0.onUpdateDaily)
end

function var_0_0.SetInMap(arg_58_0, arg_58_1, arg_58_2)
	if arg_58_1 then
		arg_58_2 = defaultValue(arg_58_2, function()
			arg_58_0:Op("OpInteractive")
		end)
	end

	if arg_58_0.inMap == arg_58_1 then
		return existCall(arg_58_2)
	end

	local var_58_0 = {}
	local var_58_1 = {}

	arg_58_0:StopAnim()

	if arg_58_0.inMap then
		table.insert(var_58_0, function(arg_60_0)
			arg_58_0:Op("OpSwitchOutMap", arg_60_0)
		end)
	elseif arg_58_0.inMap ~= nil then
		table.insert(var_58_0, function(arg_61_0)
			arg_58_0:Op("OpSwitchOutWorld", arg_61_0)
		end)
	end

	table.insert(var_58_0, function(arg_62_0)
		arg_58_0:Op("OpCall", function(arg_63_0)
			parallelAsync(var_58_1, function()
				arg_63_0()

				return arg_62_0()
			end)
		end)
	end)
	table.insert(var_58_1, function(arg_65_0)
		arg_58_0:DisplayEnv(arg_65_0)
	end)
	table.insert(var_58_1, function(arg_66_0)
		arg_58_0:LoadMap(nowWorld():GetActiveMap(), arg_66_0)
	end)

	if arg_58_1 then
		table.insert(var_58_0, function(arg_67_0)
			arg_58_0:Op("OpSwitchInMap", arg_67_0)
		end)
	else
		table.insert(var_58_1, function(arg_68_0)
			arg_58_0:LoadAtlas(arg_68_0)
		end)
		table.insert(var_58_0, function(arg_69_0)
			arg_58_0:Op("OpSwitchInWorld", arg_69_0)
		end)
		table.insert(var_58_0, function(arg_70_0)
			arg_58_0:CheckGuideWorld(arg_70_0)
		end)
	end

	table.insert(var_58_0, function(arg_71_0)
		arg_58_0:PlayBGM()
		arg_71_0()
	end)

	arg_58_0.inMap = arg_58_1

	seriesAsync(var_58_0, arg_58_2)
end

function var_0_0.CheckGuideWorld(arg_72_0, arg_72_1)
	local var_72_0 = nowWorld()
	local var_72_1 = {}

	table.insert(var_72_1, {
		"CHAPTER_AUTO_WORLD_GUIDE",
		function()
			return var_72_0:CanDelegate()
		end
	})

	local var_72_2 = pg.NewStoryMgr.GetInstance()

	for iter_72_0, iter_72_1 in ipairs(var_72_1) do
		if not var_72_2:IsPlayed(iter_72_1[1]) and iter_72_1[2]() then
			return WorldGuider.GetInstance():PlayGuide(iter_72_1[1], nil, arg_72_1)
		end
	end

	existCall(arg_72_1)
end

function var_0_0.GetInMap(arg_74_0)
	return arg_74_0.inMap
end

function var_0_0.ShowSubView(arg_75_0, arg_75_1, arg_75_2, arg_75_3)
	local var_75_0 = arg_75_0["sv" .. arg_75_1]

	var_75_0:Load()
	var_75_0:ActionInvoke("Setup", unpack(arg_75_2 or {}))
	var_75_0:ActionInvoke("Show", unpack(arg_75_3 or {}))
end

function var_0_0.HideSubView(arg_76_0, arg_76_1, ...)
	arg_76_0["sv" .. arg_76_1]:ActionInvoke("Hide", ...)
end

function var_0_0.DisplayAtlasUI(arg_77_0)
	arg_77_0:DisplayAtlasTop()
	arg_77_0:DisplayAtlasRight()
	arg_77_0:DisplayAtlasBottom()
	arg_77_0:UpdateSystemOpen()
end

function var_0_0.HideAtlasUI(arg_78_0)
	arg_78_0:HideAtlasTop()
	arg_78_0:HideAtlasRight()
	arg_78_0:HideAtlasBottom()
end

function var_0_0.EaseInAtlasUI(arg_79_0, arg_79_1)
	arg_79_0:CancelAtlasUITween()
	parallelAsync({
		function(arg_80_0)
			setAnchoredPosition(arg_79_0.rtTopAtlas, {
				y = arg_79_0.rtTopAtlas.rect.height
			})
			arg_79_0.wsTimer:AddTween(LeanTween.moveY(arg_79_0.rtTopAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_80_0)).uniqueId)
		end,
		function(arg_81_0)
			setAnchoredPosition(arg_79_0.rtBottomAtlas, {
				y = -arg_79_0.rtBottomAtlas.rect.height
			})
			arg_79_0.wsTimer:AddTween(LeanTween.moveY(arg_79_0.rtBottomAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_81_0)).uniqueId)
		end,
		function(arg_82_0)
			setAnchoredPosition(arg_79_0.rtRightAtlas, {
				x = arg_79_0.rtRightAtlas.rect.width
			})
			arg_79_0.wsTimer:AddTween(LeanTween.moveX(arg_79_0.rtRightAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_82_0)).uniqueId)
		end
	}, function()
		return existCall(arg_79_1)
	end)
end

function var_0_0.EaseOutAtlasUI(arg_84_0, arg_84_1)
	arg_84_0:CancelAtlasUITween()
	parallelAsync({
		function(arg_85_0)
			setAnchoredPosition(arg_84_0.rtTopAtlas, {
				y = 0
			})
			arg_84_0.wsTimer:AddTween(LeanTween.moveY(arg_84_0.rtTopAtlas, arg_84_0.rtTopAtlas.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_85_0)).uniqueId)
		end,
		function(arg_86_0)
			setAnchoredPosition(arg_84_0.rtBottomAtlas, {
				y = 0
			})
			arg_84_0.wsTimer:AddTween(LeanTween.moveY(arg_84_0.rtBottomAtlas, -arg_84_0.rtBottomAtlas.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_86_0)).uniqueId)
		end,
		function(arg_87_0)
			setAnchoredPosition(arg_84_0.rtRightAtlas, {
				x = 0
			})
			arg_84_0.wsTimer:AddTween(LeanTween.moveX(arg_84_0.rtRightAtlas, arg_84_0.rtRightAtlas.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_87_0)).uniqueId)
		end
	}, function()
		return existCall(arg_84_1)
	end)
end

function var_0_0.CancelAtlasUITween(arg_89_0)
	LeanTween.cancel(go(arg_89_0.rtTransportAtlas))
	LeanTween.cancel(go(arg_89_0.rtTopAtlas))
	LeanTween.cancel(go(arg_89_0.rtBottomAtlas))
	LeanTween.cancel(go(arg_89_0.rtRightAtlas))
end

function var_0_0.DisposeAtlasUI(arg_90_0)
	arg_90_0:HideAtlasUI()
	arg_90_0:DisposeAtlasTransport()
	arg_90_0:DisposeAtlasTop()
	arg_90_0:DisposeAtlasRight()
	arg_90_0:DisposeAtlasBottom()
end

function var_0_0.DisplayAtlas(arg_91_0)
	local var_91_0 = nowWorld():GetActiveEntrance()

	arg_91_0.wsAtlas:SwitchArea(var_91_0:GetAreaId())
	arg_91_0.wsAtlas:UpdateActiveMark()
	arg_91_0.wsAtlas:ShowOrHide(true)
end

function var_0_0.HideAtlas(arg_92_0)
	arg_92_0.wsAtlas:UpdateSelect()
	arg_92_0.wsAtlas:ShowOrHide(false)
end

function var_0_0.ClickAtlas(arg_93_0, arg_93_1)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

	local var_93_0 = arg_93_1:GetAreaId()

	if not nowWorld():CheckAreaUnlock(var_93_0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("area_lock"))

		return
	end

	if arg_93_0.wsAtlas.nowArea then
		arg_93_0.wsAtlas:UpdateSelect()

		if arg_93_0.wsAtlas.selectEntrance ~= arg_93_1 then
			arg_93_0.wsAtlas:UpdateSelect(arg_93_1)
		end
	else
		arg_93_0:EnterToModelMap(var_93_0)
	end
end

function var_0_0.LoadAtlas(arg_94_0, arg_94_1)
	local var_94_0 = {}

	if not arg_94_0.wsAtlas then
		table.insert(var_94_0, function(arg_95_0)
			arg_94_0:downloadWorldResList(arg_94_0:getAtlasResList(), arg_95_0)
		end)
		table.insert(var_94_0, function(arg_96_0)
			arg_94_0.wsAtlas = arg_94_0:NewAtlas()

			arg_94_0.wsAtlas:LoadScene(function()
				arg_94_0.wsAtlas:AddListener(WSAtlasWorld.EventUpdateselectEntrance, arg_94_0.onModelSelectMap)
				arg_94_0.wsAtlas:UpdateAtlas(nowWorld():GetAtlas())

				return arg_96_0()
			end)
		end)
	end

	seriesAsync(var_94_0, arg_94_1)
end

function var_0_0.NewAtlas(arg_98_0)
	local var_98_0 = WSAtlasWorld.New()

	var_98_0.wsTimer = arg_98_0.wsTimer

	function var_98_0.onClickColor(arg_99_0, arg_99_1)
		if arg_98_0.wsAtlas:CheckIsTweening() then
			return
		end

		arg_98_0:Op("OpCall", function(arg_100_0)
			arg_100_0()
			arg_98_0:ClickAtlas(arg_99_0)
		end)
	end

	var_98_0:Setup()

	return var_98_0
end

function var_0_0.DisposeAtlas(arg_101_0)
	if arg_101_0.wsAtlas then
		arg_101_0:HideAtlas()
		arg_101_0.wsAtlas:RemoveListener(WSAtlasWorld.EventUpdateselectEntrance, arg_101_0.onModelSelectMap)
		arg_101_0.wsAtlas:Dispose()

		arg_101_0.wsAtlas = nil
	end
end

function var_0_0.DisplayAtlasTop(arg_102_0)
	arg_102_0.wsAtlasTop = arg_102_0.wsAtlasTop or arg_102_0:NewAtlasTop(arg_102_0.rtTopAtlas)

	setActive(arg_102_0.rtTopAtlas, true)
	setActive(arg_102_0.rtTopAtlas:Find("print/title_world"), true)
	setActive(arg_102_0.rtTopAtlas:Find("print/title_view"), false)
	setActive(arg_102_0.rtTopAtlas:Find("sairen_warning"), arg_102_0.warningSairen and #nowWorld():GetAtlas().sairenEntranceList > 0)

	arg_102_0.warningSairen = false
end

function var_0_0.UpdateDelegateDisplay(arg_103_0)
	if arg_103_0.svDelegatePanel:isShowing() then
		arg_103_0:HideSubView("DelegatePanel")
	end

	if arg_103_0.svSingleDelegatePanel:isShowing() then
		arg_103_0:HideSubView("SingleDelegatePanel")
	end

	if arg_103_0.wsAtlasRight then
		arg_103_0.wsAtlasRight:UpdateDelegate()
	end

	if arg_103_0.svFloatPanel:isShowing() then
		arg_103_0.svFloatPanel:UpdatePanel()
	end
end

function var_0_0.HideAtlasTop(arg_104_0)
	setActive(arg_104_0.rtTopAtlas, false)
end

function var_0_0.NewAtlasTop(arg_105_0, arg_105_1)
	local var_105_0 = {
		transform = arg_105_1
	}

	onButton(arg_105_0, arg_105_1:Find("back_button"), function()
		if getProxy(ChapterAutoProxy):HasTypeCommission(ChapterAutoProxy.TYPE.WORLD) then
			arg_105_0:Op("OpCall", function(arg_107_0)
				arg_105_0:ExitWorld(arg_107_0)
			end)
		else
			arg_105_0:Op("OpCall", function(arg_108_0)
				arg_108_0()
				arg_105_0:BackToMap()
			end)
		end
	end, SFX_CANCEL)

	return var_105_0
end

function var_0_0.DisposeAtlasTop(arg_109_0)
	arg_109_0.wsAtlasTop = nil
end

function var_0_0.DisplayAtlasRight(arg_110_0)
	arg_110_0.wsAtlasRight = arg_110_0.wsAtlasRight or arg_110_0:NewAtlasRight(arg_110_0.rtRightAtlas)

	arg_110_0.wsAtlasRight:SetOverSize(arg_110_0.rtTop:Find("adapt").offsetMax.x)
	setActive(arg_110_0.rtRightAtlas, true)
end

function var_0_0.HideAtlasRight(arg_111_0)
	setActive(arg_111_0.rtRightAtlas, false)
end

function var_0_0.NewAtlasRight(arg_112_0, arg_112_1, arg_112_2)
	local var_112_0 = WSAtlasRight.New()

	var_112_0.transform = arg_112_1

	var_112_0:Setup()
	onButton(arg_112_0, var_112_0.btnSettings, function()
		arg_112_0:Op("OpOpenScene", SCENE.SETTINGS, {
			scroll = "world_settings",
			page = NewSettingsScene.PAGE_OPTION
		})
	end, SFX_PANEL)
	onButton(arg_112_0, var_112_0.btnSwitch, function()
		if getProxy(ChapterAutoProxy):IsCommissionDoing() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_auto_plan_error_tip1"))

			return
		end

		arg_112_0:Op("OpOpenLayer", Context.New({
			mediator = WorldSwitchPlanningMediator,
			viewComponent = WorldSwitchPlanningLayer
		}))
	end, SFX_CONFIRM)
	onButton(arg_112_0, var_112_0.btnDelegate, function()
		local var_115_0, var_115_1 = nowWorld():CanDelegate()

		if not var_115_0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n(var_115_1))

			return
		end

		arg_112_0.svDelegatePanel:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(arg_112_0, var_112_0.btnDeleCancel, function()
		arg_112_0:emit(WorldMediator.OnFinishDelegate)
	end, SFX_CANCEL)
	onButton(arg_112_0, var_112_0.btnDeleConfirm, function()
		arg_112_0:emit(WorldMediator.OnFinishDelegate)
	end, SFX_CONFIRM)

	return var_112_0
end

function var_0_0.DisposeAtlasRight(arg_118_0)
	if arg_118_0.wsAtlasRight then
		arg_118_0.wsAtlasRight:Dispose()

		arg_118_0.wsAtlasRight = nil
	end
end

function var_0_0.DisplayAtlasBottom(arg_119_0)
	arg_119_0.wsAtlasBottom = arg_119_0.wsAtlasBottom or arg_119_0:NewAtlasBottom(arg_119_0.rtBottomAtlas)

	arg_119_0.wsAtlasBottom:SetOverSize(arg_119_0.rtTop:Find("adapt").offsetMax.x)
	arg_119_0.wsAtlasBottom:UpdateScale(1)
	setActive(arg_119_0.rtBottomAtlas, true)
	setActive(arg_119_0.wsAtlasBottom.btnDailyTask:Find("tip"), nowWorld():GetTaskProxy():canAcceptDailyTask())
end

function var_0_0.HideAtlasBottom(arg_120_0)
	setActive(arg_120_0.rtBottomAtlas, false)
end

function var_0_0.NewAtlasBottom(arg_121_0, arg_121_1)
	local var_121_0 = WSAtlasBottom.New()

	var_121_0.transform = arg_121_1
	var_121_0.wsTimer = arg_121_0.wsTimer

	var_121_0:Setup()

	if CAMERA_MOVE_OPEN then
		var_121_0:AddListener(WSAtlasBottom.EventUpdateScale, arg_121_0.onUpdateScale)
	end

	onButton(arg_121_0, var_121_0.btnOverview, function()
		if arg_121_0.wsAtlas:CheckIsTweening() then
			return
		end

		arg_121_0:Op("OpCall", function(arg_123_0)
			arg_121_0.wsAtlas:LoadModel(function()
				arg_123_0()
				arg_121_0:ReturnToModelArea()
			end)
		end)
	end, SFX_PANEL)
	onButton(arg_121_0, var_121_0.btnBoss, function()
		if nowWorld():GetBossProxy():IsOpen() then
			arg_121_0:Op("OpOpenScene", SCENE.WORLDBOSS)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		end
	end, SFX_PANEL)
	onButton(arg_121_0, var_121_0.btnShop, function()
		arg_121_0:Op("OpOpenLayer", Context.New({
			mediator = WorldShopMediator,
			viewComponent = WorldShopLayer
		}))
	end, SFX_PANEL)
	onButton(arg_121_0, var_121_0.btnCollection, function()
		arg_121_0:Op("OpOpenScene", SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_RECORD
		})
	end, SFX_PANEL)
	onButton(arg_121_0, var_121_0.btnDailyTask, function()
		local var_128_0 = nowWorld()

		if var_128_0:IsSystemOpen(WorldConst.SystemDailyTask) then
			var_128_0:GetTaskProxy():checkDailyTask(function()
				arg_121_0:Op("OpOpenLayer", Context.New({
					mediator = WorldDailyTaskMediator,
					viewComponent = WorldDailyTaskLayer
				}))
			end)
		else
			pg.TipsMgr.GetInstance(i18n("world_daily_task_lock"))
		end
	end, SFX_PANEL)

	return var_121_0
end

function var_0_0.DisposeAtlasBottom(arg_130_0)
	if arg_130_0.wsAtlasBottom then
		arg_130_0.wsAtlasBottom:Dispose()

		arg_130_0.wsAtlasBottom = nil
	end
end

function var_0_0.DisplayAtlasTransport(arg_131_0)
	arg_131_0.wsAtlasTransport = arg_131_0.wsAtlasTransport or arg_131_0:NewAtlasTransport(arg_131_0.rtTransportAtlas)

	setActive(arg_131_0.rtTransportAtlas, true)
end

function var_0_0.HideAtlasTransport(arg_132_0)
	setActive(arg_132_0.rtTransportAtlas, false)
end

function var_0_0.NewAtlasTransport(arg_133_0, arg_133_1)
	local var_133_0 = {
		transform = arg_133_1,
		btnBack = arg_133_1:Find("adapt/btn_back")
	}

	onButton(arg_133_0, var_133_0.btnBack, function()
		assert(arg_133_0.inTransportMode, "this isn't transport mode atlas")
		arg_133_0:BackToMap()
	end, SFX_CANCEL)

	return var_133_0
end

function var_0_0.DisposeAtlasTransport(arg_135_0)
	arg_135_0.wsAtlasTransport = nil
end

function var_0_0.DisplayMapUI(arg_136_0)
	arg_136_0:DisplayMapTop()
	arg_136_0:DisplayMapLeft()
	arg_136_0:DisplayMapRight()
	arg_136_0:DisplayMapOut()
	arg_136_0:UpdateSystemOpen()
end

function var_0_0.HideMapUI(arg_137_0)
	arg_137_0:HideMapTop()
	arg_137_0:HideMapLeft()
	arg_137_0:HideMapRight()
	arg_137_0:HideMapOut()
end

function var_0_0.UpdateMapUI(arg_138_0)
	local var_138_0 = nowWorld()
	local var_138_1 = var_138_0:GetActiveEntrance()
	local var_138_2 = var_138_0:GetActiveMap()

	arg_138_0.wsMapTop:Update(var_138_1, var_138_2)
	arg_138_0.wsMapLeft:UpdateMap(var_138_2)
	arg_138_0.wsMapRight:Update(var_138_1, var_138_2)
	arg_138_0.wsMapOut:UpdateMap(var_138_2)
end

function var_0_0.EaseInMapUI(arg_139_0, arg_139_1)
	arg_139_0:CancelMapUITween()
	parallelAsync({
		function(arg_140_0)
			setAnchoredPosition(arg_139_0.rtTopMap, {
				y = arg_139_0.rtTopMap.rect.height
			})
			arg_139_0.wsTimer:AddTween(LeanTween.moveY(arg_139_0.rtTopMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_140_0)).uniqueId)
		end,
		function(arg_141_0)
			setAnchoredPosition(arg_139_0.rtLeftMap, {
				x = -arg_139_0.rtLeftMap.rect.width
			})
			arg_139_0.wsTimer:AddTween(LeanTween.moveX(arg_139_0.rtLeftMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_141_0)).uniqueId)
		end,
		function(arg_142_0)
			setAnchoredPosition(arg_139_0.rtRightMap, {
				x = arg_139_0.rtRightMap.rect.width
			})
			arg_139_0.wsTimer:AddTween(LeanTween.moveX(arg_139_0.rtRightMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(arg_142_0)).uniqueId)
		end
	}, function()
		return existCall(arg_139_1)
	end)
end

function var_0_0.EaseOutMapUI(arg_144_0, arg_144_1)
	arg_144_0:CancelMapUITween()
	parallelAsync({
		function(arg_145_0)
			setAnchoredPosition(arg_144_0.rtTopMap, {
				y = 0
			})
			arg_144_0.wsTimer:AddTween(LeanTween.moveY(arg_144_0.rtTopMap, arg_144_0.rtTopMap.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_145_0)).uniqueId)
		end,
		function(arg_146_0)
			setAnchoredPosition(arg_144_0.rtLeftMap, {
				x = 0
			})
			arg_144_0.wsTimer:AddTween(LeanTween.moveX(arg_144_0.rtLeftMap, -arg_144_0.rtLeftMap.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_146_0)).uniqueId)
		end,
		function(arg_147_0)
			setAnchoredPosition(arg_144_0.rtRightMap, {
				x = 0
			})
			arg_144_0.wsTimer:AddTween(LeanTween.moveX(arg_144_0.rtRightMap, arg_144_0.rtRightMap.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(arg_147_0)).uniqueId)
		end
	}, function()
		return existCall(arg_144_1)
	end)
end

function var_0_0.CancelMapUITween(arg_149_0)
	LeanTween.cancel(go(arg_149_0.rtTopMap))
	LeanTween.cancel(go(arg_149_0.rtLeftMap))
	LeanTween.cancel(go(arg_149_0.rtRightMap))
end

function var_0_0.DisposeMapUI(arg_150_0)
	arg_150_0:DisposeMapTop()
	arg_150_0:DisposeMapLeft()
	arg_150_0:DisposeMapRight()
	arg_150_0:DisposeMapOut()
end

function var_0_0.DisplayMap(arg_151_0)
	setActive(arg_151_0.rtUIMain, true)
end

function var_0_0.HideMap(arg_152_0)
	setActive(arg_152_0.rtUIMain, false)
end

function var_0_0.ShowMargin(arg_153_0, arg_153_1)
	if arg_153_0.wsMap then
		arg_153_0.wsMap:UpdateTransportDisplay(arg_153_1)
	end
end

function var_0_0.LoadMap(arg_154_0, arg_154_1, arg_154_2)
	assert(arg_154_1, "target map not exist.")

	local var_154_0 = {}

	if not arg_154_1:IsValid() then
		table.insert(var_154_0, function(arg_155_0)
			arg_154_0:emit(WorldMediator.OnMapReq, arg_154_1.id, arg_155_0)
		end)
	end

	seriesAsync(var_154_0, function()
		if arg_154_0.wsMap then
			return existCall(arg_154_2)
		else
			arg_154_0:downloadWorldResList(arg_154_0:getMapResList(arg_154_1), function()
				arg_154_1:AddListener(WorldMap.EventUpdateActive, arg_154_0.onDisposeMap)
				arg_154_1:AddListener(WorldMap.EventUpdateMoveSpeed, arg_154_0.onClearMoveQueue)

				arg_154_0.wsMap = arg_154_0:NewMap(arg_154_1)

				arg_154_0.wsMap:Load(function()
					arg_154_0.wsMap.transform:SetParent(arg_154_0.rtDragLayer, false)
					setActive(arg_154_0.wsMap.transform, true)
					arg_154_0:InitMap()

					return existCall(arg_154_2)
				end)
			end)
		end
	end)
end

function var_0_0.InitMap(arg_159_0)
	for iter_159_0, iter_159_1 in ipairs(arg_159_0.wsMap.wsMapFleets) do
		onButton(arg_159_0, iter_159_1.rtRetreat, function()
			arg_159_0:Op("OpReqRetreat", iter_159_1.fleet)
		end, SFX_PANEL)
		iter_159_1:AddListener(WSMapFleet.EventUpdateSelected, arg_159_0.onFleetSelected)
	end

	arg_159_0.wsMap:AddListener(WSMap.EventUpdateEventTips, arg_159_0.onUpdateEventTips)

	local var_159_0 = nowWorld()

	var_159_0:AddListener(World.EventUpdateSubmarineSupport, arg_159_0.onUpdateSubmarineSupport)
	var_159_0:AddListener(World.EventAchieved, arg_159_0.onAchievementAchieved)

	local var_159_1 = arg_159_0.wsMap.map

	arg_159_0.wsDragProxy:UpdateMap(var_159_1)
	arg_159_0.wsDragProxy:Focus(arg_159_0.wsMap:GetFleet().transform.position)
	arg_159_0.wsMapCamera:UpdateMap(var_159_1)
	arg_159_0:OnUpdateSubmarineSupport()
end

function var_0_0.NewMap(arg_161_0, arg_161_1)
	local var_161_0 = WSMap.New()

	var_161_0.wsPool = arg_161_0.wsPool
	var_161_0.wsTimer = arg_161_0.wsTimer

	var_161_0:Setup(arg_161_1)

	arg_161_0.rtGrid.localEulerAngles = Vector3(arg_161_1.theme.angle, 0, 0)

	return var_161_0
end

function var_0_0.DisposeMap(arg_162_0)
	if arg_162_0.wsMap then
		arg_162_0.wsTimer:ClearInMapTimers()
		arg_162_0.wsTimer:ClearInMapTweens()
		arg_162_0:HideMap()

		local var_162_0 = nowWorld()

		var_162_0:RemoveListener(World.EventUpdateSubmarineSupport, arg_162_0.onUpdateSubmarineSupport)
		var_162_0:RemoveListener(World.EventAchieved, arg_162_0.onAchievementAchieved)

		local var_162_1 = arg_162_0.wsMap.map

		var_162_1:RemoveListener(WorldMap.EventUpdateActive, arg_162_0.onDisposeMap)
		var_162_1:RemoveListener(WorldMap.EventUpdateMoveSpeed, arg_162_0.onClearMoveQueue)
		arg_162_0.wsMap:Dispose()

		arg_162_0.wsMap = nil
	end
end

function var_0_0.OnDisposeMap(arg_163_0, arg_163_1, arg_163_2)
	local var_163_0 = false

	if arg_163_1 == WorldMap.EventUpdateActive then
		var_163_0 = not arg_163_2.active
	end

	if var_163_0 then
		arg_163_0:DisposeMap()
	end
end

function var_0_0.DisplayMapTop(arg_164_0)
	arg_164_0.wsMapTop = arg_164_0.wsMapTop or arg_164_0:NewMapTop(arg_164_0.rtTopMap)

	setActive(arg_164_0.rtTopMap, true)
end

function var_0_0.HideMapTop(arg_165_0)
	setActive(arg_165_0.rtTopMap, false)
end

function var_0_0.NewMapTop(arg_166_0, arg_166_1)
	local var_166_0 = WSMapTop.New()

	var_166_0.transform = arg_166_1

	var_166_0:Setup()

	function var_166_0.cmdSkillFunc(arg_167_0)
		arg_166_0:emit(WorldMediator.OnOpenLayer, Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				isWorld = true,
				skill = arg_167_0
			}
		}))
	end

	function var_166_0.poisonFunc(arg_168_0)
		arg_166_0:ShowSubView("PoisonPanel", {
			arg_168_0
		})
	end

	onButton(arg_166_0, var_166_0.btnBack, function()
		arg_166_0:Op("OpCall", function(arg_170_0)
			arg_166_0:ExitWorld(arg_170_0)
		end)
	end, SFX_CANCEL)

	return var_166_0
end

function var_0_0.DisposeMapTop(arg_171_0)
	if arg_171_0.wsMapTop then
		arg_171_0:HideMapTop()
		arg_171_0.wsMapTop:Dispose()

		arg_171_0.wsMapTop = nil
	end
end

function var_0_0.DisplayMapLeft(arg_172_0)
	arg_172_0.wsMapLeft = arg_172_0.wsMapLeft or arg_172_0:NewMapLeft(arg_172_0.rtLeftMap)

	setActive(arg_172_0.rtLeftMap, true)
end

function var_0_0.HideMapLeft(arg_173_0)
	setActive(arg_173_0.rtLeftMap, false)
end

function var_0_0.NewMapLeft(arg_174_0, arg_174_1)
	local var_174_0 = WSMapLeft.New()

	var_174_0.transform = arg_174_1

	var_174_0:Setup()

	function var_174_0.onAgonyClick()
		arg_174_0:Op("OpOpenLayer", Context.New({
			mediator = WorldInventoryMediator,
			viewComponent = WorldInventoryLayer,
			data = {
				currentFleetIndex = nowWorld():GetActiveMap().findex
			}
		}))
	end

	function var_174_0.onLongPress(arg_176_0)
		local var_176_0 = nowWorld():GetFleet(arg_176_0.fleetId):GetShipVOs(true)

		arg_174_0:Op("OpOpenScene", SCENE.SHIPINFO, {
			shipId = arg_176_0.id,
			shipVOs = var_176_0
		})
	end

	function var_174_0.onClickSalvage(arg_177_0)
		arg_174_0:Op("OpCall", function(arg_178_0)
			arg_178_0()
			arg_174_0:ShowSubView("SalvageResult", {
				arg_177_0
			})
		end)
	end

	var_174_0:AddListener(WSMapLeft.EventSelectFleet, arg_174_0.onSelectFleet)

	return var_174_0
end

function var_0_0.DisposeMapLeft(arg_179_0)
	if arg_179_0.wsMapLeft then
		arg_179_0:HideMapLeft()
		arg_179_0.wsMapLeft:RemoveListener(WSMapLeft.EventSelectFleet, arg_179_0.onSelectFleet)
		arg_179_0.wsMapLeft:Dispose()

		arg_179_0.wsMapLeft = nil
	end
end

function var_0_0.DisplayMapRight(arg_180_0)
	arg_180_0.wsMapRight = arg_180_0.wsMapRight or arg_180_0:NewMapRight(arg_180_0.rtRightMap)

	setActive(arg_180_0.rtRightMap, true)
	arg_180_0:UpdateAutoFightDisplay()
	arg_180_0:UpdateAutoSwitchDisplay()
end

function var_0_0.HideMapRight(arg_181_0)
	setActive(arg_181_0.rtRightMap, false)
end

function var_0_0.HideMapRightCompass(arg_182_0)
	return
end

function var_0_0.HideMapRightMemo(arg_183_0)
	return
end

function var_0_0.NewMapRight(arg_184_0, arg_184_1)
	local var_184_0 = WSMapRight.New()

	var_184_0.transform = arg_184_1
	var_184_0.wsPool = arg_184_0.wsPool
	var_184_0.wsTimer = arg_184_0.wsTimer

	var_184_0:Setup()
	var_184_0:OnUpdateInfoBtnTip()
	var_184_0:OnUpdateHelpBtnTip()
	onButton(arg_184_0, var_184_0.btnOrder, function()
		arg_184_0:Op("OpShowOrderPanel")
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnScan, function()
		arg_184_0:Op("OpShowScannerPanel")
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnDefeat, function()
		var_184_0:OnUpdateHelpBtnTip(true)
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldHelpMediator,
			viewComponent = WorldHelpLayer,
			data = {
				titleId = 4,
				pageId = 5
			}
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnDetail, function()
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldDetailMediator,
			viewComponent = WorldDetailLayer,
			data = {
				fleetId = nowWorld():GetActiveMap():GetFleet().id
			}
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnInformation, function()
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldInformationMediator,
			viewComponent = WorldInformationLayer,
			data = {
				fleetId = nowWorld():GetActiveMap():GetFleet().id
			}
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnInventory, function()
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldInventoryMediator,
			viewComponent = WorldInventoryLayer,
			data = {
				currentFleetIndex = nowWorld():GetActiveMap().findex
			}
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnTransport, function()
		arg_184_0:OnClickTransport()
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnPort, function()
		local var_192_0 = nowWorld():GetActiveMap()
		local var_192_1 = var_192_0:GetFleet()

		if var_192_0:GetCell(var_192_1.row, var_192_1.column):ExistEnemy() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_port_inbattle"))

			return
		end

		arg_184_0:Op("OpReqEnterPort")
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnExit, function()
		local var_193_0 = nowWorld():GetActiveMap()
		local var_193_1 = {}

		if var_193_0:CheckFleetSalvage(true) then
			table.insert(var_193_1, function(arg_194_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("world_catsearch_leavemap"),
					onYes = arg_194_0
				})
			end)
		end

		seriesAsync(var_193_1, function()
			arg_184_0:Op("OpReqJumpOut", var_193_0.gid)
		end)
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.btnHelp, function()
		var_184_0:OnUpdateHelpBtnTip(true)
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldHelpMediator,
			viewComponent = WorldHelpLayer
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.toggleAutoFight:Find("off"), function()
		arg_184_0:Op("OpCall", function(arg_198_0)
			arg_198_0()

			local var_198_0 = {}

			if PlayerPrefs.GetInt("first_auto_fight_mark", 0) == 0 then
				table.insert(var_198_0, function(arg_199_0)
					PlayerPrefs.SetInt("first_auto_fight_mark", 1)
					arg_184_0:Op("OpOpenLayer", Context.New({
						mediator = WorldHelpMediator,
						viewComponent = WorldHelpLayer,
						data = {
							titleId = 2,
							pageId = 8
						},
						onRemoved = arg_199_0
					}))
				end)
			end

			local var_198_1 = nowWorld()

			if var_198_1:IsSystemOpen(WorldConst.SystemOrderSubmarine) and PlayerPrefs.GetInt("world_sub_auto_call", 0) == 1 and var_198_1:GetActiveMap():GetConfig("instruction_available")[1] == 1 and var_198_1:CanCallSubmarineSupport() and not var_198_1:IsSubmarineSupporting() then
				local var_198_2 = var_198_1:CalcOrderCost(WorldConst.OpReqSub)

				if var_198_2 <= PlayerPrefs.GetInt("world_sub_call_line", 0) and var_198_2 <= var_198_1.staminaMgr:GetTotalStamina() then
					if var_198_2 > 0 then
						table.insert(var_198_0, function(arg_200_0)
							pg.MsgboxMgr.GetInstance():ShowMsgBox({
								content = i18n("world_instruction_submarine_2", setColorStr(var_198_2, COLOR_GREEN)),
								onYes = function()
									PlayerPrefs.SetInt("autoSubIsAcitve" .. AutoSubCommand.GetAutoSubMark(SYSTEM_WORLD), 1)
									arg_184_0:Op("OpReqSub", arg_200_0)
								end,
								onNo = arg_200_0
							})
						end)
					else
						PlayerPrefs.SetInt("autoSubIsAcitve" .. AutoSubCommand.GetAutoSubMark(SYSTEM_WORLD), 1)
						table.insert(var_198_0, function(arg_202_0)
							arg_184_0:Op("OpReqSub", arg_202_0)
						end)
					end
				end
			end

			seriesAsync(var_198_0, function()
				pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_tip_bigworld_begin"))
				getProxy(MetaCharacterProxy):setMetaTacticsInfoOnStart()
				PlayerPrefs.SetInt("world_skip_precombat", 1)
				PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
				var_198_1:TriggerAutoFight(true)
				arg_184_0:Op("OpInteractive")
			end)
		end)
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.toggleAutoFight:Find("on"), function()
		arg_184_0:Op("OpCall", function(arg_205_0)
			arg_205_0()
			nowWorld():TriggerAutoFight(false)
			arg_184_0:Op("OpInteractive")
		end)
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.toggleAutoSwitch:Find("off"), function()
		arg_184_0:Op("OpOpenLayer", Context.New({
			mediator = WorldSwitchPlanningMediator,
			viewComponent = WorldSwitchPlanningLayer
		}))
	end, SFX_PANEL)
	onButton(arg_184_0, var_184_0.toggleAutoSwitch:Find("on"), function()
		arg_184_0:Op("OpCall", function(arg_208_0)
			arg_208_0()
			nowWorld():TriggerAutoFight(false)
			arg_184_0:Op("OpInteractive")
		end)
	end, SFX_PANEL)

	return var_184_0
end

function var_0_0.DisposeMapRight(arg_209_0)
	if arg_209_0.wsMapRight then
		arg_209_0:HideMapRight()
		arg_209_0.wsMapRight:Dispose()

		arg_209_0.wsMapRight = nil
	end
end

function var_0_0.DisplayMapOut(arg_210_0)
	arg_210_0.wsMapOut = arg_210_0.wsMapOut or arg_210_0:NewMapOut(arg_210_0.rtOutMap)

	setActive(arg_210_0.rtOutMap, true)
end

function var_0_0.HideMapOut(arg_211_0)
	setActive(arg_211_0.rtOutMap, false)
end

function var_0_0.NewMapOut(arg_212_0, arg_212_1)
	local var_212_0 = WSMapOut.New()

	var_212_0.transform = arg_212_1

	var_212_0:Setup()

	return var_212_0
end

function var_0_0.DisposeMapOut(arg_213_0)
	if arg_213_0.wsMapOut then
		arg_213_0:HideMapOut()
		arg_213_0.wsMapOut:Dispose()

		arg_213_0.wsMapOut = nil
	end
end

function var_0_0.OnUpdateProgress(arg_214_0, arg_214_1, arg_214_2, arg_214_3, arg_214_4)
	arg_214_0:UpdateSystemOpen()

	if arg_214_0.wsMapRight then
		arg_214_0.wsMapRight:OnUpdateHelpBtnTip()
	end
end

function var_0_0.OnUpdateScale(arg_215_0, arg_215_1, arg_215_2, arg_215_3)
	if arg_215_0.wsAtlas and not arg_215_0.wsAtlasBottom:CheckIsTweening() then
		arg_215_0.wsAtlas:UpdateScale(arg_215_3)
	end
end

function var_0_0.OnModelSelectMap(arg_216_0, arg_216_1, arg_216_2, arg_216_3, arg_216_4, arg_216_5)
	if arg_216_3 then
		arg_216_0:ShowSubView("FloatPanel", {
			arg_216_3,
			arg_216_4,
			arg_216_5,
			arg_216_2
		})
	else
		arg_216_0:HideSubView("FloatPanel")
	end
end

function var_0_0.OnUpdateSubmarineSupport(arg_217_0, arg_217_1)
	arg_217_0.wsMap:UpdateSubmarineSupport()

	if arg_217_0.wsMapLeft then
		arg_217_0.wsMapLeft:OnUpdateSubmarineSupport()
	end
end

function var_0_0.OnUpdateDaily(arg_218_0)
	if arg_218_0.wsAtlasBottom then
		setActive(arg_218_0.wsAtlasBottom.btnDailyTask:Find("tip"), nowWorld():GetTaskProxy():canAcceptDailyTask())
	end
end

function var_0_0.OnFleetSelected(arg_219_0, arg_219_1, arg_219_2)
	if arg_219_2.selected then
		arg_219_0.wsDragProxy:Focus(arg_219_2.transform.position, nil, LeanTweenType.easeInOutSine)
	end
end

function var_0_0.OnSelectFleet(arg_220_0, arg_220_1, arg_220_2, arg_220_3)
	if arg_220_3 == nowWorld():GetActiveMap():GetFleet() then
		arg_220_0:Op("OpMoveCamera", 0, 0.1)
	else
		arg_220_0:Op("OpReqSwitchFleet", arg_220_3)
	end
end

function var_0_0.OnClickCell(arg_221_0, arg_221_1, arg_221_2)
	local var_221_0 = nowWorld():GetActiveMap()
	local var_221_1 = var_221_0:GetFleet()
	local var_221_2 = var_221_0:GetCell(arg_221_1, arg_221_2)
	local var_221_3 = var_221_0:FindFleet(var_221_2.row, var_221_2.column)

	if var_221_3 and var_221_3 ~= var_221_1 then
		arg_221_0:Op("OpReqSwitchFleet", var_221_3)
	elseif var_221_0:CheckInteractive() then
		arg_221_0:Op("OpInteractive", true)
	elseif var_221_0:IsSign(arg_221_1, arg_221_2) and ManhattonDist({
		row = var_221_1.row,
		column = var_221_1.column
	}, {
		row = var_221_2.row,
		column = var_221_2.column
	}) <= 1 then
		arg_221_0:Op("OpTriggerSign", var_221_1, var_221_2:GetEventAttachment(), function()
			arg_221_0:Op("OpInteractive")
		end)
	elseif var_221_0:CanLongMove(var_221_1) then
		arg_221_0:Op("OpLongMoveFleet", var_221_1, var_221_2.row, var_221_2.column)
	else
		arg_221_0:Op("OpReqMoveFleet", var_221_1, var_221_2.row, var_221_2.column)
	end
end

function var_0_0.OnClickTransport(arg_223_0)
	if arg_223_0.svScannerPanel:isShowing() then
		return
	end

	arg_223_0:Op("OpCall", function(arg_224_0)
		arg_224_0()
		arg_223_0:QueryTransport(function()
			arg_223_0:EnterTransportWorld()
		end)
	end)
end

function var_0_0.QueryTransport(arg_226_0, arg_226_1)
	local var_226_0 = nowWorld()
	local var_226_1 = var_226_0:GetActiveMap()
	local var_226_2 = {}

	if not var_226_0:IsSystemOpen(WorldConst.SystemOutMap) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_systemClose"))

		return
	end

	if var_226_1:CheckAttachmentTransport() == "story" then
		local var_226_3 = pg.gameset.world_transfer_eventstory.description[1]

		table.insert(var_226_2, function(arg_227_0)
			arg_226_0:OpRaw("OpStory", var_226_3, true, true, false, function(arg_228_0)
				if arg_228_0 == 1 then
					arg_227_0()
				end
			end)
		end)
	end

	if var_226_0:IsSubmarineSupporting() and var_226_1:GetSubmarineFleet():GetAmmo() > 0 then
		table.insert(var_226_2, function(arg_229_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("world_instruction_submarine_6"),
				onYes = arg_229_0
			})
		end)
	end

	if var_226_1:CheckFleetSalvage(true) then
		table.insert(var_226_2, function(arg_230_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("world_catsearch_leavemap"),
				onYes = arg_230_0
			})
		end)
	end

	local var_226_4

	for iter_226_0, iter_226_1 in ipairs(var_226_1:GetNormalFleets()) do
		for iter_226_2, iter_226_3 in ipairs(iter_226_1:GetCarries()) do
			if iter_226_3.config.out_story ~= "" then
				var_226_4 = iter_226_3.config.out_story
			end
		end
	end

	if var_226_4 then
		table.insert(var_226_2, function(arg_231_0)
			arg_226_0:OpRaw("OpStory", var_226_4, true, true, false, function(arg_232_0)
				if arg_232_0 == 1 then
					arg_231_0()
				end
			end)
		end)
	end

	local var_226_5, var_226_6 = var_226_1:CkeckTransport()

	if not var_226_5 then
		table.insert(var_226_2, function(arg_233_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = var_226_6,
				onYes = arg_233_0
			})
		end)
	end

	seriesAsync(var_226_2, function()
		return arg_226_1(var_226_5)
	end)
end

function var_0_0.OnUpdateEventTips(arg_235_0, arg_235_1, arg_235_2)
	if arg_235_0.wsMapRight then
		arg_235_0.wsMapRight:OnUpdateEventTips()
	end

	if arg_235_0.wsMapTop then
		arg_235_0.wsMapTop:OnUpdatePoison()
	end
end

function var_0_0.OnClickMap(arg_236_0, arg_236_1, arg_236_2)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

	local var_236_0 = arg_236_0.wsMap.map
	local var_236_1 = var_236_0.top
	local var_236_2 = var_236_0.bottom
	local var_236_3 = var_236_0.left
	local var_236_4 = var_236_0.right

	if arg_236_1 < var_236_1 or var_236_2 < arg_236_1 or arg_236_2 < var_236_3 or var_236_4 < arg_236_2 then
		arg_236_0:OnClickTransport()
	else
		arg_236_0:OnClickCell(arg_236_1, arg_236_2)
	end
end

function var_0_0.CheckScannerEnable(arg_237_0, arg_237_1, arg_237_2)
	if nowWorld():IsSystemOpen(WorldConst.SystemScanner) then
		local var_237_0 = arg_237_0.wsMap.map:GetCell(arg_237_1, arg_237_2)

		if var_237_0 and var_237_0:GetInFOV() and not var_237_0:InFog() then
			local var_237_1 = var_237_0:GetScannerAttachment()

			if var_237_1 then
				local var_237_2 = arg_237_0.wsMap:GetCell(arg_237_1, arg_237_2).rtAttachments.position

				return var_237_1, arg_237_0.camera:WorldToScreenPoint(var_237_2)
			end
		end
	end
end

function var_0_0.OnLongPressMap(arg_238_0, arg_238_1, arg_238_2)
	if not arg_238_0.svScannerPanel:isShowing() then
		local var_238_0, var_238_1 = arg_238_0:CheckScannerEnable(arg_238_1, arg_238_2)

		if var_238_0 then
			arg_238_0:Op("OpShowScannerPanel", var_238_0, var_238_1)
		end
	end
end

function var_0_0.OnAchievementAchieved(arg_239_0, arg_239_1, arg_239_2, arg_239_3, arg_239_4)
	if arg_239_3 then
		for iter_239_0, iter_239_1 in ipairs(arg_239_3) do
			pg.TipsMgr.GetInstance():ShowTips(iter_239_1)
		end
	end

	if arg_239_4 then
		local var_239_0 = nowWorld()

		if var_239_0.isAutoFight then
			var_239_0:AddAutoInfo("message", i18n("autofight_discovery", arg_239_4.config.target_desc))
		else
			table.insert(arg_239_0.achievedList, {
				arg_239_4,
				arg_239_0.wsMapRight.btnInformation.position
			})
		end
	end
end

function var_0_0.DoAnim(arg_240_0, arg_240_1, arg_240_2)
	arg_240_0:downloadWorldResList(arg_240_0:getUIAnimResList(arg_240_1), function()
		local var_241_0 = arg_240_0.wsAnim

		if not var_241_0:GetAnim(arg_240_1) then
			var_241_0:SetAnim(arg_240_1, arg_240_0:NewUIAnim(arg_240_1))
		end

		var_241_0:GetAnim(arg_240_1):Play(arg_240_2)
	end)
end

function var_0_0.NewUIAnim(arg_242_0, arg_242_1)
	local var_242_0 = UIAnim.New()

	var_242_0:Setup(arg_242_1)
	var_242_0:AddListener(UIAnim.EventLoaded, function()
		var_242_0.transform:SetParent(arg_242_0.rtTop, false)
	end)
	var_242_0:Load()

	return var_242_0
end

function var_0_0.DoStrikeAnim(arg_244_0, arg_244_1, arg_244_2, arg_244_3)
	arg_244_0:downloadWorldResList(arg_244_0:getStrikeAnimResList(arg_244_1, arg_244_2), function()
		local var_245_0 = arg_244_0.wsAnim

		if not var_245_0:GetAnim(arg_244_1) then
			var_245_0:SetAnim(arg_244_1, arg_244_0:NewStrikeAnim(arg_244_1, arg_244_2))
		else
			var_245_0:GetAnim(arg_244_1):ReloadShip(arg_244_2)
		end

		var_245_0:GetAnim(arg_244_1):Play(arg_244_3)
	end)
end

function var_0_0.NewStrikeAnim(arg_246_0, arg_246_1, arg_246_2)
	local var_246_0 = UIStrikeAnim.New()

	var_246_0:Setup(arg_246_1, arg_246_2)
	var_246_0:AddListener(UIStrikeAnim.EventLoaded, function()
		var_246_0.transform:SetParent(arg_246_0.rtTop, false)
	end)
	var_246_0:Load()

	return var_246_0
end

function var_0_0.StopAnim(arg_248_0)
	arg_248_0.wsAnim:Stop()
end

function var_0_0.UpdateSystemOpen(arg_249_0)
	local var_249_0 = nowWorld()

	if arg_249_0:GetInMap() then
		local var_249_1 = var_249_0:GetActiveMap()

		arg_249_0.wsMapLeft.onAgonyClickEnabled = var_249_0:IsSystemOpen(WorldConst.SystemInventory)

		setActive(arg_249_0.wsMapRight.btnInventory, var_249_0:IsSystemOpen(WorldConst.SystemInventory))
		setActive(arg_249_0.wsMapRight.btnTransport, var_249_0:IsSystemOpen(WorldConst.SystemOutMap))
		setActive(arg_249_0.wsMapRight.btnDetail, var_249_0:IsSystemOpen(WorldConst.SystemFleetDetail))
		setActive(arg_249_0.wsMapRight.rtCompassPanel, var_249_0:IsSystemOpen(WorldConst.SystemCompass))
		setActive(arg_249_0.wsMapRight.toggleAutoFight, var_249_1:CanAutoFight())
		setActive(arg_249_0.wsMapRight.toggleAutoSwitch, var_249_0:IsSystemOpen(WorldConst.SystemAutoSwitch))
	else
		setActive(arg_249_0.wsAtlasBottom.btnBoss, var_249_0:IsSystemOpen(WorldConst.SystemWorldBoss))

		local var_249_2 = var_249_0:GetBossProxy():NeedTip()
		local var_249_3 = var_249_0:GetBossProxy():ExistSelfBoss()
		local var_249_4 = WorldBossConst.CanUnlockCurrBoss()
		local var_249_5 = not var_249_3 and not var_249_4

		setActive(arg_249_0.wsAtlasBottom.btnBoss:Find("tip"), var_249_2 or var_249_4 or WorldBossConst.AnyArchivesBossCanGetAward())
		setActive(arg_249_0.wsAtlasBottom.btnBoss:Find("sel"), not var_249_5)

		local var_249_6 = arg_249_0.rtTopAtlas:Find("reset_coutdown")

		onButton(arg_249_0, var_249_6, function()
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("world_reset_tip")
			})
		end, SFX_PANEL)

		local var_249_7 = var_249_0:IsSystemOpen(WorldConst.SystemResetCountDown) and var_249_0:CheckResetProgress()

		setActive(var_249_6, var_249_7)

		if var_249_7 then
			local var_249_8 = var_249_0:GetResetWaitingTime()
			local var_249_9 = math.floor(var_249_8 / 86400)

			if var_249_9 > 0 then
				setText(var_249_6:Find("Text"), i18n("world_reset_1", string.format("  %d  ", var_249_9)))
			elseif var_249_9 == 0 then
				setText(var_249_6:Find("Text"), i18n("world_reset_2", string.format("  %d  ", 0)))
			elseif var_249_9 < 0 then
				setText(var_249_6:Find("Text"), i18n("world_reset_3"))
			end
		end

		setActive(arg_249_0.wsAtlasBottom.btnShop, var_249_0:IsSystemOpen(WorldConst.SystemResetShop))
		setActive(arg_249_0.wsAtlasBottom.btnDailyTask:Find("mask"), not var_249_0:IsSystemOpen(WorldConst.SystemDailyTask))
		setActive(arg_249_0.wsAtlasRight.btnSwitch, var_249_0:IsSystemOpen(WorldConst.SystemAutoSwitch))
		setActive(arg_249_0.wsAtlasRight.btnDelegate, var_249_0:IsSystemOpen(WorldConst.SystemAutoSwitch))
	end

	setActive(arg_249_0.resAtlas._tf, var_249_0:IsSystemOpen(WorldConst.SystemResource))
	setActive(arg_249_0.resMap._tf, var_249_0:IsSystemOpen(WorldConst.SystemResource))
end

function var_0_0.EnterToModelMap(arg_251_0, arg_251_1)
	local var_251_0 = {}

	table.insert(var_251_0, function(arg_252_0)
		setActive(arg_251_0.rtTopAtlas:Find("print/title_world"), true)
		setActive(arg_251_0.rtTopAtlas:Find("print/title_view"), false)
		arg_251_0.wsAtlasBottom:UpdateScale(1, true, arg_252_0)
	end)
	table.insert(var_251_0, function(arg_253_0)
		arg_251_0.wsAtlas:SwitchArea(arg_251_1, true, arg_253_0)
	end)
	parallelAsync(var_251_0, function()
		local var_254_0 = nowWorld():GetAtlas():GetActiveEntrance()

		if arg_251_1 == var_254_0:GetAreaId() then
			arg_251_0.wsAtlas:UpdateSelect(var_254_0)
		end
	end)
end

function var_0_0.ReturnToModelArea(arg_255_0)
	arg_255_0.wsAtlas:UpdateSelect()

	local var_255_0 = {}

	table.insert(var_255_0, function(arg_256_0)
		setActive(arg_255_0.rtTopAtlas:Find("print/title_world"), false)
		setActive(arg_255_0.rtTopAtlas:Find("print/title_view"), true)
		arg_255_0.wsAtlasBottom:UpdateScale(0, true, arg_256_0)
	end)
	table.insert(var_255_0, function(arg_257_0)
		arg_255_0.wsAtlas:SwitchArea(nil, true, arg_257_0)
	end)
	parallelAsync(var_255_0, function()
		return
	end)
end

function var_0_0.EnterTransportWorld(arg_259_0, arg_259_1)
	local var_259_0 = nowWorld()

	arg_259_1 = arg_259_1 or {
		entrance = var_259_0:GetActiveEntrance()
	}

	local var_259_1 = {}

	if arg_259_0:GetInMap() then
		table.insert(var_259_1, function(arg_260_0)
			arg_259_0:Op("OpSetInMap", false, arg_260_0)
		end)
	elseif not arg_259_0.wsAtlas.nowArea then
		table.insert(var_259_1, function(arg_261_0)
			arg_259_0.wsAtlas:SwitchArea(arg_259_1.entrance:GetAreaId(), false, arg_261_0)
		end)
	end

	seriesAsync(var_259_1, function()
		arg_259_0.wsAtlas:UpdateSelect()
		arg_259_0.wsAtlas:UpdateSelect(arg_259_1.entrance, arg_259_1.mapId, arg_259_1.mapTypes)
		arg_259_0.wsAtlas:DisplayTransport(arg_259_0.contextData.displayTransDic or {}, function()
			arg_259_0.contextData.displayTransDic = Clone(var_259_0:GetAtlas().transportDic)
		end)
	end)
end

function var_0_0.BackToMap(arg_264_0)
	if arg_264_0.wsAtlas:CheckIsTweening() then
		return
	end

	arg_264_0:Op("OpSetInMap", true)
end

function var_0_0.DisplayEnv(arg_265_0, arg_265_1)
	local var_265_0 = checkExist(nowWorld():GetActiveMap(), {
		"config"
	}, {
		"map_bg"
	}, {
		1
	}) or "model_bg"
	local var_265_1 = {}

	if arg_265_0.rtEnvBG:GetComponent(typeof(Image)).sprite.name ~= var_265_0 then
		table.insert(var_265_1, function(arg_266_0)
			arg_265_0:downloadWorldResList({
				"world/map/" .. var_265_0
			}, arg_266_0)
		end)
		table.insert(var_265_1, function(arg_267_0)
			LoadSpriteAsync("world/map/" .. var_265_0, var_265_0, function(arg_268_0)
				setImageSprite(arg_265_0.rtEnvBG, arg_268_0)

				return arg_267_0()
			end)
		end)
	end

	seriesAsync(var_265_1, arg_265_1)
end

function var_0_0.ScreenPos2MapPos(arg_269_0, arg_269_1)
	local var_269_0 = arg_269_0.wsMap
	local var_269_1 = var_269_0.map
	local var_269_2 = arg_269_0.camera:ScreenPointToRay(arg_269_1)
	local var_269_3, var_269_4 = Plane.New(var_269_0.rtQuads.forward, -Vector3.Dot(var_269_0.rtQuads.position, var_269_0.rtQuads.forward)):Raycast(var_269_2)

	if var_269_3 then
		local var_269_5 = var_269_2:GetPoint(var_269_4)
		local var_269_6 = var_269_0.rtQuads:InverseTransformPoint(var_269_5)
		local var_269_7 = var_269_1.theme:X2Column(var_269_6.x)

		return var_269_1.theme:Y2Row(var_269_6.y), var_269_7
	end
end

function var_0_0.BuildCutInAnim(arg_270_0, arg_270_1, arg_270_2)
	arg_270_0.tfAnim = arg_270_0.rtPanelList:Find(arg_270_1 .. "(Clone)")

	local var_270_0 = {}

	if not arg_270_0.tfAnim then
		table.insert(var_270_0, function(arg_271_0)
			arg_270_0:downloadWorldResList({
				"ui/" .. arg_270_1
			}, arg_271_0)
		end)
		table.insert(var_270_0, function(arg_272_0)
			LoadAnyAsync("ui/" .. arg_270_1, "", typeof(GameObject), function(arg_273_0)
				arg_273_0:SetActive(false)

				arg_270_0.tfAnim = tf(arg_273_0)

				arg_270_0.tfAnim:SetParent(arg_270_0.rtPanelList, false)

				return arg_272_0()
			end)
		end)
	end

	table.insert(var_270_0, function(arg_274_0)
		arg_270_0.inCutIn = true

		arg_270_0.tfAnim:GetComponent("DftAniEvent"):SetEndEvent(function(arg_275_0)
			if not IsNil(arg_270_0.tfAnim) then
				arg_270_0.inCutIn = false

				arg_270_0:UnOverlayPanel(arg_270_0.tfAnim, arg_270_0.rtPanelList)
				setActive(arg_270_0.tfAnim, false)

				return arg_274_0()
			end
		end)
		arg_270_0:OverlayPanel(arg_270_0.tfAnim)
		setActive(arg_270_0.tfAnim, true)
	end)
	seriesAsync(var_270_0, function()
		return existCall(arg_270_2)
	end)
end

function var_0_0.PlaySound(arg_277_0, arg_277_1, arg_277_2)
	if arg_277_0.cueName then
		pg.CriMgr.GetInstance():StopSE_V3()

		arg_277_0.cueName = nil
	end

	pg.CriMgr.GetInstance():PlaySE_V3(arg_277_1, function()
		arg_277_0.cueName = nil
	end)

	return existCall(arg_277_2)
end

function var_0_0.ChangeTopRaycasts(arg_279_0, arg_279_1)
	GetOrAddComponent(arg_279_0.rtTop, typeof(CanvasGroup)).blocksRaycasts = tobool(arg_279_1)
end

function var_0_0.DoTopBlock(arg_280_0, arg_280_1)
	arg_280_0:ChangeTopRaycasts(false)

	return function(...)
		arg_280_0:ChangeTopRaycasts(true)

		return existCall(arg_280_1, ...)
	end
end

function var_0_0.SetMoveQueue(arg_282_0, arg_282_1)
	arg_282_0:ReContinueMoveQueue()

	arg_282_0.moveQueue = arg_282_1
end

function var_0_0.ClearMoveQueue(arg_283_0)
	arg_283_0:DisplayMoveStopClick(false)

	arg_283_0.moveQueueInteractive = true

	if #arg_283_0.moveQueue > 0 then
		arg_283_0.moveQueue = {}
	end

	arg_283_0:ShowFleetMoveTurn(false)
end

function var_0_0.DoQueueMove(arg_284_0, arg_284_1)
	assert(#arg_284_0.moveQueue > 0, "without move queue")
	arg_284_0:DisplayMoveStopClick(true)

	local var_284_0 = nowWorld():GetActiveMap()
	local var_284_1 = _.detect(arg_284_0.moveQueue, function(arg_285_0)
		return arg_285_0.stay
	end)

	if #arg_284_0.moveQueue == 1 and var_284_0:IsSign(var_284_1.row, var_284_1.column) then
		arg_284_0:ClearMoveQueue()

		local var_284_2 = var_284_0:GetCell(var_284_1.row, var_284_1.column)

		arg_284_0:Op("OpTriggerSign", arg_284_1, var_284_2:GetEventAttachment(), function()
			arg_284_0:Op("OpInteractive")
		end)
	else
		arg_284_0:ReContinueMoveQueue()
		arg_284_0:ShowFleetMoveTurn(true)
		arg_284_0:Op("OpReqMoveFleet", arg_284_1, var_284_1.row, var_284_1.column)
	end
end

function var_0_0.CheckMoveQueue(arg_287_0, arg_287_1)
	if #arg_287_0.moveQueue < #arg_287_1 or #arg_287_1 == 0 then
		arg_287_0:ClearMoveQueue()
	else
		local var_287_0 = arg_287_1[#arg_287_1]

		if arg_287_0.moveQueue[#arg_287_1].row ~= var_287_0.row or arg_287_0.moveQueue[#arg_287_1].column ~= var_287_0.column then
			arg_287_0:ClearMoveQueue()
		else
			for iter_287_0 = 1, #arg_287_1 do
				table.remove(arg_287_0.moveQueue, 1)
			end

			if #arg_287_0.moveQueue == 0 then
				arg_287_0:ResetLostMoveQueueCount()

				arg_287_0.moveQueueInteractive = true
			end
		end
	end
end

function var_0_0.InteractiveMoveQueue(arg_288_0)
	if arg_288_0.moveQueueInteractive then
		arg_288_0:ClearMoveQueue()
	else
		arg_288_0:DisplayMoveStopClick(false)

		arg_288_0.moveQueueInteractive = true
	end
end

function var_0_0.ReContinueMoveQueue(arg_289_0)
	arg_289_0.moveQueueInteractive = false
end

function var_0_0.CheckLostMoveQueueCount(arg_290_0)
	arg_290_0.lostMoveQueueCount = defaultValue(arg_290_0.lostMoveQueueCount, 0) + 1

	return arg_290_0.lostMoveQueueCount > WorldConst.AutoFightLoopCountLimit
end

function var_0_0.ResetLostMoveQueueCount(arg_291_0, arg_291_1)
	if arg_291_1 then
		arg_291_0.inLoopAutoFight = true
	end

	arg_291_0.lostMoveQueueCount = 0
end

function var_0_0.DisplayMoveStopClick(arg_292_0, arg_292_1)
	setActive(arg_292_0.rtClickStop, arg_292_1)

	if arg_292_1 then
		local var_292_0 = nowWorld().isAutoFight

		setActive(arg_292_0.rtClickStop:Find("long_move"), not var_292_0)
		setActive(arg_292_0.rtClickStop:Find("auto_fight"), var_292_0)
	end
end

function var_0_0.ShowFleetMoveTurn(arg_293_0, arg_293_1)
	if arg_293_0.wsMap then
		if arg_293_1 then
			arg_293_0.wsMap:GetFleet():PlusMoveTurn()
		else
			arg_293_0.wsMap:GetFleet():ClearMoveTurn()
		end
	end
end

function var_0_0.GetAllPessingAward(arg_294_0, arg_294_1)
	local var_294_0 = nowWorld()
	local var_294_1 = var_294_0:GetAtlas()
	local var_294_2 = {}

	for iter_294_0, iter_294_1 in pairs(var_294_0.pressingAwardDic) do
		if iter_294_1.flag then
			var_294_0:FlagMapPressingAward(iter_294_0)
			var_294_1:MarkMapTransport(iter_294_0)

			local var_294_3 = pg.world_event_complete[iter_294_1.id].event_reward_slgbuff

			if #var_294_3 > 0 then
				var_294_2[var_294_3[1]] = defaultValue(var_294_2[var_294_3[1]], 0) + var_294_3[2]
			end
		end
	end

	local var_294_4 = var_294_0:GetActiveMap()

	if not var_294_4.visionFlag and var_294_0:IsMapVisioned(var_294_4.id) then
		var_294_4:UpdateVisionFlag(true)
	end

	if arg_294_0.wsAtlas then
		arg_294_0.wsAtlas:OnUpdatePressingAward()
	end

	local var_294_5 = {}

	for iter_294_2, iter_294_3 in pairs(var_294_2) do
		table.insert(var_294_5, function(arg_295_0)
			local var_295_0 = {
				id = iter_294_2,
				floor = iter_294_3,
				before = var_294_0:GetGlobalBuff(iter_294_2):GetFloor()
			}

			arg_294_0:ShowSubView("GlobalBuff", {
				var_295_0,
				arg_295_0
			})
		end)
		table.insert(var_294_5, function(arg_296_0)
			var_294_0:AddGlobalBuff(iter_294_2, iter_294_3)
			arg_296_0()
		end)
	end

	seriesAsync(var_294_5, function()
		return existCall(arg_294_1)
	end)
end

function var_0_0.GetDelegatedAwards(arg_298_0, arg_298_1, arg_298_2, arg_298_3, arg_298_4)
	local var_298_0 = nowWorld()
	local var_298_1 = var_298_0:GetAtlas()
	local var_298_2 = {}

	for iter_298_0, iter_298_1 in ipairs(arg_298_1) do
		local var_298_3 = var_298_0.pressingAwardDic[iter_298_1]

		if var_298_3.flag then
			var_298_0:FlagMapPressingAward(iter_298_1)
			var_298_1:MarkMapTransport(iter_298_1)

			local var_298_4 = pg.world_event_complete[var_298_3.id].event_reward_slgbuff

			if #var_298_4 > 0 then
				var_298_2[var_298_4[1]] = defaultValue(var_298_2[var_298_4[1]], 0) + var_298_4[2]
			end
		end
	end

	if arg_298_0.wsAtlas then
		arg_298_0.wsAtlas:OnUpdatePressingAward()
	end

	local var_298_5 = {}
	local var_298_6 = {}

	for iter_298_2, iter_298_3 in pairs(var_298_2) do
		table.insert(var_298_5, function(arg_299_0)
			local var_299_0 = {
				id = iter_298_2,
				floor = iter_298_3,
				before = var_298_0:GetGlobalBuff(iter_298_2):GetFloor()
			}

			table.insert(var_298_6, var_299_0)
			arg_298_0:ShowSubView("GlobalBuff", {
				var_299_0,
				arg_299_0
			})
		end)
		table.insert(var_298_5, function(arg_300_0)
			var_298_0:AddGlobalBuff(iter_298_2, iter_298_3)
			arg_300_0()
		end)
	end

	if #arg_298_2 > 0 then
		table.insert(var_298_5, function(arg_301_0)
			arg_298_0:Op("OpOpenLayer", Context.New({
				viewComponent = WorldChapterAutoRewardLayer,
				mediator = WorldChapterAutoRewardMediator,
				data = {
					awards = arg_298_2,
					buffInfos = var_298_6,
					proficiency = arg_298_3,
					onClose = arg_301_0
				}
			}))
		end)
	end

	seriesAsync(var_298_5, arg_298_4)
end

function var_0_0.CheckGuideSLG(arg_302_0, arg_302_1, arg_302_2)
	local var_302_0 = nowWorld()
	local var_302_1 = {}

	table.insert(var_302_1, {
		"WorldG007",
		function()
			local var_303_0 = arg_302_1:GetPort()

			if var_303_0 and not var_303_0:IsTempPort() then
				local var_303_1 = arg_302_1:GetFleet()

				return not arg_302_1:GetCell(var_303_1.row, var_303_1.column):ExistEnemy()
			end
		end
	})
	table.insert(var_302_1, {
		"WorldG111",
		function()
			return arg_302_1:canExit()
		end
	})
	table.insert(var_302_1, {
		"WorldG112",
		function()
			local var_305_0 = var_302_0:GetActiveEntrance()

			return var_305_0.becomeSairen and var_305_0:GetSairenMapId() == arg_302_1.id
		end
	})
	table.insert(var_302_1, {
		"WorldG124",
		function()
			return var_302_0:IsSystemOpen(WorldConst.SystemOrderSubmarine) and arg_302_1:GetConfig("instruction_available")[1] ~= 0 and var_302_0:CanCallSubmarineSupport()
		end
	})
	table.insert(var_302_1, {
		"WorldG162",
		function()
			return _.any(arg_302_1:GetNormalFleets(), function(arg_308_0)
				return _.any(arg_308_0:GetShips(true), function(arg_309_0)
					return arg_309_0:IsBroken()
				end)
			end)
		end
	})
	table.insert(var_302_1, {
		"WorldG163",
		function()
			local var_310_0 = var_302_0:GetTaskProxy():getDoingTaskVOs()

			return underscore.any(var_310_0, function(arg_311_0)
				return not arg_311_0:IsAutoSubmit() and arg_311_0:isFinished()
			end)
		end
	})
	table.insert(var_302_1, {
		"WorldG164",
		function()
			return arg_302_1:CheckFleetSalvage(true)
		end
	})
	table.insert(var_302_1, {
		"WorldG181",
		function()
			return var_302_0:GetInventoryProxy():GetItemCount(102) > 0
		end
	})
	table.insert(var_302_1, {
		"WorldG191",
		function()
			return WorldBossConst.CanUnlockCurrBoss() and nowWorld():IsSystemOpen(WorldConst.SystemWorldBoss)
		end
	})

	local var_302_2 = _.filter(arg_302_1:FindAttachments(WorldMapAttachment.TypeEvent), function(arg_315_0)
		return arg_315_0:IsAlive()
	end)

	for iter_302_0, iter_302_1 in ipairs(pg.gameset.world_guide_event.description) do
		table.insert(var_302_1, {
			iter_302_1[2],
			function()
				return _.any(var_302_2, function(arg_317_0)
					return arg_317_0.id == iter_302_1[1]
				end)
			end
		})
	end

	local var_302_3 = pg.NewStoryMgr.GetInstance()

	for iter_302_2, iter_302_3 in ipairs(var_302_1) do
		if not var_302_3:IsPlayed(iter_302_3[1]) and iter_302_3[2]() then
			WorldGuider.GetInstance():PlayGuide(iter_302_3[1])

			return true
		end
	end

	return false
end

function var_0_0.CheckEventForMsg(arg_318_0, arg_318_1)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(arg_318_0.player.level, "EventMediator") and getProxy(EventProxy).eventForMsg
end

function var_0_0.OpenPortLayer(arg_319_0, arg_319_1)
	arg_319_0:Op("OpOpenLayer", Context.New({
		mediator = WorldPortMediator,
		viewComponent = WorldPortLayer,
		data = arg_319_1
	}))
end

function var_0_0.ShowTransportMarkOverview(arg_320_0, arg_320_1, arg_320_2)
	if nowWorld():GetActiveMap():CheckFleetSalvage(true) then
		arg_320_0:Op("OpShowMarkOverview", arg_320_1, function()
			pg.NewStoryMgr.GetInstance():Play(pg.gameset.world_catsearch_special.description[1], arg_320_2, true)
		end)
	else
		arg_320_0:Op("OpShowMarkOverview", arg_320_1, arg_320_2)
	end
end

function var_0_0.UpdateAutoFightDisplay(arg_322_0)
	arg_322_0:ClearMoveQueue()

	local var_322_0 = nowWorld().isAutoFight

	if arg_322_0.wsMapRight then
		setActive(arg_322_0.wsMapRight.toggleAutoFight:Find("off"), not var_322_0)
		setActive(arg_322_0.wsMapRight.toggleAutoFight:Find("on"), var_322_0)
		setActive(arg_322_0.wsMapRight.toggleSkipPrecombat, not var_322_0)
		triggerToggle(arg_322_0.wsMapRight.toggleSkipPrecombat, PlayerPrefs.GetInt("world_skip_precombat", 0) == 1)
	end
end

function var_0_0.UpdateAutoSwitchDisplay(arg_323_0)
	local var_323_0 = nowWorld().isAutoSwitch

	if arg_323_0.wsMapRight then
		setActive(arg_323_0.wsMapRight.toggleAutoSwitch:Find("off"), not var_323_0)
		setActive(arg_323_0.wsMapRight.toggleAutoSwitch:Find("on"), var_323_0)
	end
end

function var_0_0.GuideShowScannerEvent(arg_324_0, arg_324_1)
	assert(arg_324_0.svScannerPanel:isShowing(), "scanner mode is closed")

	local var_324_0 = arg_324_0.wsMap.map:FindAttachments(WorldMapAttachment.TypeEvent, arg_324_1)

	assert(#var_324_0 == 1, "event number error: " .. #var_324_0)

	local var_324_1, var_324_2 = arg_324_0:CheckScannerEnable(var_324_0[1].row, var_324_0[1].column)

	assert(var_324_1, "without scanner attachment")
	arg_324_0.svScannerPanel:ActionInvoke("DisplayWindow", var_324_1, var_324_2)
end

function var_0_0.DisplayAwards(arg_325_0, arg_325_1, arg_325_2, arg_325_3)
	local var_325_0 = {}
	local var_325_1 = {}

	for iter_325_0, iter_325_1 in ipairs(arg_325_1) do
		if iter_325_1.type == DROP_TYPE_WORLD_COLLECTION then
			table.insert(var_325_1, iter_325_1)
		else
			table.insert(var_325_0, iter_325_1)
		end
	end

	seriesAsync({
		function(arg_326_0)
			if #var_325_0 == 0 then
				return arg_326_0()
			end

			arg_325_2.items = var_325_0
			arg_325_2.removeFunc = arg_326_0

			arg_325_0:emit(BaseUI.ON_WORLD_ACHIEVE, arg_325_2)
		end,
		function(arg_327_0)
			local var_327_0 = var_325_1[1]

			if not var_327_0 then
				arg_327_0()

				return
			end

			assert(WorldCollectionProxy.GetCollectionType(var_327_0.id) == WorldCollectionProxy.WorldCollectionType.FILE, string.format("collection drop type error#%d", var_327_0.id))
			arg_325_0:emit(WorldMediator.OnOpenLayer, Context.New({
				mediator = WorldMediaCollectionFilePreviewMediator,
				viewComponent = WorldMediaCollectionFilePreviewLayer,
				data = {
					collectionId = var_327_0.id
				},
				onRemoved = arg_327_0
			}))
		end
	}, arg_325_3)
end

function var_0_0.DisplayPhaseAction(arg_328_0, arg_328_1)
	local var_328_0 = {}

	while #arg_328_1 > 0 do
		local var_328_1 = nowWorld()
		local var_328_2 = table.remove(arg_328_1, 1)

		table.insert(var_328_0, function(arg_329_0)
			if var_328_2.anim then
				arg_328_0:BuildCutInAnim(var_328_2.anim, arg_329_0)
			elseif var_328_2.story then
				if var_328_1.isAutoFight then
					arg_329_0()
				else
					pg.NewStoryMgr.GetInstance():Play(var_328_2.story, arg_329_0, true)
				end
			elseif var_328_2.drops then
				if var_328_1.isAutoFight then
					var_328_1:AddAutoInfo("drops", var_328_2.drops)
					arg_329_0()
				else
					arg_328_0:DisplayAwards(var_328_2.drops, {}, arg_329_0)
				end
			end
		end)
	end

	seriesAsync(var_328_0, function()
		arg_328_0:Op("OpInteractive")
	end)
end

function var_0_0.StartAutoSwitch(arg_331_0)
	local var_331_0 = nowWorld()
	local var_331_1 = var_331_0:GetActiveEntrance()
	local var_331_2 = var_331_0:GetActiveMap()

	if PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_SAFE and PlayerPrefs.GetString("auto_switch_difficult_safe", "only") == "only" and World.ReplacementMapType(var_331_1, var_331_2) ~= "complete_chapter" then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip3"))

		return
	elseif PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_TREASURE and not var_331_0:GetGobalFlag("treasure_flag") then
		pg.TipsMgr.GetInstance():ShowTips("without auto switch flag")

		return
	end

	arg_331_0:QueryTransport(function(arg_332_0)
		if not arg_332_0 then
			if PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_TREASURE and World.ReplacementMapType(var_331_1, var_331_2) == "teasure_chapter" then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip5"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip4"))
			end
		else
			getProxy(MetaCharacterProxy):setMetaTacticsInfoOnStart()
			PlayerPrefs.SetInt("world_skip_precombat", 1)
			PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
			arg_331_0:Op("OpAutoSwitchMap")
		end
	end)
end

function var_0_0.MoveAndOpenLayer(arg_333_0, arg_333_1)
	local var_333_0 = {}

	table.insert(var_333_0, function(arg_334_0)
		arg_333_0:Op("OpSetInMap", arg_333_1.inMap, arg_334_0)
	end)
	seriesAsync(var_333_0, function()
		arg_333_0:Op("OpOpenLayer", arg_333_1.context)
	end)
end

function var_0_0.GetDepth(arg_336_0)
	return #arg_336_0.wsCommands
end

function var_0_0.GetCommand(arg_337_0, arg_337_1)
	return arg_337_0.wsCommands[arg_337_1 or arg_337_0:GetDepth()]
end

function var_0_0.Op(arg_338_0, arg_338_1, ...)
	arg_338_0:GetCommand():Op(arg_338_1, ...)
end

function var_0_0.OpRaw(arg_339_0, arg_339_1, ...)
	arg_339_0:GetCommand():OpRaw(arg_339_1, ...)
end

function var_0_0.OpOpen(arg_340_0)
	local var_340_0 = arg_340_0:GetDepth()

	WorldConst.Print("open operation stack: " .. var_340_0 + 1)
	table.insert(arg_340_0.wsCommands, WSCommand.New(var_340_0 + 1))
end

function var_0_0.OpClose(arg_341_0)
	local var_341_0 = arg_341_0:GetDepth()

	assert(var_341_0 > 0)
	WorldConst.Print("close operation stack: " .. var_341_0)
	arg_341_0.wsCommands[var_341_0]:Dispose()
	table.remove(arg_341_0.wsCommands, var_341_0)
end

function var_0_0.OpClear(arg_342_0)
	for iter_342_0, iter_342_1 in ipairs(arg_342_0.wsCommands) do
		iter_342_1:OpClear()
	end
end

function var_0_0.OpDispose(arg_343_0)
	for iter_343_0, iter_343_1 in ipairs(arg_343_0.wsCommands) do
		iter_343_1:Dispose()
	end

	arg_343_0.wsCommands = nil
end

function var_0_0.NewMapOp(arg_344_0, arg_344_1)
	local var_344_0 = WBank:Fetch(WorldMapOp)

	var_344_0.depth = arg_344_0:GetDepth()

	for iter_344_0, iter_344_1 in pairs(arg_344_1) do
		var_344_0[iter_344_0] = iter_344_1
	end

	return var_344_0
end

function var_0_0.RegistMapOp(arg_345_0, arg_345_1)
	assert(arg_345_1, "mapOp can not be nil.")
	assert(not table.contains(arg_345_0.mapOps, arg_345_1), "repeated registered mapOp.")
	table.insert(arg_345_0.mapOps, arg_345_1)
	arg_345_1:AddCallbackWhenApplied(function()
		for iter_346_0 = #arg_345_0.mapOps, 1, -1 do
			if arg_345_0.mapOps[iter_346_0] == arg_345_1 then
				table.remove(arg_345_0.mapOps, iter_346_0)
			end
		end
	end)
end

function var_0_0.VerifyMapOp(arg_347_0)
	for iter_347_0 = #arg_347_0.mapOps, 1, -1 do
		local var_347_0 = table.remove(arg_347_0.mapOps, iter_347_0)

		if not var_347_0.applied then
			var_347_0:Apply()
		end
	end

	arg_347_0:OpClear()
end

function var_0_0.GetCompassGridPos(arg_348_0, arg_348_1, arg_348_2, arg_348_3)
	WorldGuider.GetInstance():SetTempGridPos(arg_348_0.wsMapRight.wsCompass:GetMarkPosition(arg_348_1, arg_348_2), arg_348_3)
end

function var_0_0.GetEntranceTrackMark(arg_349_0, arg_349_1, arg_349_2)
	WorldGuider.GetInstance():SetTempGridPos(arg_349_0.wsMapRight.wsCompass:GetEntranceTrackMark(arg_349_1), arg_349_2)
end

function var_0_0.GetSlgTilePos(arg_350_0, arg_350_1, arg_350_2, arg_350_3)
	WorldGuider.GetInstance():SetTempGridPos2(arg_350_0.wsMap:GetCell(arg_350_1, arg_350_2):GetWorldPos(), arg_350_3)
end

function var_0_0.GetScannerPos(arg_351_0, arg_351_1)
	local var_351_0 = arg_351_0.svScannerPanel.rtPanel.transform
	local var_351_1 = arg_351_0.svScannerPanel.rtWindow.transform
	local var_351_2 = Vector3.New(var_351_1.localPosition.x + var_351_1.rect.width * (0.5 - var_351_1.pivot.x), var_351_1.localPosition.y + var_351_1.rect.height * (0.5 - var_351_1.pivot.y), 0)
	local var_351_3 = var_351_0:TransformPoint(var_351_2)

	WorldGuider.GetInstance():SetTempGridPos(var_351_3, arg_351_1)
end

function var_0_0.GuideSelectModelMap(arg_352_0, arg_352_1)
	local var_352_0 = nowWorld():GetEntrance(arg_352_1)

	assert(arg_352_0.wsAtlas, "didn't enter the world map mode")
	arg_352_0:ClickAtlas(var_352_0)
end

return var_0_0
