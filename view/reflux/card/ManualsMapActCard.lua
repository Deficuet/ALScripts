local var_0_0 = class("ManualsMapActCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0._go = arg_2_1
	arg_2_0._tf = arg_2_1.transform
	arg_2_0.goBtn = arg_2_0._tf:Find("go")
	arg_2_0.gotTF = arg_2_0._tf:Find("got")
	arg_2_0.maskTF = arg_2_0._tf:Find("mask")
	arg_2_0.bannerTF = arg_2_0._tf:Find("banner")
	arg_2_0.limitTF = arg_2_0._tf:Find("limit")
	arg_2_0.permanentTF = arg_2_0._tf:Find("permanent")
	arg_2_0.awardsTF = arg_2_0._tf:Find("award")

	setText(arg_2_0.awardsTF:Find("Text"), i18n("word_reward_preview"))
end

function var_0_0.ReturnBannerPrefab(arg_3_0)
	eachChild(arg_3_0.bannerTF, function(arg_4_0)
		setActive(arg_4_0:Find("Text"), true)
	end)
	arg_3_0:GetLoader():RemoveInst(arg_3_0.bannerTF)
end

function var_0_0.LoadBannerPrefab(arg_5_0, arg_5_1)
	local var_5_0 = pg.activity_banner[arg_5_1]

	if not var_5_0 then
		return
	end

	local var_5_1 = var_5_0.pic

	if HXSet.isHx() and checkABExist(var_5_1 .. "_hx") then
		var_5_1 = var_5_1 .. "_hx"
	end

	arg_5_0:ReturnBannerPrefab()
	arg_5_0:GetLoader():RegisterInst(arg_5_0.bannerTF, arg_5_0:GetLoader():GetPrefab("MainUIBanner/" .. var_5_1, "", true, function(arg_6_0)
		setParent(arg_6_0.transform, arg_5_0.bannerTF)

		arg_6_0.transform.localScale = Vector3(1, 1, 1)
		arg_6_0.transform.anchorMin = Vector2.zero
		arg_6_0.transform.anchorMax = Vector2.one
		arg_6_0.transform.offsetMin = Vector2.zero
		arg_6_0.transform.offsetMax = Vector2.zero

		setActive(arg_6_0.transform:Find("Text"), false)
	end))
end

function var_0_0.SetAwardClickFunc(arg_7_0, arg_7_1)
	arg_7_0.onAwardClick = arg_7_1
end

function var_0_0.Update(arg_8_0, arg_8_1)
	arg_8_0.data = arg_8_1
	arg_8_0.type = arg_8_1.type
	arg_8_0.config = arg_8_1.config

	local var_8_0 = arg_8_0.data.isFinished

	setActive(arg_8_0.gotTF, var_8_0)
	setActive(arg_8_0.maskTF, var_8_0)
	setActive(arg_8_0.goBtn, not var_8_0)
	setActive(arg_8_0.limitTF:Find("Image"), not var_8_0)
	setActive(arg_8_0.permanentTF:Find("Image"), not var_8_0)
	setActive(arg_8_0.limitTF, arg_8_0.type == RefluxSummaryView.TYPE.LIMIT_TIME)
	setActive(arg_8_0.permanentTF, arg_8_0.type == RefluxSummaryView.TYPE.RE_MAP)

	if arg_8_0.type == RefluxSummaryView.TYPE.LIMIT_TIME then
		local var_8_1 = arg_8_0.config.banner
		local var_8_2 = getProxy(ActivityProxy):getActivityById(arg_8_0.config.active_teamplate_id)

		setText(arg_8_0.limitTF:Find("title/Image/Text"), var_8_2:GetActivityTimeStr())
		arg_8_0:LoadBannerPrefab(var_8_1)
	elseif arg_8_0.type == RefluxSummaryView.TYPE.RE_MAP then
		arg_8_0:ReturnBannerPrefab()

		local var_8_3 = arg_8_0.config.bg

		setText(arg_8_0.permanentTF:Find("title/Image/Text"), arg_8_0.config.name)
		GetImageSpriteFromAtlasAsync("activitybanner/" .. var_8_3, "", arg_8_0.bannerTF)
	end

	local var_8_4 = arg_8_1.drops

	setActive(arg_8_0.awardsTF, #var_8_4 > 0)
	UIItemList.StaticAlign(arg_8_0.awardsTF:Find("view/list"), arg_8_0.awardsTF:Find("view/list/tpl"), #var_8_4, function(arg_9_0, arg_9_1, arg_9_2)
		if arg_9_0 == UIItemList.EventUpdate then
			local var_9_0 = var_8_4[arg_9_1 + 1]

			updateDrop(arg_9_2:Find("IconTpl"), var_9_0)
			onButton(arg_8_0, arg_9_2, function()
				existCall(arg_8_0.onAwardClick(var_9_0))
			end, SFX_PANEL)
			setActive(arg_9_2:Find("Mask"), RefluxSummaryView.IsDropGot(var_9_0))
		end
	end)
end

function var_0_0.Dispose(arg_11_0)
	arg_11_0:ReturnBannerPrefab()
	pg.DelegateInfo.Dispose(arg_11_0)
end

return var_0_0
