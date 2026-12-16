local var_0_0 = class("PlayerVitaeMediator", import("..base.ContextMediator"))

var_0_0.CHANGE_SKIN = "PlayerVitaeMediator:CHANGE_SKIN"
var_0_0.ON_ATTIRE = "PlayerVitaeMediator:ON_ATTIRE"
var_0_0.CHANGE_MANIFESTO = "PlayerVitaeMediator:CHANGE_MANIFESTO"
var_0_0.ON_CHANGE_PLAYER_NAME = "PlayerVitaeMediator:ON_CHANGE_PLAYER_NAME"
var_0_0.CHANGE_PAINTS = "PlayerVitaeMediator:CHANGE_PAINTS"
var_0_0.CHANGE_PAINT = "PlayerVitaeMediator:CHANGE_PAINT"
var_0_0.CHANGE_RANDOM_SETTING = "PlayerVitaeMediator:CHANGE_RANDOM_SETTING"
var_0_0.GO_SCENE = "PlayerVitaeMediator:GO_SCENE"
var_0_0.ON_SWITCH_RANDOM_FLAG_SHIP_BTN = "PlayerVitaeMediator:ON_SWITCH_RANDOM_FLAG_SHIP_BTN"
var_0_0.OPEN_CRYPTOLALIA = "PlayerVitaeMediator:OPEN_CRYPTOLALIA"
var_0_0.ON_SEL_EDUCATE_CHAR = "PlayerVitaeMediator:ON_SEL_EDUCATE_CHAR"
var_0_0.ON_SEL_CG_CHAR = "PlayerVitaeMediator:ON_SEL_CG_CHAR"
var_0_0.ON_GET_LOVE_LETTER_MAIL = "PlayerVitaeMediator.ON_GET_LOVE_LETTER_MAIL"

function var_0_0.register(arg_1_0)
	arg_1_0:bind(var_0_0.ON_SEL_EDUCATE_CHAR, function(arg_2_0)
		arg_1_0:addSubLayers(Context.New({
			mediator = EducateCharDockMediator,
			viewComponent = EducateCharDockScene,
			data = {
				OnSelected = function(arg_3_0)
					arg_1_0:sendNotification(GAME.CHANGE_EDUCATE, {
						id = arg_3_0
					})
				end
			}
		}))
	end)
	arg_1_0:bind(var_0_0.ON_SEL_CG_CHAR, function(arg_4_0)
		arg_1_0:addSubLayers(Context.New({
			mediator = CGPaintingCollectionMediator,
			viewComponent = CGPaintingCollectionScene,
			data = {
				OnSelected = function(arg_5_0)
					return
				end
			}
		}))
	end)
	arg_1_0:bind(var_0_0.ON_GET_LOVE_LETTER_MAIL, function(arg_6_0, arg_6_1)
		arg_1_0:sendNotification(GAME.ACCEPT_LOVE_LETTER_MAIL, {
			activity_id = arg_6_1
		})
	end)
	arg_1_0:bind(var_0_0.OPEN_CRYPTOLALIA, function(arg_7_0, arg_7_1)
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.CRYPTOLALIA, {
			groupId = arg_7_1
		})
	end)
	arg_1_0:bind(var_0_0.ON_SWITCH_RANDOM_FLAG_SHIP_BTN, function(arg_8_0, arg_8_1)
		arg_1_0:sendNotification(GAME.RANDOM_FLAG_SHIP, {
			isOn = arg_8_1
		})
	end)
	arg_1_0:bind(var_0_0.GO_SCENE, function(arg_9_0, arg_9_1, arg_9_2)
		arg_1_0:sendNotification(GAME.GO_SCENE, arg_9_1, arg_9_2)
	end)
	arg_1_0:bind(var_0_0.CHANGE_RANDOM_SETTING, function(arg_10_0, arg_10_1)
		arg_1_0:sendNotification(GAME.CHANGE_RANDOM_SHIP_AND_SKIN_SETTING, arg_10_1)
	end)
	arg_1_0:bind(var_0_0.CHANGE_SKIN, function(arg_11_0, arg_11_1)
		arg_1_0:addSubLayers(Context.New({
			mediator = SwitchSkinMediator,
			viewComponent = SwitchSkinLayer,
			data = {
				shipVO = arg_11_1
			}
		}))
	end)
	arg_1_0:bind(var_0_0.CHANGE_PAINTS, function(arg_12_0, arg_12_1, arg_12_2)
		arg_1_0:sendNotification(GAME.CHANGE_PLAYER_ICON, {
			after = arg_12_1,
			callback = arg_12_2
		})
	end)
	arg_1_0:bind(var_0_0.ON_CHANGE_PLAYER_NAME, function(arg_13_0, arg_13_1)
		arg_1_0:sendNotification(GAME.CHANGE_PLAYER_NAME, {
			name = arg_13_1
		})
	end)
	arg_1_0:bind(var_0_0.ON_ATTIRE, function()
		arg_1_0:sendNotification(GAME.GO_SCENE, SCENE.ATTIRE)
	end)
	arg_1_0:bind(var_0_0.CHANGE_MANIFESTO, function(arg_15_0, arg_15_1)
		arg_1_0:sendNotification(GAME.CHANGE_PLAYER_MANIFESTO, {
			manifesto = arg_15_1
		})
	end)
	arg_1_0:bind(var_0_0.CHANGE_PAINT, function(arg_16_0, arg_16_1)
		local var_16_0 = {}
		local var_16_1 = getProxy(PlayerProxy):getRawData()
		local var_16_2 = var_16_1:GetShipPhantomMarks()

		if arg_16_1 then
			table.removebyvalue(var_16_2, arg_16_1:GetShipPhantomMark())
		end

		arg_1_0.contextData.showSelectCharacters = true

		local var_16_3, var_16_4 = PlayerVitaeShipsPage.GetSlotMaxCnt()
		local var_16_5 = {
			callbackQuit = true,
			selectedMax = var_16_4,
			hideTagFlags = ShipStatus.TAG_HIDE_ADMIRAL,
			selectedIds = var_16_0,
			selectedMarks = var_16_2,
			ignoredIds = {},
			onSelected = function(arg_17_0, arg_17_1)
				local var_17_0 = arg_1_0:ReSortShipIds(var_16_1:GetShipPhantomMarks(), arg_17_0)

				arg_1_0.contextData.showSelectCharacters = false

				arg_1_0:sendNotification(GAME.CHANGE_PLAYER_ICON, {
					after = var_17_0,
					callback = arg_17_1
				})
			end
		}

		arg_1_0:addSubLayers(Context.New({
			viewComponent = PlayerVitaeDockyardScene,
			mediator = DockyardMediator,
			data = var_16_5
		}))
	end)
end

function var_0_0.ReSortShipIds(arg_18_0, arg_18_1, arg_18_2)
	local var_18_0 = {}

	for iter_18_0, iter_18_1 in ipairs({
		{
			arg_18_1,
			-1
		},
		{
			arg_18_2,
			1
		}
	}) do
		local var_18_1, var_18_2 = unpack(iter_18_1)

		for iter_18_2, iter_18_3 in ipairs(var_18_1) do
			var_18_0[iter_18_3] = defaultValue(var_18_0[iter_18_3], 0) + var_18_2
		end
	end

	local var_18_3 = {}
	local var_18_4 = 1
	local var_18_5 = 1

	while #var_18_3 < #arg_18_2 do
		while var_18_4 <= #arg_18_1 and var_18_0[arg_18_1[var_18_4]] == 0 do
			table.insert(var_18_3, arg_18_1[var_18_4])

			var_18_4 = var_18_4 + 1
		end

		var_18_4 = var_18_4 + 1

		while var_18_5 <= #arg_18_2 and var_18_0[arg_18_2[var_18_5]] == 0 do
			var_18_5 = var_18_5 + 1
		end

		if arg_18_2[var_18_5] then
			table.insert(var_18_3, arg_18_2[var_18_5])

			var_18_5 = var_18_5 + 1
		end
	end

	return var_18_3
end

function var_0_0.listNotificationInterests(arg_19_0)
	return {
		GAME.CHANGE_PLAYER_NAME_DONE,
		SetShipSkinCommand.SKIN_UPDATED,
		GAME.UPDATE_SKINCONFIG,
		GAME.CHANGE_PLAYER_ICON_DONE,
		PaintingGroupConst.NotifyPaintingDownloadFinish,
		GAME.CHANGE_EDUCATE_DONE,
		GAME.CLEAR_EDUCATE_TIP,
		GAME.CHANGE_SKIN_UPDATE,
		GAME.ACCEPT_LOVE_LETTER_MAIL_DONE,
		PlayerProxy.UPDATED
	}
end

function var_0_0.handleNotification(arg_20_0, arg_20_1)
	local var_20_0 = arg_20_1:getName()
	local var_20_1 = arg_20_1:getBody()

	if var_20_0 == GAME.CHANGE_PLAYER_NAME_DONE then
		arg_20_0.viewComponent:OnPlayerNameChange()
	elseif var_20_0 == SetShipSkinCommand.SKIN_UPDATED then
		arg_20_0.viewComponent:OnShipSkinChanged(var_20_1.ship:GetShipPhantomMark())
	elseif var_20_0 == GAME.UPDATE_SKINCONFIG then
		arg_20_0.viewComponent:ReloadPanting(var_20_1.skinId)
	elseif var_20_0 == GAME.CHANGE_PLAYER_ICON_DONE then
		arg_20_0.viewComponent:RefreshShips()
	elseif var_20_0 == PaintingGroupConst.NotifyPaintingDownloadFinish then
		arg_20_0.viewComponent:updateSwitchSkinBtnTag()

		if arg_20_0.viewComponent.shipsPage and arg_20_0.viewComponent.shipsPage:GetLoaded() then
			arg_20_0.viewComponent.shipsPage:UpdateCardPaintingTag()
		end
	elseif var_20_0 == GAME.CHANGE_EDUCATE_DONE then
		arg_20_0.viewComponent:UpdatePainting(true)

		if arg_20_0.viewComponent.shipsPage and arg_20_0.viewComponent.shipsPage:GetLoaded() then
			arg_20_0.viewComponent.shipsPage:UpdateEducateChar()
		end
	elseif var_20_0 == GAME.CLEAR_EDUCATE_TIP then
		if arg_20_0.viewComponent.shipsPage and arg_20_0.viewComponent.shipsPage:GetLoaded() then
			arg_20_0.viewComponent.shipsPage:UpdateEducateCharTrTip()
		end
	elseif var_20_0 == GAME.CHANGE_SKIN_UPDATE then
		arg_20_0.viewComponent:OnShipSkinChanged(var_20_1)
		arg_20_0.viewComponent:RefreshShips()
		arg_20_0.viewComponent:UpdatePainting(true)
	elseif var_20_0 == GAME.ACCEPT_LOVE_LETTER_MAIL_DONE then
		if arg_20_0.viewComponent.shipsPage and arg_20_0.viewComponent.shipsPage:GetLoaded() then
			arg_20_0.viewComponent.shipsPage:UpdateGetMailBtn()
		end
	elseif var_20_0 == PlayerProxy.UPDATED then
		arg_20_0.viewComponent:RefreshShips()
	end
end

return var_0_0
