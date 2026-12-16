local var_0_0 = class("NewCgSkinLayer", import("..base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "NewCgSkinUI"
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.getResource(arg_3_0)
	local var_3_0 = arg_3_0.contextData.cg_list
	local var_3_1 = {
		CgSkin.GetCgPrint(var_3_0)
	}

	return table.insertto(var_3_1, var_0_0.super.getResource(arg_3_0))
end

function var_0_0.preload(arg_4_0, arg_4_1)
	if arg_4_1 then
		arg_4_1()
	end
end

function var_0_0.init(arg_5_0)
	arg_5_0.cgList = arg_5_0.contextData.cg_list
	arg_5_0.isInView = false
end

function var_0_0.didEnter(arg_6_0)
	arg_6_0._shake = arg_6_0._tf:Find("shake_panel")
	arg_6_0._shade = arg_6_0._tf:Find("shade")
	arg_6_0._bg = arg_6_0._shake:Find("bg")
	arg_6_0._staticBg = arg_6_0._bg:Find("static_bg")
	arg_6_0._paintingTF = arg_6_0._shake:Find("paint")
	arg_6_0._left = arg_6_0._shake:Find("left_panel")
	arg_6_0._right = arg_6_0._shake:Find("right_panel")
	arg_6_0._viewBtn = arg_6_0._left:Find("view_btn")
	arg_6_0._shareBtn = arg_6_0._left:Find("share_btn")
	arg_6_0.clickTF = arg_6_0._shake:Find("click")

	onButton(arg_6_0, arg_6_0._viewBtn, function()
		arg_6_0:paintView()
	end, SFX_PANEL)
	onButton(arg_6_0, arg_6_0.clickTF, function()
		if arg_6_0.isInView then
			arg_6_0:paintView()

			return
		end

		if arg_6_0.isLoading then
			return
		end

		if arg_6_0.cgIndex <= #arg_6_0.cgList then
			arg_6_0:SetCgSkin(arg_6_0.cgList[arg_6_0.cgIndex])

			return
		end

		arg_6_0:closeView()
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():OverlayPanel(arg_6_0._tf)

	arg_6_0.cgIndex = 1

	arg_6_0:SetCgSkin(arg_6_0.cgList[arg_6_0.cgIndex])
end

function var_0_0.SetCgSkin(arg_9_0, arg_9_1)
	if arg_9_0.isLoading then
		return
	end

	arg_9_0:clearPainting()

	arg_9_0.cg = GetOrAddComponent(arg_9_0._tf, typeof(CanvasGroup))
	arg_9_0.cg.alpha = 0

	local var_9_0 = pg.ship_skin_illustration[arg_9_1]
	local var_9_1 = var_9_0.prefab
	local var_9_2 = var_9_0.name
	local var_9_3 = var_9_0.name_illustration

	arg_9_0:shadeEffect()
	arg_9_0:loadingPainting(var_9_1)
	setText(findTF(arg_9_0._right, "name_card/ship_name"), var_9_2)
	setText(findTF(arg_9_0._right, "name_card/cg_name"), var_9_3)

	arg_9_0.cgIndex = arg_9_0.cgIndex + 1
end

function var_0_0.clearPainting(arg_10_0)
	if arg_10_0.paintingName then
		arg_10_0:GetLoader():RemoveInst(findTF(arg_10_0._paintingTF, "fitter"))

		arg_10_0.paintingGo = nil
		arg_10_0.paintingName = nil
	end
end

function var_0_0.shadeEffect(arg_11_0)
	local var_11_0 = LoadAny("ui/getrole", "", typeof(GameObject))

	var_11_0.layer = LayerMask.NameToLayer("UI")
	var_11_0.transform.localPosition = Vector3(0, 0, -10)

	setParent(var_11_0, arg_11_0._tf, false)
	setActive(var_11_0, false)
	onNextTick(function()
		setActive(var_11_0, true)
		setActive(arg_11_0._shade, false)
	end)

	arg_11_0.cg.alpha = 1
	arg_11_0._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)

	onButton(arg_11_0, arg_11_0._shareBtn, function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewSkin)
	end, SFX_PANEL)
end

function var_0_0.loadingPainting(arg_14_0, arg_14_1)
	arg_14_0.isLoading = true

	local var_14_0 = findTF(arg_14_0._paintingTF, "fitter")
	local var_14_1 = GetOrAddComponent(var_14_0, "PaintingScaler")

	var_14_1.FrameName = "mainNormal"
	var_14_1.Tween = 1

	local var_14_2 = arg_14_1

	pg.UIMgr.GetInstance():LoadingOn()
	arg_14_0:GetLoader():GetPaintingPrefab({
		arg_14_0._paintingTF,
		arg_14_1,
		"mainNormal"
	}, true, function(arg_15_0)
		pg.UIMgr.GetInstance():LoadingOff()
		ShipExpressionHelper.SetExpression(arg_15_0, var_14_2)
		setActive(arg_15_0, false)
		setActive(arg_15_0, true)

		arg_14_0.paintingName = arg_14_1
		arg_14_0.paintingGo = arg_15_0
		arg_14_0.isLoading = false
	end)
end

function var_0_0.paintView(arg_16_0)
	arg_16_0.isInView = not arg_16_0.isInView

	setActive(arg_16_0._right, not arg_16_0.isInView)
	setActive(arg_16_0._left, not arg_16_0.isInView)
end

function var_0_0.onBackPressed(arg_17_0)
	if arg_17_0.isLoading then
		return
	end

	triggerButton(arg_17_0.clickTF)
end

function var_0_0.recyclePainting(arg_18_0)
	return
end

function var_0_0.willExit(arg_19_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_19_0._tf)
end

return var_0_0
