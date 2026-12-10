local var_0_0 = class("BeachGuardAsset")

var_0_0.card_asset_path = "beachguardgameassets/char_icon"
var_0_0.cardQ_asset_path = "beachguardgameassets/char_Qicon"
var_0_0.map_asset_path = "beachguardgameassets/map"
var_0_0.char_asset_path = "beachguardgameassets/char"
var_0_0.bullet_asset_path = "beachguardgameassets/bullet"
var_0_0.effect_asset_path = "beachguardgameassets/effect"

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0._tf = arg_2_1
end

function var_0_0.getCardIcon(arg_3_0)
	return LoadSprite(BeachGuardAsset.card_asset_path, arg_3_0)
end

function var_0_0.getCardQIcon(arg_4_0)
	return LoadSprite(BeachGuardAsset.cardQ_asset_path, arg_4_0)
end

function var_0_0.getBeachMap(arg_5_0)
	return LoadSprite(BeachGuardAsset.map_asset_path, arg_5_0)
end

var_0_0.requestList = {}

function var_0_0.getChar(arg_6_0)
	local var_6_0

	table.insert(var_0_0.requestList, self:GetLoader():GetPrefab(BeachGuardAsset.char_asset_path, arg_6_0, false, function(arg_7_0)
		var_6_0 = arg_7_0
	end))

	return tf(var_6_0)
end

function var_0_0.getBullet(arg_8_0)
	local var_8_0

	table.insert(var_0_0.requestList, self:GetLoader():GetPrefab(BeachGuardAsset.bullet_asset_path, arg_8_0, false, function(arg_9_0)
		var_8_0 = arg_9_0
		GetOrAddComponent(var_8_0, typeof(CanvasGroup)).blocksRaycasts = false
	end))

	return tf(var_8_0)
end

function var_0_0.getEffect(arg_10_0)
	local var_10_0

	table.insert(var_0_0.requestList, self:GetLoader():GetPrefab(BeachGuardAsset.effect_asset_path, arg_10_0, false, function(arg_11_0)
		var_10_0 = arg_11_0
		GetOrAddComponent(var_10_0, typeof(CanvasGroup)).blocksRaycasts = false
	end))

	return tf(var_10_0)
end

function var_0_0.clear()
	for iter_12_0, iter_12_1 in ipairs(var_0_0.requestList) do
		self:GetLoader():CancelRequest(iter_12_1)
	end

	var_0_0.requestList = {}
end

return var_0_0
