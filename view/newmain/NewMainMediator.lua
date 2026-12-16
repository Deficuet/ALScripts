local var_0_0 = class("NewMainMediator", import("..base.ContextMediator"))

var_0_0.GO_SCENE = "NewMainMediator.GO_SCENE"
var_0_0.OPEN_MAIL = "NewMainMediator.OPEN_MAIL"
var_0_0.OPEN_NOTICE = "NewMainMediator.OPEN_NOTICE"
var_0_0.GO_SNAPSHOT = "NewMainMediator.GO_SNAPSHOT"
var_0_0.OPEN_COMMISION = "NewMainMediator.OPEN_COMMISION"
var_0_0.OPEN_CHATVIEW = "NewMainMediator.OPEN_CHATVIEW"
var_0_0.SKIP_SCENE = "NewMainMediator.SKIP_SCENE"
var_0_0.SKIP_ACTIVITY = "NewMainMediator.SKIP_ACTIVITY"
var_0_0.SKIP_CORE_ACTIVITY = "NewMainMediator.SKIP_CORE_ACTIVITY"
var_0_0.SKIP_SHOP = "NewMainMediator.SKIP_SHOP"
var_0_0.GO_MINI_GAME = "NewMainMediator.GO_MINI_GAME"
var_0_0.SKIP_ACTIVITY_MAP = "NewMainMediator.SKIP_ACTIVITY_MAP"
var_0_0.SKIP_ESCORT = "NewMainMediator.SKIP_ESCORT"
var_0_0.SKIP_INS = "NewMainMediator.SKIP_INS"
var_0_0.SKIP_LOTTERY = "NewMainMediator.SKIP_LOTTERY"
var_0_0.GO_SINGLE_ACTIVITY = "NewMainMediator.GO_SINGLE_ACTIVITY"
var_0_0.REFRESH_VIEW = "NewMainMediator.REFRESH_VIEW"
var_0_0.OPEN_KINK_BUTTON_LAYER = "NewMainMediator.OPEN_KINK_BUTTON_LAYER"
var_0_0.OPEN_Compensate = "NewMainMediator.OPEN_Compensate"
var_0_0.ON_DROP = "NewMainMediator.ON_DROP"
var_0_0.ON_AWRADS = "NewMainMediator.ON_AWRADS"
var_0_0.CHANGE_SKIN_TOGGLE = "NewMainMediator.CHANGE_SKIN_TOGGLE"
var_0_0.FOLD_PANEL = "NewMainMediator.FOLD_PANEL"
var_0_0.HIDE_PANEL = "NewMainMediator.HIDE_PANEL"
var_0_0.REMOVE_LAYERS = "NewMainMediator.REMOVE_LAYERS"
var_0_0.DEBUG_BATTLE_LOOP = "NewMainMediator.DEBUG_BATTLE_LOOP"
var_0_0.OPEN_ACT_REMASTER_SCENE = "NewMainMediator.OPEN_ACT_REMASTER_SCENE"

function var_0_0.register(arg_1_0)
	arg_1_0:bind(var_0_0.OPEN_ACT_REMASTER_SCENE, function(arg_2_0, arg_2_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.ACTREMASTE)
	end)
	arg_1_0:bind(var_0_0.SKIP_LOTTERY, function(arg_3_0, arg_3_1)
		arg_1_0:addSubLayers(Context.New({
			viewComponent = LotteryLayer,
			mediator = LotteryMediator,
			data = {
				activityId = arg_3_1
			}
		}))
	end)
	arg_1_0:bind(var_0_0.SKIP_INS, function(arg_4_0)
		arg_1_0:addSubLayers(Context.New({
			viewComponent = InstagramMainUI,
			mediator = InstagramMainMediator
		}))
	end)
	arg_1_0:bind(var_0_0.SKIP_ESCORT, function(arg_5_0)
		local var_5_0 = getProxy(ChapterProxy)
		local var_5_1 = var_5_0:getMapsByType(Map.ESCORT)[1]
		local var_5_2 = var_5_0:getActiveChapter()

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
			chapterId = var_5_2 and var_5_2:getConfig("map") == var_5_1.id and var_5_2.id or nil,
			mapIdx = var_5_1.id
		})
	end)
	arg_1_0:bind(var_0_0.SKIP_ACTIVITY_MAP, function(arg_6_0, arg_6_1)
		local var_6_0 = getProxy(ChapterProxy)
		local var_6_1, var_6_2 = var_6_0:getLastMapForActivity(arg_6_1)

		if not var_6_1 or not var_6_0:getMapById(var_6_1):isUnlock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				chapterId = var_6_2,
				mapIdx = var_6_1
			})
		end
	end)
	arg_1_0:bind(var_0_0.SKIP_SHOP, function(arg_7_0, arg_7_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = arg_7_1 or NewShopsScene.TYPE_ACTIVITY
		})
	end)
	arg_1_0:bind(var_0_0.SKIP_ACTIVITY, function(arg_8_0, arg_8_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = arg_8_1
		})
	end)
	arg_1_0:bind(var_0_0.SKIP_CORE_ACTIVITY, function(arg_9_0, arg_9_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
			coreName = arg_9_1
		})
	end)
	arg_1_0:bind(var_0_0.SKIP_SCENE, function(arg_10_0, arg_10_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, arg_10_1[1], arg_10_1[2])
	end)
	arg_1_0:bind(var_0_0.GO_MINI_GAME, function(arg_11_0, arg_11_1)
		arg_1_0:sendNotification(GAME.GO_MINI_GAME, arg_11_1)
	end)
	arg_1_0:bind(var_0_0.GO_SCENE, function(arg_12_0, arg_12_1, arg_12_2)
		arg_1_0:sendNotification(GAME.GO_SCENE, arg_12_1, arg_12_2)
	end)
	arg_1_0:bind(var_0_0.GO_SNAPSHOT, function(arg_13_0)
		local var_13_0 = arg_1_0.viewComponent.bgView.ship
		local var_13_1 = var_13_0:getSkinId()
		local var_13_2 = arg_1_0.viewComponent.paintingView:IsLive2DState()
		local var_13_3

		if isa(var_13_0, VirtualEducateCharShip) then
			var_13_3 = var_13_0.educateCharId
			var_13_2 = false
		end

		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.SNAPSHOT, {
			skinId = var_13_1,
			live2d = var_13_2,
			tbId = var_13_3,
			propose = var_13_0.propose
		})
	end)
	arg_1_0:bind(var_0_0.OPEN_MAIL, function(arg_14_0)
		if BATTLE_DEBUG then
			arg_1_0:sendNotification(GAME.BEGIN_STAGE, {
				system = SYSTEM_DEBUG
			})
		else
			arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.MAIL)
		end
	end)
	arg_1_0:bind(var_0_0.OPEN_Compensate, function(arg_15_0)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.Compensate)
	end)
	arg_1_0:bind(var_0_0.OPEN_NOTICE, function(arg_16_0)
		arg_1_0:addSubLayers(Context.New({
			mediator = NewBulletinBoardMediator,
			viewComponent = NewBulletinBoardLayer
		}))
	end)
	arg_1_0:bind(var_0_0.OPEN_COMMISION, function(arg_17_0)
		getProxy(ChapterAutoProxy):MarkCommssionExpiredTip()
		arg_1_0:addSubLayers(Context.New({
			viewComponent = CommissionInfoLayer,
			mediator = CommissionInfoMediator
		}))
	end)
	arg_1_0:bind(var_0_0.OPEN_CHATVIEW, function(arg_18_0)
		arg_1_0:addSubLayers(Context.New({
			viewComponent = NotificationLayer,
			mediator = NotificationMediator,
			data = {
				form = NotificationLayer.FORM_MAIN
			}
		}))
	end)
	arg_1_0:bind(var_0_0.OPEN_KINK_BUTTON_LAYER, function(arg_19_0, arg_19_1)
		arg_1_0:addSubLayers(arg_19_1)
	end)
	arg_1_0:bind(var_0_0.CHANGE_SKIN_TOGGLE, function(arg_20_0, arg_20_1)
		arg_1_0:sendNotification(GAME.CHANGE_SKIN_AB, arg_20_1)
	end)
	arg_1_0:bind(var_0_0.DEBUG_BATTLE_LOOP, function(arg_21_0, arg_21_1)
		arg_1_0:sendNotification(GAME.SEND_CMD, {
			cmd = "into",
			arg1 = arg_21_1
		})
	end)
end

function var_0_0.initNotificationHandleDic(arg_22_0)
	arg_22_0.handleDic = {
		[GAME.ON_OPEN_INS_LAYER] = function(arg_23_0, arg_23_1)
			arg_23_0.viewComponent:emit(var_0_0.SKIP_INS)
		end,
		[NotificationProxy.FRIEND_REQUEST_ADDED] = function(arg_24_0, arg_24_1)
			arg_24_0.viewComponent:emit(GAME.ANY_CHAT_MSG_UPDATE)
		end,
		[NotificationProxy.FRIEND_REQUEST_REMOVED] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[FriendProxy.FRIEND_NEW_MSG] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[FriendProxy.FRIEND_UPDATED] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[ChatProxy.NEW_MSG] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[GuildProxy.NEW_MSG_ADDED] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[GAME.GET_GUILD_INFO_DONE] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[GAME.GET_GUILD_CHAT_LIST_DONE] = NotificationProxy.FRIEND_REQUEST_ADDED,
		[GAME.BEGIN_STAGE_DONE] = function(arg_25_0, arg_25_1)
			arg_25_0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, arg_25_1:getBody())
		end,
		[ChapterProxy.CHAPTER_TIMESUP] = function(arg_26_0, arg_26_1)
			MainChapterTimeUpSequence.New():Execute()
		end,
		[TechnologyConst.UPDATE_REDPOINT_ON_TOP] = function(arg_27_0, arg_27_1)
			MainTechnologySequence.New():Execute(function()
				return
			end)
		end,
		[GAME.FETCH_NPC_SHIP_DONE] = function(arg_29_0, arg_29_1)
			local var_29_0 = arg_29_1:getBody()

			arg_29_0.viewComponent:emit(BaseUI.ON_ACHIEVE, var_29_0.items, var_29_0.callback)
		end,
		[GAME.FETCH_NPC_SHIP_ACTIVITY_DONE] = GAME.FETCH_NPC_SHIP_DONE,
		[var_0_0.REFRESH_VIEW] = function(arg_30_0, arg_30_1)
			arg_30_0.viewComponent:setVisible(false)
			arg_30_0.viewComponent:setVisible(true)
		end,
		[GAME.CONFIRM_GET_SHIP] = function(arg_31_0, arg_31_1)
			local var_31_0 = arg_31_1:getBody()

			arg_31_0:addSubLayers(Context.New({
				mediator = BuildShipRemindMediator,
				viewComponent = BuildShipRemindLayer,
				data = {
					ships = var_31_0.ships
				},
				onRemoved = var_31_0.callback
			}))
		end,
		[GAME.CHANGE_LIVINGAREA_COVER_DONE] = function(arg_32_0, arg_32_1)
			arg_32_0.viewComponent:emit(NewMainScene.UPDATE_COVER)
		end,
		[GAME.REQ_NEW_INSTAGRAM_DATA_DONE] = function(arg_33_0, arg_33_1)
			arg_33_0.viewComponent:emit(GAME.REQ_NEW_INSTAGRAM_DATA_DONE)
		end,
		[GAME.ACT_INSTAGRAM_CHAT_DONE] = function(arg_34_0, arg_34_1)
			if arg_34_1:getBody().operation == ActivityConst.INSTAGRAM_CHAT_ACTIVATE_TOPIC then
				local var_34_0 = arg_34_0.viewComponent:GetFlagShip()

				if arg_34_0.viewComponent.theme then
					arg_34_0.viewComponent.theme:Refresh(var_34_0)
				end
			end
		end,
		[GAME.REFRESH_MAIN_SCENE_FLAGSHIP] = function(arg_35_0, arg_35_1)
			local var_35_0 = getProxy(PlayerProxy):getRawData():GetFlagShip()

			if var_35_0.id ~= arg_35_0.viewComponent.bgView.ship.id then
				arg_35_0.viewComponent:UpdateFlagShip(var_35_0, {})
			end
		end,
		[NewMainMediator.ON_DROP] = function(arg_36_0, arg_36_1)
			arg_36_0.viewComponent:emit(BaseUI.ON_DROP, arg_36_1:getBody())
		end,
		[NewMainMediator.ON_AWRADS] = function(arg_37_0, arg_37_1)
			local var_37_0 = arg_37_1:getBody()

			arg_37_0.viewComponent:emit(BaseUI.ON_ACHIEVE, var_37_0.items, var_37_0.callback)
		end,
		[GAME.PLAY_CHANGE_SKIN_OUT] = function(arg_38_0, arg_38_1)
			arg_38_0.viewComponent:SetEffectPanelVisible(false)
			arg_38_0.viewComponent:HidePanel(true)
			arg_38_0.viewComponent:PlayChangeSkinActionOut(arg_38_1:getBody())
		end,
		[GAME.PLAY_CHANGE_SKIN_IN] = function(arg_39_0, arg_39_1)
			arg_39_0.viewComponent:PlayChangeSkinActionIn(arg_39_1:getBody())
		end,
		[GAME.PLAY_CHANGE_SKIN_FINISH] = function(arg_40_0, arg_40_1)
			arg_40_0.viewComponent:SetEffectPanelVisible(true)
			arg_40_0.viewComponent:HidePanel(false)
		end,
		[GAME.CHANGE_SKIN_EXCHANGE] = function(arg_41_0, arg_41_1)
			local var_41_0 = arg_41_1:getBody()
			local var_41_1 = var_41_0.asmr and true or false
			local var_41_2 = arg_41_0.viewComponent:GetFlagShip()

			if arg_41_0.viewComponent then
				arg_41_0.viewComponent:UpdateFlagShip(var_41_2, var_41_0)
			end

			arg_41_0.viewComponent:AsmrTurning(var_41_1)
		end,
		[MusicPlayer.NO_PLAY_MUSIC_NOTIFICATION] = function(arg_42_0, arg_42_1)
			arg_42_0.viewComponent:CheckAndReplayBgm()
		end,
		[NewMainMediator.FOLD_PANEL] = function(arg_43_0, arg_43_1)
			arg_43_0.viewComponent:FoldPanels(arg_43_1:getBody())
		end,
		[NewMainMediator.HIDE_PANEL] = function(arg_44_0, arg_44_1)
			local var_44_0 = arg_44_1:getBody()

			arg_44_0.viewComponent:HidePanel(var_44_0.flag, var_44_0.content)
		end,
		[GAME.SERIES_GUIDE_END] = function(arg_45_0, arg_45_1)
			MainAwakeGuideSequence.New():Execute(function()
				return
			end)
		end,
		[var_0_0.DEBUG_BATTLE_LOOP] = function(arg_47_0, arg_47_1)
			local var_47_0 = arg_47_1:getBody()

			arg_47_0:BuildDebugBattleLoop(var_47_0)
		end,
		[GAME.REMOVE_LAYERS] = function(arg_48_0, arg_48_1)
			local var_48_0 = arg_48_1:getBody().context

			arg_48_0.viewComponent:emit(NewMainMediator.REMOVE_LAYERS, arg_48_1:getBody())
		end,
		[GAME.STORY_BEGIN] = function(arg_49_0, arg_49_1)
			arg_49_0.viewComponent:emit(NewMainScene.STORY_BEGIN)
		end,
		[GAME.STORY_END] = function(arg_50_0, arg_50_1)
			arg_50_0.viewComponent:emit(NewMainScene.STORY_END)
		end,
		[PlayerProxy.UPDATED] = function(arg_51_0, arg_51_1)
			arg_51_0.viewComponent:OnPlayerUpdated()
		end,
		[ActivityPageSyncCommand.PAGE_ADD] = function(arg_52_0, arg_52_1)
			arg_52_0.viewComponent:OnActivityEntranceChanged()
		end,
		[ActivityPageSyncCommand.PAGE_REMOVE] = function(arg_53_0, arg_53_1)
			arg_53_0.viewComponent:OnActivityEntranceChanged()
		end,
		[GAME.END_REFLUX_CG] = function(arg_54_0, arg_54_1)
			arg_54_0.viewComponent:ShowOrHideBtnEffect(true)
		end,
		[GAME.START_REFLUX_CG] = function(arg_55_0, arg_55_1)
			arg_55_0.viewComponent:ShowOrHideBtnEffect(false)
		end,
		[ActivityProxy.UPDATED_TIP] = function(arg_56_0, arg_56_1)
			arg_56_0.viewComponent:emit(MainBaseActivityBtn.UPDATED_TIP)
		end,
		[MiniGameProxy.ON_HUB_DATA_UPDATE] = function(arg_57_0, arg_57_1)
			local var_57_0 = arg_57_0.viewComponent:GetFlagShip()

			if arg_57_0.viewComponent.theme and arg_57_0.viewComponent.theme:IsLoaded() then
				arg_57_0.viewComponent.theme:Refresh(var_57_0)
			end
		end,
		[GAME.CRUSING_CMD_DONE] = function(arg_58_0, arg_58_1)
			local var_58_0 = arg_58_1:getBody()
			local var_58_1 = var_58_0.awards
			local var_58_2 = var_58_0.callback

			arg_58_0.viewComponent:emit(BaseUI.ON_ACHIEVE, var_58_1, var_58_2)
		end
	}
end

function var_0_0.BuildDebugBattleLoop(arg_59_0, arg_59_1)
	local var_59_0 = {}

	table.insert(var_59_0, function(arg_60_0)
		arg_59_0:sendNotification(GAME.SEND_CMD_GM_VALID, function(arg_61_0)
			if arg_61_0 then
				arg_60_0()
			end
		end)
	end)
	seriesAsync(var_59_0, function()
		local var_62_0 = {}

		for iter_62_0, iter_62_1 in arg_59_1:gmatch("%s+(%S+)") do
			table.insert(var_62_0, iter_62_0)
		end

		local var_62_1 = {
			loopCount = tonumber(var_62_0[2]),
			loopStages = underscore.rest(var_62_0, 3),
			tempList = {}
		}

		_G.InDebugBattleLoop = var_62_1

		arg_59_0.viewComponent:CheckDebugBattleLoop()
	end)
end

return var_0_0
