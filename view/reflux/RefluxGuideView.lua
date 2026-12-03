local var_0_0 = class("RefluxGuideView", import("..base.BaseSubView"))

var_0_0.MODE = {
	EXERCISE = "exercise",
	MINIGAME = "minigame",
	BUILD_LIMIT = "build_limit",
	BUILD = "build",
	CRUISE = "cruise",
	TECHNOLOGY = "technology",
	EQUIPMENT = "equipment",
	SKIN_SHOP = "skin_shop",
	DAILY_BATTLE = "daily_battle",
	WORLD = "world",
	MAIN = "main",
	TRADE = "trade",
	NAVAL_ACADEMY = "naval_academy"
}

function var_0_0.getUIName(arg_1_0)
	return "RefluxGuideUI"
end

function var_0_0.OnLoaded(arg_2_0)
	return
end

function var_0_0.OnInit(arg_3_0)
	arg_3_0:BindMode(var_0_0.MODE.DAILY_BATTLE, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.DAILYLEVEL)
	end)
	arg_3_0:BindMode(var_0_0.MODE.BUILD_LIMIT, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD
		})
	end)
	arg_3_0:BindMode(var_0_0.MODE.BUILD, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD
		})
	end)

	local var_3_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1)
	local var_3_1 = #var_3_0 > 0

	setActive(arg_3_0:GetModeTF(var_0_0.MODE.BUILD_LIMIT), var_3_1)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.BUILD), not var_3_1)

	if var_3_1 then
		local var_3_2 = var_3_0[1]:getConfig("config_client").buildship_tip
		local var_3_3 = var_3_2 and HXSet.hxLan(var_3_2) or ""

		setText(arg_3_0:GetModeTF(var_0_0.MODE.BUILD_LIMIT):Find("desc/Text"), var_3_3)
	end

	arg_3_0:BindMode(var_0_0.MODE.TRADE, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NEW_SHOP, {
			type = ShopConst.SHOP_TYPE.CHARGE,
			warp = ChargeScene.TYPE_DIAMOND
		})
	end)
	arg_3_0:BindMode(var_0_0.MODE.SKIN_SHOP, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end)

	local var_3_4 = getProxy(PlayerProxy):getRawData()
	local var_3_5 = var_3_4:getCardById(VipCard.MONTH)
	local var_3_6 = var_3_5 and not var_3_5:isExpire()

	setActive(arg_3_0:GetModeTF(var_0_0.MODE.TRADE), not var_3_6)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.SKIN_SHOP), var_3_6)
	arg_3_0:BindMode(var_0_0.MODE.EXERCISE, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MILITARYEXERCISE)
	end)
	arg_3_0:BindMode(var_0_0.MODE.TECHNOLOGY, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY)
	end)

	local var_3_7 = var_3_4.level >= 60

	setActive(arg_3_0:GetModeTF(var_0_0.MODE.EXERCISE), not var_3_7)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.TECHNOLOGY), var_3_7)
	arg_3_0:BindMode(var_0_0.MODE.MINIGAME, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GAME_HALL)
	end)
	arg_3_0:BindMode(var_0_0.MODE.EQUIPMENT, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPMENT_TRANSFORM)
	end)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.MINIGAME), not var_3_7)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.EQUIPMENT), var_3_7)
	arg_3_0:BindMode(var_0_0.MODE.CRUISE, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
	end)
	arg_3_0:BindMode(var_0_0.MODE.NAVAL_ACADEMY, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS)
	end)
	arg_3_0:BindMode(var_0_0.MODE.MAIN, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL)
	end)
	arg_3_0:BindMode(var_0_0.MODE.WORLD, function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
	end)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.MAIN), not var_3_7)
	setActive(arg_3_0:GetModeTF(var_0_0.MODE.WORLD), var_3_7)
end

function var_0_0.GetModeTF(arg_17_0, arg_17_1)
	return arg_17_0.uiModeContainer:Find(tostring(arg_17_1))
end

function var_0_0.BindMode(arg_18_0, arg_18_1, arg_18_2)
	local var_18_0 = arg_18_1 == var_0_0.MODE.DAILY_BATTLE
	local var_18_1 = arg_18_0:GetModeTF(arg_18_1)

	setActive(var_18_1:Find("title"), var_18_0)

	if var_18_0 then
		setText(var_18_1:Find("title/Text"), i18n("guide_" .. arg_18_1 .. "_subtitle"))
	end

	setText(var_18_1:Find("desc/Text"), i18n("guide_" .. arg_18_1 .. "_tips"))

	local var_18_2 = var_18_1:Find("go")

	onButton(arg_18_0, var_18_2, arg_18_2, SFX_PANEL)
end

function var_0_0.OnDestroy(arg_19_0)
	return
end

function var_0_0.updateOutline(arg_20_0)
	return
end

return var_0_0
