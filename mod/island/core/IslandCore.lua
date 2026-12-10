local var_0_0 = class("IslandCore", import("..IslandDispatcher"))

var_0_0.STATE_LOAD = 1
var_0_0.STATE_INIT = 2
var_0_0.STATE_INIT_FINISH = 3
var_0_0.STATE_DISPOSE = 4

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.super.Ctor(arg_1_0)

	arg_1_0.poolMgr = arg_1_1

	local var_1_0, var_1_1 = arg_1_0:GetViewAndController(arg_1_2, arg_1_3)

	arg_1_0.view = var_1_0
	arg_1_0.controller = var_1_1
	arg_1_0.sceneLoader = arg_1_0:GetSceneLoader()

	arg_1_0:UpdateState(var_0_0.STATE_LOAD)

	local var_1_2, var_1_3, var_1_4 = IslandDataConvertor.Island2SceneName(arg_1_2)

	arg_1_0.view:SetBgm(var_1_4)
	arg_1_0.sceneLoader:Load(var_1_2, var_1_3, {
		function(arg_2_0)
			arg_1_0:SetUp(arg_2_0)
		end,
		function(arg_3_0)
			onNextTick(arg_3_0)
		end,
		function(arg_4_0)
			arg_1_0:Init(arg_4_0)
		end,
		function(arg_5_0)
			arg_1_0:UpdateState(var_0_0.STATE_INIT_FINISH)
			arg_5_0()
		end
	})

	arg_1_0.enterTime = pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.GetLoader(arg_6_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("island", AutoLoader)
end

function var_0_0.GetSceneLoader(arg_7_0)
	return IslandSceneLoader.New()
end

function var_0_0.GetPoolMgr(arg_8_0)
	return arg_8_0.poolMgr
end

function var_0_0.UpdateState(arg_9_0, arg_9_1)
	arg_9_0.state = arg_9_1

	arg_9_0.view:OnCoreStateChanged(arg_9_1)
	arg_9_0.controller:OnCoreStateChanged(arg_9_1)
	pg.m02:sendNotification(GAME.ISLAND_CORE_STATE_CHANGED, arg_9_1)
end

function var_0_0.SetUp(arg_10_0, arg_10_1)
	arg_10_0:UpdateState(var_0_0.STATE_INIT)
	arg_10_0.view:SetUp()
	arg_10_0.controller:SetUp()

	if not arg_10_0.handle then
		arg_10_0.handle = UpdateBeat:CreateListener(arg_10_0.Update, arg_10_0)
	end

	UpdateBeat:AddListener(arg_10_0.handle)

	if not arg_10_0.lateUpdateluHandle then
		arg_10_0.lateUpdateluHandle = LateUpdateBeat:CreateListener(arg_10_0.LateUpdate, arg_10_0)

		LateUpdateBeat:AddListener(arg_10_0.lateUpdateluHandle)
	end

	arg_10_0.callback = arg_10_1

	arg_10_0:OnInit()
end

function var_0_0.Init(arg_11_0, arg_11_1)
	arg_11_0.view:Enter()

	arg_11_0.initCallback = arg_11_1
end

function var_0_0.GetMapId(arg_12_0)
	return arg_12_0:GetController():GetMapID()
end

function var_0_0.IsInit(arg_13_0)
	return arg_13_0.state == var_0_0.STATE_INIT or arg_13_0.state == var_0_0.STATE_INIT_FINISH
end

function var_0_0.Update(arg_14_0)
	if not arg_14_0:IsInit() then
		return
	end

	arg_14_0.controller:Update()
	arg_14_0.view:Update()

	if arg_14_0.callback and arg_14_0.view:IsLoaded() then
		arg_14_0.callback()

		arg_14_0.callback = nil
	end

	if arg_14_0.initCallback and arg_14_0.view:IsInit() then
		arg_14_0.initCallback()

		arg_14_0.initCallback = nil
	end
end

function var_0_0.LateUpdate(arg_15_0)
	if not arg_15_0:IsInit() then
		return
	end

	arg_15_0.controller:LateUpdate()
	arg_15_0.view:LateUpdate()
end

function var_0_0.GetView(arg_16_0)
	return arg_16_0.view
end

function var_0_0.GetController(arg_17_0)
	return arg_17_0.controller
end

function var_0_0.Link(arg_18_0, arg_18_1, ...)
	arg_18_0:GetController():NotifiyCore(arg_18_1, ...)
end

function var_0_0.Dispose(arg_19_0, arg_19_1)
	local var_19_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_19_0.enterTime

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildMapExit(arg_19_0.controller.mapId, var_19_0))
	arg_19_0:UpdateState(var_0_0.STATE_DISPOSE)

	if arg_19_0.handle then
		UpdateBeat:RemoveListener(arg_19_0.handle)
	end

	if arg_19_0.lateUpdateluHandle then
		LateUpdateBeat:RemoveListener(arg_19_0.lateUpdateluHandle)
	end

	if IslandCameraMgr.instance and IslandCameraMgr.instance.gameObject then
		setActive(IslandCameraMgr.instance.gameObject, false)
	end

	if arg_19_0.view then
		arg_19_0.view:Dispose()

		arg_19_0.view = nil
	end

	if arg_19_0.controller then
		arg_19_0.controller:Dispose()

		arg_19_0.controller = nil
	end

	if arg_19_0.sceneLoader then
		arg_19_0.sceneLoader:Dispose(arg_19_1)

		arg_19_0.sceneLoader = nil
	end
end

function var_0_0.OnInit(arg_20_0)
	return
end

function var_0_0.GetViewAndController(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0
	local var_21_1
	local var_21_2 = arg_21_1:GetMapId()
	local var_21_3 = pg.island_map[var_21_2]

	if var_21_2 == IslandConst.AGORA_MAP_ID then
		var_21_1 = AgoraController.New(arg_21_0, arg_21_1)

		local var_21_4 = var_21_1:GetAgora()

		var_21_0 = AgoraView.New(arg_21_0, var_21_4, arg_21_2)
	elseif var_21_2 == IslandConst.CheaterTavernMapId then
		var_21_1 = CheaterTavernController.New(arg_21_0, arg_21_1)
		var_21_0 = IslandCheaterTavernGameView.New(arg_21_0, arg_21_2)
	elseif var_21_3.minigame_id > 0 then
		var_21_0 = IslandSeekGameView.New(arg_21_0, arg_21_2)
		var_21_1 = IslandController.New(arg_21_0, arg_21_1)
	else
		var_21_1 = IslandController.New(arg_21_0, arg_21_1)
		var_21_0 = IslandView.New(arg_21_0, arg_21_2)
	end

	return var_21_0, var_21_1
end

return var_0_0
