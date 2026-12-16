local var_0_0 = class("RefluxSummaryView", import("..base.BaseSubView"))

var_0_0.TYPE = {
	RE_MAP = 2,
	PERMANENT = 3,
	LIMIT_TIME = 1
}

function var_0_0.BuildActivityTaskIndex(arg_1_0)
	local var_1_0 = {}
	local var_1_1 = getProxy(ActivityTaskProxy)

	for iter_1_0, iter_1_1 in ipairs(getProxy(ActivityProxy):GetTaskActivities()) do
		for iter_1_2, iter_1_3 in ipairs(var_1_1:getTaskVOsByActId(iter_1_1.id)) do
			if not var_1_0[iter_1_3.id] or iter_1_3:isOver() then
				var_1_0[iter_1_3.id] = iter_1_3
			end
		end
	end

	return var_1_0
end

function var_0_0.GetGuideTaskDrops(arg_2_0, arg_2_1, arg_2_2)
	local var_2_0 = {}

	if type(arg_2_1) == "number" then
		arg_2_1 = {
			arg_2_1
		}
	elseif type(arg_2_1) ~= "table" then
		return var_2_0
	end

	arg_2_2 = arg_2_2 or {}

	local var_2_1 = getProxy(TaskProxy)

	for iter_2_0, iter_2_1 in ipairs(arg_2_1) do
		local var_2_2 = var_2_1:getTaskVO(iter_2_1)
		local var_2_3

		if var_2_2 then
			var_2_3 = var_2_2:isReceive()
		else
			arg_2_2.activityTasks = arg_2_2.activityTasks or arg_2_0:BuildActivityTaskIndex()
			var_2_2 = arg_2_2.activityTasks[iter_2_1]
			var_2_3 = var_2_2 and var_2_2:isOver()
		end

		if var_2_2 then
			for iter_2_2, iter_2_3 in ipairs(var_2_2:getConfig("award_display")) do
				local var_2_4 = Drop.Create(iter_2_3)
				local var_2_5 = var_0_0.IsEquipmentSkinBox(var_2_4) and var_0_0.GetEquipmentSkinDrops(var_2_4) or {
					var_2_4
				}

				for iter_2_4, iter_2_5 in ipairs(var_2_5) do
					iter_2_5.got = var_2_3

					table.insert(var_2_0, iter_2_5)
				end
			end
		end
	end

	return var_2_0
end

function var_0_0.getUIName(arg_3_0)
	return "RefluxSummaryUI"
end

function var_0_0.getResource(arg_4_0)
	local var_4_0 = {}

	local function var_4_1(arg_5_0)
		if not noEmptyStr(arg_5_0) then
			return
		end

		local var_5_0 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ActivityBanner, arg_5_0)

		table.insert(var_4_0, var_5_0)

		if HXSet.isHx() then
			table.insert(var_4_0, var_5_0 .. "_hx")
		end
	end

	local function var_4_2(arg_6_0)
		local var_6_0 = pg.activity_banner[arg_6_0]

		if not var_6_0 then
			return
		end

		local var_6_1 = var_6_0.pic

		if HXSet.isHx() and checkABExist(var_6_1 .. "_hx") then
			var_6_1 = var_6_1 .. "_hx"
		end

		table.insert(var_4_0, "MainUIBanner/" .. var_6_1)
	end

	local function var_4_3(arg_7_0, arg_7_1)
		local var_7_0 = Drop.New({
			type = arg_7_0,
			id = arg_7_1
		}):getIcon()

		if noEmptyStr(var_7_0) then
			table.insert(var_4_0, var_7_0)
		end
	end

	local function var_4_4(arg_8_0, arg_8_1)
		if arg_8_0 ~= DROP_TYPE_SHIP then
			return
		end

		local var_8_0 = Ship.getPaintingName(arg_8_1)

		table.insertto(var_4_0, ResPathSupport.GetPaintingSquareIconListByPaintingName(var_8_0))
	end

	local function var_4_5(arg_9_0, arg_9_1)
		var_4_3(arg_9_0, arg_9_1)
		var_4_4(arg_9_0, arg_9_1)
	end

	for iter_4_0, iter_4_1 in ipairs(pg.re_map_template.all) do
		local var_4_6 = pg.re_map_template[iter_4_1]

		var_4_1(var_4_6.bg)

		for iter_4_2, iter_4_3 in ipairs(var_4_6.drop_display or {}) do
			if iter_4_3[1] then
				var_4_5(iter_4_3[1][1], iter_4_3[1][2])
			end
		end

		for iter_4_4, iter_4_5 in ipairs(var_4_6.drop_display_sp or {}) do
			if iter_4_5[1] then
				var_4_5(iter_4_5[1][1], iter_4_5[1][2])
			end
		end

		local var_4_7 = BossRushChapterRemasterHelper.ChapterAwardInfo(var_4_6.id)

		if var_4_7 then
			var_4_5(var_4_7[2][2], var_4_7[2][3])
		end
	end

	local var_4_8 = {}

	for iter_4_6, iter_4_7 in ipairs(pg.activity_guidepage.all) do
		local var_4_9 = pg.activity_guidepage[iter_4_7]

		if arg_4_0:IsValidAct(var_4_9.active_teamplate_id) then
			var_4_2(var_4_9.banner)

			if type(var_4_9.extra_reward) == "table" then
				for iter_4_8, iter_4_9 in ipairs(var_4_9.extra_reward or {}) do
					var_4_5(iter_4_9[1], iter_4_9[2])
				end
			end

			local var_4_10 = var_4_9.re_activity_id

			if var_4_10 ~= 0 then
				local var_4_11 = pg.activity_limit_item_guide_re
				local var_4_12 = var_4_11.get_id_list_by_activity[var_4_10]

				if var_4_12 and type(var_4_12) == "table" then
					for iter_4_10, iter_4_11 in ipairs(var_4_12) do
						local var_4_13 = var_4_11[iter_4_11]
						local var_4_14 = ActivityRemasterAward.GetDropStatic(var_4_13.id)

						var_4_5(var_4_14.type, var_4_14.id)
					end
				end
			else
				local var_4_15 = var_4_9.active_teamplate_id
				local var_4_16 = pg.activity_limit_item_guide
				local var_4_17 = var_4_16.get_id_list_by_activity[var_4_15]

				if var_4_17 and type(var_4_17) == "table" then
					for iter_4_12, iter_4_13 in ipairs(var_4_17) do
						local var_4_18 = var_4_16[iter_4_13]

						var_4_5(var_4_18.type, var_4_18.drop_id)
					end
				end
			end

			for iter_4_14, iter_4_15 in ipairs(arg_4_0:GetGuideTaskDrops(var_4_9.task_reward, var_4_8)) do
				var_4_5(iter_4_15.type, iter_4_15.id)
			end
		end
	end

	local var_4_19 = getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)

	for iter_4_16, iter_4_17 in ipairs(var_4_19) do
		local var_4_20 = pg.activity_task_permanent[iter_4_17]

		var_4_1(var_4_20.banner_route)

		for iter_4_18, iter_4_19 in ipairs(var_4_20.drop_display or {}) do
			var_4_5(iter_4_19[1], iter_4_19[2])
		end
	end

	return ResPathSupport.UniqueLuaArr(table.insertto(var_4_0, var_0_0.super.getResource(arg_4_0)))
end

function var_0_0.OnLoaded(arg_10_0)
	arg_10_0.leftScrollRect = arg_10_0.uiLeftView:GetComponent("LScrollRect")

	function arg_10_0.leftScrollRect.onInitItem(arg_11_0)
		arg_10_0:InitLeftTpl(arg_11_0)
	end

	function arg_10_0.leftScrollRect.onUpdateItem(arg_12_0, arg_12_1)
		arg_10_0:UpdateLeftTpl(arg_12_0, arg_12_1)
	end

	arg_10_0.leftCards = {}
	arg_10_0.rightScrollRect = arg_10_0.uiRightView:GetComponent("LScrollRect")

	function arg_10_0.rightScrollRect.onInitItem(arg_13_0)
		arg_10_0:InitRightTpl(arg_13_0)
	end

	function arg_10_0.rightScrollRect.onUpdateItem(arg_14_0, arg_14_1)
		arg_10_0:UpdateRightTpl(arg_14_0, arg_14_1)
	end

	arg_10_0.rightCards = {}
end

function var_0_0.OnInit(arg_15_0)
	local var_15_0 = pg.re_map_template.all

	arg_15_0.leftDisplays = underscore.map(var_15_0, function(arg_16_0)
		return arg_15_0:GetInfos(var_0_0.TYPE.RE_MAP, arg_16_0)
	end)

	local var_15_1 = underscore.filter(pg.activity_guidepage.all, function(arg_17_0)
		local var_17_0 = pg.activity_guidepage[arg_17_0].active_teamplate_id

		return arg_15_0:IsValidAct(var_17_0)
	end)
	local var_15_2 = {}
	local var_15_3 = underscore.map(var_15_1, function(arg_18_0)
		return arg_15_0:GetInfos(var_0_0.TYPE.LIMIT_TIME, arg_18_0, var_15_2)
	end)

	table.insertto(arg_15_0.leftDisplays, var_15_3)
	arg_15_0:SortDisplay(arg_15_0.leftDisplays)
	arg_15_0.leftScrollRect:SetTotalCount(#arg_15_0.leftDisplays)

	local var_15_4 = getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)

	arg_15_0.rightDisplays = underscore.map(var_15_4, function(arg_19_0)
		return arg_15_0:GetInfos(var_0_0.TYPE.PERMANENT, arg_19_0)
	end)

	arg_15_0:SortDisplay(arg_15_0.rightDisplays)
	arg_15_0.rightScrollRect:SetTotalCount(#arg_15_0.rightDisplays)
	arg_15_0:FlushProgress()
end

function var_0_0.FlushProgress(arg_20_0)
	local var_20_0 = underscore.reduce(arg_20_0.leftDisplays, 0, function(arg_21_0, arg_21_1)
		return arg_21_0 + (arg_21_1.isFinished and 1 or 0)
	end)

	setText(arg_20_0.uiLeftProgressText, var_20_0 .. "/" .. #arg_20_0.leftDisplays)

	local var_20_1 = underscore.reduce(arg_20_0.rightDisplays, 0, function(arg_22_0, arg_22_1)
		return arg_22_0 + (arg_22_1.isFinishedPlus and 1 or 0)
	end)

	setText(arg_20_0.uiRightProgressText, var_20_1 .. "/" .. #arg_20_0.rightDisplays)
end

function var_0_0.SortDisplay(arg_23_0, arg_23_1)
	table.sort(arg_23_1, CompareFuncs({
		function(arg_24_0)
			return arg_24_0.type == var_0_0.TYPE.LIMIT_TIME and 0 or 1
		end,
		function(arg_25_0)
			if arg_25_0.type == var_0_0.TYPE.PERMANENT then
				return arg_25_0.isFinishedPlus and 1 or 0
			else
				return arg_25_0.isFinished and 1 or 0
			end
		end,
		function(arg_26_0)
			return arg_26_0.id
		end
	}))
end

function var_0_0.InitLeftTpl(arg_27_0, arg_27_1)
	local var_27_0 = ManualsMapActCard.New(arg_27_1)

	var_27_0:SetAwardClickFunc(function(arg_28_0)
		arg_27_0:emit(BaseUI.ON_DROP, arg_28_0)
	end)

	arg_27_0.leftCards[arg_27_1] = var_27_0
end

function var_0_0.UpdateLeftTpl(arg_29_0, arg_29_1, arg_29_2)
	local var_29_0 = arg_29_0.leftCards[arg_29_2]

	if not var_29_0 then
		arg_29_0:InitLeftTpl(arg_29_2)

		var_29_0 = arg_29_0.leftCards[arg_29_2]
	end

	local var_29_1 = arg_29_0.leftDisplays[arg_29_1 + 1]

	var_29_0:Update(var_29_1)
	onButton(arg_29_0, var_29_0.goBtn, function()
		if var_29_1.type == var_0_0.TYPE.LIMIT_TIME then
			local var_30_0 = var_29_1.config.banner

			var_0_0.ActivityBannerSkip(var_30_0)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				open_remaster = true
			})
		end
	end, SFX_PANEL)
end

function var_0_0.InitRightTpl(arg_31_0, arg_31_1)
	local var_31_0 = ManualsSkinActCard.New(arg_31_1)

	onButton(arg_31_0, var_31_0._tf, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			event = ActivityMediator.ACTIVITY_PERMANENT
		})
	end, SFX_PANEL)

	arg_31_0.rightCards[arg_31_1] = var_31_0
end

function var_0_0.UpdateRightTpl(arg_33_0, arg_33_1, arg_33_2)
	local var_33_0 = arg_33_0.rightCards[arg_33_2]

	if not var_33_0 then
		arg_33_0:InitRightTpl(arg_33_2)

		var_33_0 = arg_33_0.rightCards[arg_33_2]
	end

	local var_33_1 = arg_33_0.rightDisplays[arg_33_1 + 1]

	var_33_0:Update(var_33_1)
end

function var_0_0.IsValidAct(arg_34_0, arg_34_1)
	local var_34_0 = getProxy(ActivityProxy):getActivityById(arg_34_1)

	return var_34_0 and not var_34_0:isEnd()
end

function var_0_0.GetInfos(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	local var_35_0
	local var_35_1 = false
	local var_35_2 = ""
	local var_35_3 = ""
	local var_35_4 = {}

	switch(arg_35_1, {
		[var_0_0.TYPE.LIMIT_TIME] = function()
			var_35_0 = pg.activity_guidepage[arg_35_2]
			var_35_4 = type(var_35_0.extra_reward) == "table" and Clone(var_35_0.extra_reward) or {}

			local var_36_0 = var_35_0.re_activity_id

			if var_36_0 ~= 0 then
				local var_36_1 = pg.activity_limit_item_guide_re.get_id_list_by_activity[var_36_0]

				if var_36_1 and type(var_36_1) == "table" then
					for iter_36_0, iter_36_1 in ipairs(var_36_1) do
						local var_36_2 = ActivityRemasterAward.GetDropStatic(iter_36_1)

						table.insert(var_35_4, {
							var_36_2.type,
							var_36_2.id
						})
					end
				end
			else
				local var_36_3 = var_35_0.active_teamplate_id
				local var_36_4 = pg.activity_limit_item_guide
				local var_36_5 = var_36_4.get_id_list_by_activity[var_36_3]

				if var_36_5 and type(var_36_5) == "table" then
					for iter_36_2, iter_36_3 in ipairs(var_36_5) do
						table.insert(var_35_4, {
							var_36_4[iter_36_3].type,
							var_36_4[iter_36_3].drop_id
						})
					end
				end
			end
		end,
		[var_0_0.TYPE.RE_MAP] = function()
			var_35_0 = pg.re_map_template[arg_35_2]

			local var_37_0 = BossRushChapterRemasterHelper.ChapterAwardInfo(var_35_0.id)

			var_35_4 = underscore.map(var_35_0.drop_display, function(arg_38_0)
				return arg_38_0[1]
			end)

			if var_37_0 then
				table.insert(var_35_4, 1, {
					var_37_0[2][2],
					var_37_0[2][3]
				})
			elseif #var_35_0.drop_display_sp > 0 then
				local var_37_1 = underscore.map(var_35_0.drop_display_sp, function(arg_39_0)
					return arg_39_0[1]
				end)

				var_35_4 = table.mergeArray(var_37_1, var_35_4)
			end
		end,
		[var_0_0.TYPE.PERMANENT] = function()
			var_35_0 = pg.activity_task_permanent[arg_35_2]
			var_35_4 = Clone(var_35_0.drop_display)
			var_35_1 = getProxy(ActivityPermanentProxy):isActivityFinish(arg_35_2)
		end
	})

	local var_35_5 = {}

	for iter_35_0, iter_35_1 in ipairs(var_35_4) do
		local var_35_6 = Drop.New({
			type = iter_35_1[1],
			id = iter_35_1[2]
		})

		if var_0_0.IsEquipmentSkinBox(var_35_6) then
			local var_35_7 = var_0_0.GetEquipmentSkinDrops(var_35_6)

			var_35_5 = table.mergeArray(var_35_7, var_35_5)
		else
			table.insert(var_35_5, var_35_6)
		end
	end

	if arg_35_1 == var_0_0.TYPE.LIMIT_TIME then
		table.insertto(var_35_5, arg_35_0:GetGuideTaskDrops(var_35_0.task_reward, arg_35_3))
	end

	local var_35_8 = underscore.all(var_35_5, function(arg_41_0)
		return var_0_0.IsDropGot(arg_41_0)
	end)

	return {
		id = arg_35_2,
		type = arg_35_1,
		config = var_35_0,
		drops = var_35_5,
		isFinished = var_35_8,
		isFinishedPlus = var_35_1
	}
end

function var_0_0.OnDestroy(arg_42_0)
	ClearLScrollrect(arg_42_0.leftScrollRect)

	for iter_42_0, iter_42_1 in pairs(arg_42_0.leftCards) do
		iter_42_1:Dispose()
	end

	arg_42_0.leftCards = {}

	ClearLScrollrect(arg_42_0.rightScrollRect)

	for iter_42_2, iter_42_3 in pairs(arg_42_0.rightCards) do
		iter_42_3:Dispose()
	end

	arg_42_0.rightCards = {}
end

function var_0_0.updateOutline(arg_43_0)
	return
end

function var_0_0.ActivityBannerSkip(arg_44_0)
	local var_44_0 = pg.activity_banner[arg_44_0]

	if var_44_0.type == GAMEUI_BANNER_1 then
		Application.OpenURL(var_44_0.param)
	elseif var_44_0.type == GAMEUI_BANNER_2 then
		pg.m02:sendNotification(GAME.GO_SCENE, var_44_0.param[1], var_44_0.param[2])
	elseif var_44_0.type == GAMEUI_BANNER_3 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = tonumber(var_44_0.param)
		})
	elseif var_44_0.type == GAMEUI_BANNER_4 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = var_44_0.param or NewShopsScene.TYPE_ACTIVITY
		})
	elseif var_44_0.type == GAMEUI_BANNER_5 then
		-- block empty
	elseif var_44_0.type == GAMEUI_BANNER_6 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SELTECHNOLOGY)
	elseif var_44_0.type == GAMEUI_BANNER_7 then
		pg.m02:sendNotification(GAME.GO_MINI_GAME, var_44_0.param[1])
	elseif var_44_0.type == GAMEUI_BANNER_8 then
		if getProxy(GuildProxy):getRawData() then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NEWGUILD)
		end
	elseif var_44_0.type == GAMEUI_BANNER_14 then
		-- block empty
	elseif var_44_0.type == GAMEUI_BANNER_15 then
		-- block empty
	elseif var_44_0.type == GAMEUI_BANNER_16 then
		if type(var_44_0.param) == "table" then
			if not pg.NewStoryMgr.GetInstance():IsPlayed(var_44_0.param[2]) then
				pg.NewStoryMgr.GetInstance():Play(var_44_0.param[2], function()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
						coreName = var_44_0.param[1]
					})
				end)
			else
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
					coreName = var_44_0.param[1]
				})
			end
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
				coreName = var_44_0.param
			})
		end
	end
end

function var_0_0.IsEquipmentSkinBox(arg_46_0)
	return arg_46_0.type == DROP_TYPE_ITEM and arg_46_0:getConfig("type") == Item.EQUIPMENT_SKIN_BOX
end

function var_0_0.GetEquipmentSkinDrops(arg_47_0)
	return underscore.map(arg_47_0:getConfig("display_icon"), function(arg_48_0)
		return Drop.Create(arg_48_0)
	end)
end

function var_0_0.IsDropGot(arg_49_0)
	if arg_49_0.got ~= nil then
		return arg_49_0.got
	end

	if arg_49_0.type == DROP_TYPE_SHIP then
		local var_49_0 = pg.ship_data_template[arg_49_0.id].group_type

		return getProxy(BayProxy):getSameGroupShipCount(var_49_0) > 0
	else
		return arg_49_0:getOwnedCount() > 0
	end
end

return var_0_0
