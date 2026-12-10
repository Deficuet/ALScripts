local var_0_0 = class("RefluxSummaryView", import("..base.BaseSubView"))

var_0_0.TYPE = {
	RE_MAP = 2,
	PERMANENT = 3,
	LIMIT_TIME = 1
}

function var_0_0.getUIName(arg_1_0)
	return "RefluxSummaryUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = {}

	local function var_2_1(arg_3_0)
		if not noEmptyStr(arg_3_0) then
			return
		end

		local var_3_0 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ActivityBanner, arg_3_0)

		table.insert(var_2_0, var_3_0)

		if HXSet.isHx() then
			table.insert(var_2_0, var_3_0 .. "_hx")
		end
	end

	local function var_2_2(arg_4_0)
		local var_4_0 = pg.activity_banner[arg_4_0]

		if not var_4_0 then
			return
		end

		local var_4_1 = var_4_0.pic

		if HXSet.isHx() and checkABExist(var_4_1 .. "_hx") then
			var_4_1 = var_4_1 .. "_hx"
		end

		table.insert(var_2_0, "MainUIBanner/" .. var_4_1)
	end

	local function var_2_3(arg_5_0, arg_5_1)
		local var_5_0 = Drop.New({
			type = arg_5_0,
			id = arg_5_1
		}):getIcon()

		if noEmptyStr(var_5_0) then
			table.insert(var_2_0, var_5_0)
		end
	end

	local function var_2_4(arg_6_0, arg_6_1)
		if arg_6_0 ~= DROP_TYPE_SHIP then
			return
		end

		local var_6_0 = Ship.getPaintingName(arg_6_1)

		table.insertto(var_2_0, ResPathSupport.GetPaintingSquareIconListByPaintingName(var_6_0))
	end

	local function var_2_5(arg_7_0, arg_7_1)
		var_2_3(arg_7_0, arg_7_1)
		var_2_4(arg_7_0, arg_7_1)
	end

	for iter_2_0, iter_2_1 in ipairs(pg.re_map_template.all) do
		local var_2_6 = pg.re_map_template[iter_2_1]

		var_2_1(var_2_6.bg)

		for iter_2_2, iter_2_3 in ipairs(var_2_6.drop_display or {}) do
			if iter_2_3[1] then
				var_2_5(iter_2_3[1][1], iter_2_3[1][2])
			end
		end

		for iter_2_4, iter_2_5 in ipairs(var_2_6.drop_display_sp or {}) do
			if iter_2_5[1] then
				var_2_5(iter_2_5[1][1], iter_2_5[1][2])
			end
		end

		local var_2_7 = BossRushChapterRemasterHelper.ChapterAwardInfo(var_2_6.id)

		if var_2_7 then
			var_2_5(var_2_7[2][2], var_2_7[2][3])
		end
	end

	for iter_2_6, iter_2_7 in ipairs(pg.activity_guidepage.all) do
		local var_2_8 = pg.activity_guidepage[iter_2_7]

		if arg_2_0:IsValidAct(var_2_8.active_teamplate_id) then
			var_2_2(var_2_8.banner)

			if type(var_2_8.extra_reward) == "table" then
				for iter_2_8, iter_2_9 in ipairs(var_2_8.extra_reward or {}) do
					var_2_5(iter_2_9[1], iter_2_9[2])
				end
			end

			local var_2_9 = var_2_8.re_activity_id

			if var_2_9 ~= 0 then
				local var_2_10 = pg.activity_limit_item_guide_re
				local var_2_11 = var_2_10.get_id_list_by_activity[var_2_9]

				if var_2_11 and type(var_2_11) == "table" then
					for iter_2_10, iter_2_11 in ipairs(var_2_11) do
						local var_2_12 = var_2_10[iter_2_11]
						local var_2_13 = ActivityRemasterAward.GetDropStatic(var_2_12.id)

						var_2_5(var_2_13.type, var_2_13.id)
					end
				end
			else
				local var_2_14 = var_2_8.active_teamplate_id
				local var_2_15 = pg.activity_limit_item_guide
				local var_2_16 = var_2_15.get_id_list_by_activity[var_2_14]

				if var_2_16 and type(var_2_16) == "table" then
					for iter_2_12, iter_2_13 in ipairs(var_2_16) do
						local var_2_17 = var_2_15[iter_2_13]

						var_2_5(var_2_17.type, var_2_17.drop_id)
					end
				end
			end
		end
	end

	local var_2_18 = getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)

	for iter_2_14, iter_2_15 in ipairs(var_2_18) do
		local var_2_19 = pg.activity_task_permanent[iter_2_15]

		var_2_1(var_2_19.banner_route)

		for iter_2_16, iter_2_17 in ipairs(var_2_19.drop_display or {}) do
			var_2_5(iter_2_17[1], iter_2_17[2])
		end
	end

	return ResPathSupport.UniqueLuaArr(table.insertto(var_2_0, var_0_0.super.getResource(arg_2_0)))
end

function var_0_0.OnLoaded(arg_8_0)
	arg_8_0.leftScrollRect = arg_8_0.uiLeftView:GetComponent("LScrollRect")

	function arg_8_0.leftScrollRect.onInitItem(arg_9_0)
		arg_8_0:InitLeftTpl(arg_9_0)
	end

	function arg_8_0.leftScrollRect.onUpdateItem(arg_10_0, arg_10_1)
		arg_8_0:UpdateLeftTpl(arg_10_0, arg_10_1)
	end

	arg_8_0.leftCards = {}
	arg_8_0.rightScrollRect = arg_8_0.uiRightView:GetComponent("LScrollRect")

	function arg_8_0.rightScrollRect.onInitItem(arg_11_0)
		arg_8_0:InitRightTpl(arg_11_0)
	end

	function arg_8_0.rightScrollRect.onUpdateItem(arg_12_0, arg_12_1)
		arg_8_0:UpdateRightTpl(arg_12_0, arg_12_1)
	end

	arg_8_0.rightCards = {}
end

function var_0_0.OnInit(arg_13_0)
	local var_13_0 = pg.re_map_template.all

	arg_13_0.leftDisplays = underscore.map(var_13_0, function(arg_14_0)
		return arg_13_0:GetInfos(var_0_0.TYPE.RE_MAP, arg_14_0)
	end)

	local var_13_1 = underscore.filter(pg.activity_guidepage.all, function(arg_15_0)
		local var_15_0 = pg.activity_guidepage[arg_15_0].active_teamplate_id

		return arg_13_0:IsValidAct(var_15_0)
	end)
	local var_13_2 = underscore.map(var_13_1, function(arg_16_0)
		return arg_13_0:GetInfos(var_0_0.TYPE.LIMIT_TIME, arg_16_0)
	end)

	table.insertto(arg_13_0.leftDisplays, var_13_2)
	arg_13_0:SortDisplay(arg_13_0.leftDisplays)
	arg_13_0.leftScrollRect:SetTotalCount(#arg_13_0.leftDisplays)

	local var_13_3 = getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)

	arg_13_0.rightDisplays = underscore.map(var_13_3, function(arg_17_0)
		return arg_13_0:GetInfos(var_0_0.TYPE.PERMANENT, arg_17_0)
	end)

	arg_13_0:SortDisplay(arg_13_0.rightDisplays)
	arg_13_0.rightScrollRect:SetTotalCount(#arg_13_0.rightDisplays)
	arg_13_0:FlushProgress()
end

function var_0_0.FlushProgress(arg_18_0)
	local var_18_0 = underscore.reduce(arg_18_0.leftDisplays, 0, function(arg_19_0, arg_19_1)
		return arg_19_0 + (arg_19_1.isFinished and 1 or 0)
	end)

	setText(arg_18_0.uiLeftProgressText, var_18_0 .. "/" .. #arg_18_0.leftDisplays)

	local var_18_1 = underscore.reduce(arg_18_0.rightDisplays, 0, function(arg_20_0, arg_20_1)
		return arg_20_0 + (arg_20_1.isFinishedPlus and 1 or 0)
	end)

	setText(arg_18_0.uiRightProgressText, var_18_1 .. "/" .. #arg_18_0.rightDisplays)
end

function var_0_0.SortDisplay(arg_21_0, arg_21_1)
	table.sort(arg_21_1, CompareFuncs({
		function(arg_22_0)
			return arg_22_0.type == var_0_0.TYPE.LIMIT_TIME and 0 or 1
		end,
		function(arg_23_0)
			if arg_23_0.type == var_0_0.TYPE.PERMANENT then
				return arg_23_0.isFinishedPlus and 1 or 0
			else
				return arg_23_0.isFinished and 1 or 0
			end
		end,
		function(arg_24_0)
			return arg_24_0.id
		end
	}))
end

function var_0_0.InitLeftTpl(arg_25_0, arg_25_1)
	local var_25_0 = ManualsMapActCard.New(arg_25_1)

	var_25_0:SetAwardClickFunc(function(arg_26_0)
		arg_25_0:emit(BaseUI.ON_DROP, arg_26_0)
	end)

	arg_25_0.leftCards[arg_25_1] = var_25_0
end

function var_0_0.UpdateLeftTpl(arg_27_0, arg_27_1, arg_27_2)
	local var_27_0 = arg_27_0.leftCards[arg_27_2]

	if not var_27_0 then
		arg_27_0:InitLeftTpl(arg_27_2)

		var_27_0 = arg_27_0.leftCards[arg_27_2]
	end

	local var_27_1 = arg_27_0.leftDisplays[arg_27_1 + 1]

	var_27_0:Update(var_27_1)
	onButton(arg_27_0, var_27_0.goBtn, function()
		if var_27_1.type == var_0_0.TYPE.LIMIT_TIME then
			local var_28_0 = var_27_1.config.banner

			var_0_0.ActivityBannerSkip(var_28_0)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				open_remaster = true
			})
		end
	end, SFX_PANEL)
end

function var_0_0.InitRightTpl(arg_29_0, arg_29_1)
	local var_29_0 = ManualsSkinActCard.New(arg_29_1)

	onButton(arg_29_0, var_29_0._tf, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			event = ActivityMediator.ACTIVITY_PERMANENT
		})
	end, SFX_PANEL)

	arg_29_0.rightCards[arg_29_1] = var_29_0
end

function var_0_0.UpdateRightTpl(arg_31_0, arg_31_1, arg_31_2)
	local var_31_0 = arg_31_0.rightCards[arg_31_2]

	if not var_31_0 then
		arg_31_0:InitRightTpl(arg_31_2)

		var_31_0 = arg_31_0.rightCards[arg_31_2]
	end

	local var_31_1 = arg_31_0.rightDisplays[arg_31_1 + 1]

	var_31_0:Update(var_31_1)
end

function var_0_0.IsValidAct(arg_32_0, arg_32_1)
	local var_32_0 = getProxy(ActivityProxy):getActivityById(arg_32_1)

	return var_32_0 and not var_32_0:isEnd()
end

function var_0_0.GetInfos(arg_33_0, arg_33_1, arg_33_2)
	local var_33_0
	local var_33_1 = false
	local var_33_2 = ""
	local var_33_3 = ""
	local var_33_4 = {}

	switch(arg_33_1, {
		[var_0_0.TYPE.LIMIT_TIME] = function()
			var_33_0 = pg.activity_guidepage[arg_33_2]
			var_33_4 = type(var_33_0.extra_reward) == "table" and Clone(var_33_0.extra_reward) or {}

			local var_34_0 = var_33_0.re_activity_id

			if var_34_0 ~= 0 then
				local var_34_1 = pg.activity_limit_item_guide_re.get_id_list_by_activity[var_34_0]

				if var_34_1 and type(var_34_1) == "table" then
					for iter_34_0, iter_34_1 in ipairs(var_34_1) do
						local var_34_2 = ActivityRemasterAward.GetDropStatic(iter_34_1)

						table.insert(var_33_4, {
							var_34_2.type,
							var_34_2.id
						})
					end
				end
			else
				local var_34_3 = var_33_0.active_teamplate_id
				local var_34_4 = pg.activity_limit_item_guide
				local var_34_5 = var_34_4.get_id_list_by_activity[var_34_3]

				if var_34_5 and type(var_34_5) == "table" then
					for iter_34_2, iter_34_3 in ipairs(var_34_5) do
						table.insert(var_33_4, {
							var_34_4[iter_34_3].type,
							var_34_4[iter_34_3].drop_id
						})
					end
				end
			end
		end,
		[var_0_0.TYPE.RE_MAP] = function()
			var_33_0 = pg.re_map_template[arg_33_2]

			local var_35_0 = BossRushChapterRemasterHelper.ChapterAwardInfo(var_33_0.id)

			var_33_4 = underscore.map(var_33_0.drop_display, function(arg_36_0)
				return arg_36_0[1]
			end)

			if var_35_0 then
				table.insert(var_33_4, 1, {
					var_35_0[2][2],
					var_35_0[2][3]
				})
			elseif #var_33_0.drop_display_sp > 0 then
				local var_35_1 = underscore.map(var_33_0.drop_display_sp, function(arg_37_0)
					return arg_37_0[1]
				end)

				var_33_4 = table.mergeArray(var_35_1, var_33_4)
			end
		end,
		[var_0_0.TYPE.PERMANENT] = function()
			var_33_0 = pg.activity_task_permanent[arg_33_2]
			var_33_4 = Clone(var_33_0.drop_display)
			var_33_1 = getProxy(ActivityPermanentProxy):isActivityFinish(arg_33_2)
		end
	})

	local var_33_5 = {}

	for iter_33_0, iter_33_1 in ipairs(var_33_4) do
		local var_33_6 = Drop.New({
			type = iter_33_1[1],
			id = iter_33_1[2]
		})

		if var_0_0.IsEquipmentSkinBox(var_33_6) then
			local var_33_7 = var_0_0.GetEquipmentSkinDrops(var_33_6)

			var_33_5 = table.mergeArray(var_33_7, var_33_5)
		else
			table.insert(var_33_5, var_33_6)
		end
	end

	local var_33_8 = underscore.all(var_33_5, function(arg_39_0)
		return var_0_0.ExistDrop(arg_39_0)
	end)

	return {
		id = arg_33_2,
		type = arg_33_1,
		config = var_33_0,
		drops = var_33_5,
		isFinished = var_33_8,
		isFinishedPlus = var_33_1
	}
end

function var_0_0.OnDestroy(arg_40_0)
	ClearLScrollrect(arg_40_0.leftScrollRect)

	for iter_40_0, iter_40_1 in pairs(arg_40_0.leftCards) do
		iter_40_1:Dispose()
	end

	arg_40_0.leftCards = {}

	ClearLScrollrect(arg_40_0.rightScrollRect)

	for iter_40_2, iter_40_3 in pairs(arg_40_0.rightCards) do
		iter_40_3:Dispose()
	end

	arg_40_0.rightCards = {}
end

function var_0_0.updateOutline(arg_41_0)
	return
end

function var_0_0.ActivityBannerSkip(arg_42_0)
	local var_42_0 = pg.activity_banner[arg_42_0]

	if var_42_0.type == GAMEUI_BANNER_1 then
		Application.OpenURL(var_42_0.param)
	elseif var_42_0.type == GAMEUI_BANNER_2 then
		pg.m02:sendNotification(GAME.GO_SCENE, var_42_0.param[1], var_42_0.param[2])
	elseif var_42_0.type == GAMEUI_BANNER_3 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = tonumber(var_42_0.param)
		})
	elseif var_42_0.type == GAMEUI_BANNER_4 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = var_42_0.param or NewShopsScene.TYPE_ACTIVITY
		})
	elseif var_42_0.type == GAMEUI_BANNER_5 then
		-- block empty
	elseif var_42_0.type == GAMEUI_BANNER_6 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SELTECHNOLOGY)
	elseif var_42_0.type == GAMEUI_BANNER_7 then
		pg.m02:sendNotification(GAME.GO_MINI_GAME, var_42_0.param[1])
	elseif var_42_0.type == GAMEUI_BANNER_8 then
		if getProxy(GuildProxy):getRawData() then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NEWGUILD)
		end
	elseif var_42_0.type == GAMEUI_BANNER_14 then
		-- block empty
	elseif var_42_0.type == GAMEUI_BANNER_15 then
		-- block empty
	elseif var_42_0.type == GAMEUI_BANNER_16 then
		if type(var_42_0.param) == "table" then
			if not pg.NewStoryMgr.GetInstance():IsPlayed(var_42_0.param[2]) then
				pg.NewStoryMgr.GetInstance():Play(var_42_0.param[2], function()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
						coreName = var_42_0.param[1]
					})
				end)
			else
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
					coreName = var_42_0.param[1]
				})
			end
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
				coreName = var_42_0.param
			})
		end
	end
end

function var_0_0.IsEquipmentSkinBox(arg_44_0)
	return arg_44_0.type == DROP_TYPE_ITEM and arg_44_0:getConfig("type") == Item.EQUIPMENT_SKIN_BOX
end

function var_0_0.GetEquipmentSkinDrops(arg_45_0)
	return underscore.map(arg_45_0:getConfig("display_icon"), function(arg_46_0)
		return Drop.Create(arg_46_0)
	end)
end

function var_0_0.ExistDrop(arg_47_0)
	if arg_47_0.type == DROP_TYPE_SHIP then
		local var_47_0 = pg.ship_data_template[arg_47_0.id].group_type

		return getProxy(BayProxy):getSameGroupShipCount(var_47_0) > 0
	else
		return arg_47_0:getOwnedCount() > 0
	end
end

return var_0_0
