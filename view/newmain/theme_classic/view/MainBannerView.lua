local var_0_0 = class("MainBannerView", import("...base.MainBaseView"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2)

	arg_1_0.scrollSnap = BannerScrollRect.New(findTF(arg_1_1, "mask/content"), findTF(arg_1_1, "dots"))
	arg_1_0.downloadmgr = BulletinBoardMgr.Inst
	arg_1_0.rawImages = {}
	arg_1_0.imageTrs = {}
end

function var_0_0.Init(arg_2_0)
	local var_2_0 = getProxy(ActivityProxy):getBannerDisplays()

	arg_2_0:UpdateItems(var_2_0)

	arg_2_0.banners = var_2_0 or {}
end

function var_0_0.Refresh(arg_3_0)
	if not arg_3_0.banners then
		return
	end

	local var_3_0 = getProxy(ActivityProxy):getBannerDisplays()

	if #arg_3_0.banners ~= #var_3_0 or _.any(var_3_0, function(arg_4_0)
		return not table.contains(arg_3_0.banners, arg_4_0)
	end) then
		arg_3_0:Clear()
		arg_3_0:Init()
	else
		arg_3_0.scrollSnap:Resume()
	end
end

function var_0_0.UpdateItems(arg_5_0, arg_5_1)
	for iter_5_0 = 0, #arg_5_1 - 1 do
		local var_5_0 = arg_5_1[iter_5_0 + 1]
		local var_5_1 = arg_5_0.scrollSnap:AddChild()

		arg_5_0:UpdateItemImage(var_5_0, var_5_1)

		local var_5_2 = var_5_0.type == 3 and tonumber(var_5_0.param) == nil and getProxy(ActivityProxy):readyToAchieveByType(ActivityConst.ACTIVITY_TYPE_LEVELAWARD)

		setActive(findTF(var_5_1, "red"), var_5_2)
		onButton(arg_5_0, var_5_1, function()
			arg_5_0:Tracking(var_5_0.id)
			MainBaseActivityBtn.Skip(arg_5_0, var_5_0)
		end, SFX_MAIN)
	end

	arg_5_0.scrollSnap:SetUp()
end

function var_0_0.GetItemPicPath(arg_7_0, arg_7_1)
	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		local var_7_0 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_7_1 = arg_7_1.pic_hx or {}

		if #var_7_1 <= 0 then
			return arg_7_1.pic
		end

		local var_7_2 = _.detect(var_7_1, function(arg_8_0)
			return arg_8_0[1] == var_7_0
		end)

		if not var_7_2 then
			return arg_7_1.pic
		end

		do return var_7_2[2] or arg_7_1.pic end
		return
	end

	return arg_7_1.pic
end

function var_0_0.UpdateItemImage(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = arg_9_2:Find("texture")
	local var_9_1 = arg_9_2:Find("image")
	local var_9_2 = arg_9_0:GetItemPicPath(arg_9_1)
	local var_9_3 = StringStartsWith(var_9_2, "https://") or StringStartsWith(var_9_2, "http://")

	setActive(var_9_0, var_9_3)
	setActive(var_9_1, not var_9_3)

	if var_9_3 then
		arg_9_0.downloadmgr:GetTexture("main_banner", "1", var_9_2, UnityEngine.Events.UnityAction_UnityEngine_Texture(function(arg_10_0)
			if arg_9_0.exited or IsNil(var_9_0) then
				return
			end

			local var_10_0 = var_9_0:GetComponent(typeof(RawImage))

			var_10_0.texture = arg_10_0

			table.insert(arg_9_0.rawImages, var_10_0)
		end))
	else
		arg_9_0:ReturnItemPrefabCache(var_9_1)

		if HXSet.isHx() and checkABExist(var_9_2 .. "_hx") then
			var_9_2 = var_9_2 .. "_hx"
		end

		arg_9_0:GetLoader():RegisterInst(var_9_1, arg_9_0:GetLoader():GetPrefab("MainUIBanner/" .. var_9_2, "", true, function(arg_11_0)
			setParent(arg_11_0.transform, var_9_1)
			onNextTick(function()
				arg_9_0:LayoutBannerItem(arg_11_0)
			end)

			local var_11_0 = arg_11_0.transform:Find("Text")
			local var_11_1 = arg_9_0:IsImpactFont(var_11_0)

			setText(var_11_0, arg_9_0:GetBannerShowTimeStr(arg_9_1, var_11_1))
		end))
	end

	arg_9_0.imageTrs[var_9_1] = true
end

function var_0_0.IsImpactFont(arg_13_0, arg_13_1)
	return arg_13_1:GetComponent(typeof(Text)).font.name == pg.FontMgr.FONT_NAME_IMPACT
end

function var_0_0.LayoutBannerItem(arg_14_0, arg_14_1)
	arg_14_1.transform.localScale = Vector3(1, 1, 1)
	arg_14_1.transform.anchorMin = Vector2.zero
	arg_14_1.transform.anchorMax = Vector2.one
	arg_14_1.transform.offsetMin = Vector2.zero
	arg_14_1.transform.offsetMax = Vector2.zero
end

function var_0_0.WhenRecycleBanner(arg_15_0, arg_15_1)
	return
end

function var_0_0.ReturnItemPrefabCache(arg_16_0, arg_16_1)
	eachChild(arg_16_1, function(arg_17_0)
		arg_16_0:WhenRecycleBanner(arg_17_0.gameObject)
	end)
	arg_16_0:GetLoader():RemoveInst(arg_16_1)
end

local function var_0_1(arg_18_0)
	if arg_18_0.time == "stop" then
		return true
	end

	if arg_18_0.param[1] == "scene get boat" and arg_18_0.param[2].projectName == "new" then
		return true
	end

	if arg_18_0.param[1] == "scene charge" and arg_18_0.param[2].wrap == 2 then
		return true
	end

	if arg_18_0.param[1] == "scene shop" and arg_18_0.param[2].wrap == "shopstreet" then
		return true
	end

	return false
end

function var_0_0.GetBannerShowTimeStr(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = ""

	if var_0_1(arg_19_1) then
		local var_19_1 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if var_19_1 then
			var_19_0 = var_19_1:GetActivityTimeDescByBanner(arg_19_1.id, arg_19_2)
		end
	end

	return var_19_0
end

function var_0_0.Tracking(arg_20_0, arg_20_1)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildTouchBanner(arg_20_1))
end

function var_0_0.GetDirection(arg_21_0)
	return Vector2(1, 0)
end

function var_0_0.Disable(arg_22_0)
	arg_22_0.scrollSnap:Pause()
end

function var_0_0.Clear(arg_23_0)
	arg_23_0.scrollSnap:Reset()
end

function var_0_0.Dispose(arg_24_0)
	var_0_0.super.Dispose(arg_24_0)

	for iter_24_0, iter_24_1 in ipairs(arg_24_0.rawImages) do
		iter_24_1.texture = nil
	end

	arg_24_0.rawImages = nil

	for iter_24_2, iter_24_3 in pairs(arg_24_0.imageTrs) do
		arg_24_0:ReturnItemPrefabCache(iter_24_2)
	end

	arg_24_0.imageTrs = nil

	arg_24_0:Clear()
	arg_24_0.scrollSnap:Dispose()

	arg_24_0.scrollSnap = nil
	arg_24_0.exited = true
	arg_24_0.downloadmgr = nil
end

return var_0_0
