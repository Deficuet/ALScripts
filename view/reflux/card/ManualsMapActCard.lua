local var_0_0 = class("ManualsMapActCard")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	pg.DelegateInfo.New(arg_1_0)

	arg_1_0._go = arg_1_1
	arg_1_0._tf = arg_1_1.transform
	arg_1_0.goBtn = arg_1_0._tf:Find("go")
	arg_1_0.gotTF = arg_1_0._tf:Find("got")
	arg_1_0.maskTF = arg_1_0._tf:Find("mask")
	arg_1_0.bannerTF = arg_1_0._tf:Find("banner")
	arg_1_0.limitTF = arg_1_0._tf:Find("limit")
	arg_1_0.permanentTF = arg_1_0._tf:Find("permanent")
	arg_1_0.awardsTF = arg_1_0._tf:Find("award")
	arg_1_0.bannerPrefab = nil
	arg_1_0.bannerPrefabName = nil
	arg_1_0.bannerVersion = 0

	setText(arg_1_0.awardsTF:Find("Text"), i18n("word_reward_preview"))
end

function var_0_0.ReturnBannerPrefab(arg_2_0)
	if not arg_2_0.bannerPrefab then
		return
	end

	setActive(tf(arg_2_0.bannerPrefab):Find("Text"), true)
	pg.PoolMgr.GetInstance():ReturnPrefab("MainUIBanner/" .. arg_2_0.bannerPrefabName, "", arg_2_0.bannerPrefab)

	arg_2_0.bannerPrefab = nil
	arg_2_0.bannerPrefabName = nil
end

function var_0_0.LoadBannerPrefab(arg_3_0, arg_3_1)
	local var_3_0 = pg.activity_banner[arg_3_1]

	if not var_3_0 then
		return
	end

	local var_3_1 = var_3_0.pic

	if HXSet.isHx() and checkABExist(var_3_1 .. "_hx") then
		var_3_1 = var_3_1 .. "_hx"
	end

	arg_3_0.bannerVersion = arg_3_0.bannerVersion + 1

	local var_3_2 = arg_3_0.bannerVersion

	pg.PoolMgr.GetInstance():GetPrefab("MainUIBanner/" .. var_3_1, "", true, function(arg_4_0)
		if arg_3_0.disposed or var_3_2 ~= arg_3_0.bannerVersion then
			pg.PoolMgr.GetInstance():ReturnPrefab("MainUIBanner/" .. var_3_1, "", arg_4_0)

			return
		end

		arg_3_0:ReturnBannerPrefab()
		setParent(arg_4_0.transform, arg_3_0.bannerTF)

		arg_4_0.transform.localScale = Vector3(1, 1, 1)
		arg_4_0.transform.anchorMin = Vector2.zero
		arg_4_0.transform.anchorMax = Vector2.one
		arg_4_0.transform.offsetMin = Vector2.zero
		arg_4_0.transform.offsetMax = Vector2.zero
		arg_3_0.bannerPrefab = arg_4_0
		arg_3_0.bannerPrefabName = var_3_1

		setActive(tf(arg_3_0.bannerPrefab):Find("Text"), false)
	end)
end

function var_0_0.SetAwardClickFunc(arg_5_0, arg_5_1)
	arg_5_0.onAwardClick = arg_5_1
end

function var_0_0.Update(arg_6_0, arg_6_1)
	arg_6_0.data = arg_6_1
	arg_6_0.type = arg_6_1.type
	arg_6_0.config = arg_6_1.config

	local var_6_0 = arg_6_0.data.isFinished

	setActive(arg_6_0.gotTF, var_6_0)
	setActive(arg_6_0.maskTF, var_6_0)
	setActive(arg_6_0.goBtn, not var_6_0)
	setActive(arg_6_0.limitTF:Find("Image"), not var_6_0)
	setActive(arg_6_0.permanentTF:Find("Image"), not var_6_0)
	setActive(arg_6_0.limitTF, arg_6_0.type == RefluxSummaryView.TYPE.LIMIT_TIME)
	setActive(arg_6_0.permanentTF, arg_6_0.type == RefluxSummaryView.TYPE.RE_MAP)

	if arg_6_0.type == RefluxSummaryView.TYPE.LIMIT_TIME then
		local var_6_1 = arg_6_0.config.banner
		local var_6_2 = getProxy(ActivityProxy):getActivityById(arg_6_0.config.active_teamplate_id)

		setText(arg_6_0.limitTF:Find("title/Image/Text"), var_6_2:GetActivityTimeStr())
		arg_6_0:LoadBannerPrefab(var_6_1)
	elseif arg_6_0.type == RefluxSummaryView.TYPE.RE_MAP then
		arg_6_0.bannerVersion = arg_6_0.bannerVersion + 1

		arg_6_0:ReturnBannerPrefab()

		local var_6_3 = arg_6_0.config.bg

		setText(arg_6_0.permanentTF:Find("title/Image/Text"), arg_6_0.config.name)
		GetImageSpriteFromAtlasAsync("activitybanner/" .. var_6_3, "", arg_6_0.bannerTF)
	end

	local var_6_4 = arg_6_1.drops

	setActive(arg_6_0.awardsTF, #var_6_4 > 0)
	UIItemList.StaticAlign(arg_6_0.awardsTF:Find("view/list"), arg_6_0.awardsTF:Find("view/list/tpl"), #var_6_4, function(arg_7_0, arg_7_1, arg_7_2)
		if arg_7_0 == UIItemList.EventUpdate then
			local var_7_0 = var_6_4[arg_7_1 + 1]

			updateDrop(arg_7_2:Find("IconTpl"), var_7_0)
			onButton(arg_6_0, arg_7_2, function()
				existCall(arg_6_0.onAwardClick(var_7_0))
			end, SFX_PANEL)
			setActive(arg_7_2:Find("Mask"), RefluxSummaryView.ExistDrop(var_7_0))
		end
	end)
end

function var_0_0.Dispose(arg_9_0)
	arg_9_0.disposed = true
	arg_9_0.bannerVersion = arg_9_0.bannerVersion + 1

	arg_9_0:ReturnBannerPrefab()
	pg.DelegateInfo.Dispose(arg_9_0)
end

return var_0_0
