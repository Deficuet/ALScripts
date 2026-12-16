local var_0_0 = class("CarRacingGamePage", import("view.activity.CorePage.CoreActivityPage"))
local var_0_1 = 91

function var_0_0.OnInit(arg_1_0)
	arg_1_0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(var_0_1)
	arg_1_0.drops = pg.mini_game[var_0_1].simple_config_data.drop_ids
	arg_1_0.totalTimes = #arg_1_0.drops
	arg_1_0.useTimes = arg_1_0.mgHubData.usedtime
	arg_1_0.gameTimes = arg_1_0.mgHubData.count
end

function var_0_0.OnFirstFlush(arg_2_0)
	arg_2_0.highScoreText = findTF(arg_2_0._tf, "ad/best_time/Text")
	arg_2_0.btnRank = findTF(arg_2_0._tf, "ad/rank_btn")
	arg_2_0.bestTime = findTF(arg_2_0._tf, "ad/best_time/Text")
	arg_2_0.btnStart = findTF(arg_2_0._tf, "ad/start_btn")

	onButton(arg_2_0, arg_2_0.btnRank, function()
		arg_2_0:getRankData(var_0_1, function(arg_4_0)
			arg_2_0:UpdateRankData(arg_4_0)
		end)
		arg_2_0:PopRankUI(true)
	end, SFX_CANCEL)
	arg_2_0:initRankUI()
	onButton(arg_2_0, arg_2_0.btnStart, function()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, var_0_1)
	end, SFX_CANCEL)

	arg_2_0.battleItems = {}
	arg_2_0._tplBattleItem = findTF(arg_2_0._tf, "ad/awards/Viewport/Content/item_tpl")

	setActive(arg_2_0._tplBattleItem, false)

	local var_2_0 = arg_2_0.drops

	for iter_2_0 = 1, 7 do
		local var_2_1 = iter_2_0
		local var_2_2 = tf(instantiate(arg_2_0._tplBattleItem))

		var_2_2.name = "award_" .. iter_2_0

		setParent(var_2_2, findTF(arg_2_0._tf, "ad/awards/Viewport/Content"))

		local var_2_3 = iter_2_0

		setText(findTF(var_2_2, "ad/desc"), "DAY" .. var_2_3)

		local var_2_4 = findTF(var_2_2, "ad/iconMask/icon")
		local var_2_5 = {
			type = var_2_0[iter_2_0][1],
			id = var_2_0[iter_2_0][2],
			count = var_2_0[iter_2_0][3]
		}

		updateDrop(var_2_4, var_2_5)
		onButton(arg_2_0, var_2_4, function()
			arg_2_0:emit(BaseUI.ON_DROP, var_2_5)
		end, SFX_PANEL)
		setActive(var_2_2, true)
		table.insert(arg_2_0.battleItems, var_2_2)
	end
end

function var_0_0.OnUpdateFlush(arg_7_0)
	arg_7_0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(var_0_1)
	arg_7_0.useTimes = arg_7_0.mgHubData.usedtime
	arg_7_0.gameTimes = arg_7_0.mgHubData.count

	for iter_7_0 = 1, 7 do
		local var_7_0 = findTF(arg_7_0.battleItems[iter_7_0], "ad/lock")
		local var_7_1 = findTF(arg_7_0.battleItems[iter_7_0], "ad/got")

		setActive(var_7_0, false)
		setActive(var_7_1, false)

		if iter_7_0 <= arg_7_0.useTimes then
			setActive(var_7_1, true)
		elseif iter_7_0 == arg_7_0.useTimes + 1 and arg_7_0.gameTimes >= 1 then
			-- block empty
		elseif iter_7_0 > arg_7_0.useTimes and iter_7_0 <= arg_7_0.useTimes + arg_7_0.gameTimes then
			-- block empty
		else
			setActive(var_7_0, true)
		end
	end

	setText(arg_7_0.highScoreText, CarRacingGameHelper.GetTimeHHMM(CarRacingGameHelper.GetBestTime()))
end

function var_0_0.OnShowFlush(arg_8_0)
	if arg_8_0.battleItems then
		arg_8_0:OnUpdateFlush()
	end
end

function var_0_0.setChildVisible(arg_9_0, arg_9_1, arg_9_2)
	for iter_9_0 = 1, arg_9_1.childCount do
		local var_9_0 = arg_9_1:GetChild(iter_9_0 - 1)

		setActive(var_9_0, arg_9_2)
	end
end

function var_0_0.initRankUI(arg_10_0)
	arg_10_0.rankUI = findTF(arg_10_0._tf, "pop/RankUI")

	arg_10_0:PopRankUI(false)

	arg_10_0._rankImg = findTF(arg_10_0.rankUI, "ad/img")
	arg_10_0._rankBtnClose = findTF(arg_10_0.rankUI, "ad/btnClose")
	arg_10_0._rankContent = findTF(arg_10_0.rankUI, "ad/list/content")
	arg_10_0._rankItemTpl = findTF(arg_10_0.rankUI, "ad/list/content/itemTpl")
	arg_10_0._rankEmpty = findTF(arg_10_0.rankUI, "ad/empty")
	arg_10_0._rankDesc = findTF(arg_10_0.rankUI, "ad/desc")
	arg_10_0._rankItems = {}

	setActive(arg_10_0._rankItemTpl, false)
	onButton(arg_10_0._event, findTF(arg_10_0.rankUI, "ad/close"), function()
		arg_10_0:PopRankUI(false)
	end, SFX_CANCEL)
	onButton(arg_10_0._event, arg_10_0._rankBtnClose, function()
		arg_10_0:PopRankUI(false)
	end, SFX_CANCEL)
	setText(arg_10_0._rankDesc, i18n("carracing_minigame_ranktip"))
	setText(findTF(arg_10_0.rankUI, "ad/bg/bg_high/rank_text"), i18n("carracing_minigame_ranktext"))
	setText(findTF(arg_10_0.rankUI, "ad/bg/bg_high/time_text"), i18n("carracing_minigame_timetext"))
end

function var_0_0.PopRankUI(arg_13_0, arg_13_1)
	if arg_13_1 == true then
		pg.UIMgr.GetInstance():BlurPanel(arg_13_0.rankUI)
	elseif arg_13_1 == false then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_13_0.rankUI)
	end

	setActive(arg_13_0.rankUI, arg_13_1)
end

function var_0_0.getRankData(arg_14_0, arg_14_1, arg_14_2)
	pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
		id = arg_14_1,
		callback = function(arg_15_0)
			local var_15_0 = {}

			for iter_15_0 = 1, #arg_15_0 do
				local var_15_1 = {}

				for iter_15_1, iter_15_2 in pairs(arg_15_0[iter_15_0]) do
					var_15_1[iter_15_1] = iter_15_2
				end

				table.insert(var_15_0, var_15_1)
			end

			table.sort(var_15_0, function(arg_16_0, arg_16_1)
				if arg_16_0.score ~= arg_16_1.score then
					return arg_16_0.score > arg_16_1.score
				elseif arg_16_0.time_data ~= arg_16_1.time_data then
					return arg_16_0.time_data > arg_16_1.time_data
				else
					return arg_16_0.player_id < arg_16_1.player_id
				end
			end)

			if arg_14_2 then
				arg_14_2(var_15_0)
			end
		end
	})
end

function var_0_0.UpdateRankData(arg_17_0, arg_17_1)
	for iter_17_0 = 1, #arg_17_1 do
		local var_17_0

		if iter_17_0 > #arg_17_0._rankItems then
			local var_17_1 = tf(instantiate(arg_17_0._rankItemTpl))

			setActive(var_17_1, false)
			setParent(var_17_1, arg_17_0._rankContent)
			table.insert(arg_17_0._rankItems, var_17_1)
		end

		local var_17_2 = arg_17_0._rankItems[iter_17_0]

		arg_17_0:SetRankItemData(var_17_2, arg_17_1[iter_17_0], iter_17_0)
		setActive(var_17_2, true)
	end

	for iter_17_1 = #arg_17_1 + 1, #arg_17_0._rankItems do
		setActive(arg_17_0._rankItems[iter_17_1], false)
	end

	setActive(arg_17_0._rankEmpty, #arg_17_1 == 0)
	setActive(arg_17_0._rankImg, #arg_17_1 > 0)
end

function var_0_0.SetRankItemData(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	local var_18_0 = arg_18_2.name
	local var_18_1 = arg_18_2.player_id
	local var_18_2 = arg_18_2.position
	local var_18_3 = arg_18_2.score
	local var_18_4 = arg_18_2.time_data
	local var_18_5 = getProxy(PlayerProxy):isSelf(var_18_1)

	setText(findTF(arg_18_1, "nameText"), var_18_0)
	arg_18_0:setChildVisible(findTF(arg_18_1, "bg"), false)
	arg_18_0:setChildVisible(findTF(arg_18_1, "rank"), false)

	if arg_18_3 <= 3 then
		setActive(findTF(arg_18_1, "bg/" .. arg_18_3), true)
		setActive(findTF(arg_18_1, "rank/" .. arg_18_3), true)
	elseif var_18_5 then
		setActive(findTF(arg_18_1, "bg/me"), true)
		setActive(findTF(arg_18_1, "rank/count"), true)
	else
		setActive(findTF(arg_18_1, "bg/other"), true)
		setActive(findTF(arg_18_1, "rank/count"), true)
	end

	setText(findTF(arg_18_1, "rank/count"), tostring(arg_18_3))

	local var_18_6 = CarRacingGameHelper.ScoreToTime(var_18_3)

	setText(findTF(arg_18_1, "time"), CarRacingGameHelper.GetTimeHHMM(var_18_6))
	setActive(findTF(arg_18_1, "imgMy"), var_18_5)
	setText(findTF(arg_18_1, "imgMy/Text"), i18n("carracing_minigame_own_rank"))
end

function var_0_0.willExit(arg_19_0)
	return
end

return var_0_0
