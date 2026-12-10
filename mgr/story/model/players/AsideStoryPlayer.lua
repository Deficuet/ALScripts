local var_0_0 = class("AsideStoryPlayer", import(".StoryPlayer"))

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	var_0_0.super.Ctor(arg_2_0, arg_2_1)

	arg_2_0.hrzList = UIItemList.New(arg_2_0.asidePanel:Find("aside"), arg_2_0.asidePanel:Find("aside/aside_txt_tpl"))
	arg_2_0.vetList = UIItemList.New(arg_2_0.asidePanel:Find("aside_2"), arg_2_0.asidePanel:Find("aside_2/aside_txt_tpl_2"))
	arg_2_0.leftBotomVetList = UIItemList.New(arg_2_0.asidePanel:Find("aside_3"), arg_2_0.asidePanel:Find("aside_3/aside_txt_tpl"))
	arg_2_0.centerWithFrameVetList = UIItemList.New(arg_2_0.asidePanel:Find("aside_4"), arg_2_0.asidePanel:Find("aside_4/aside_txt_tpl"))
	arg_2_0.centerWithFrameVetListMargin = UIItemList.New(arg_2_0.asidePanel:Find("aside_4_1"), arg_2_0.asidePanel:Find("aside_4_1/aside_txt_tpl"))
	arg_2_0.dataTxt = arg_2_0.asidePanel:Find("aside_sign_date")
	arg_2_0.meshImagePaintingContainer = arg_2_0.asidePanel:Find("actor_middle")
end

function var_0_0.OnReset(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	setActive(arg_3_0.asidePanel, true)
	setActive(arg_3_0.curtain, true)
	setActive(arg_3_0.hrzList.container, false)
	setActive(arg_3_0.vetList.container, false)
	setActive(arg_3_0.leftBotomVetList.container, false)
	setActive(arg_3_0.centerWithFrameVetList.container, false)
	setActive(arg_3_0.centerWithFrameVetListMargin.container, false)
	setActive(arg_3_0.actorPanel, false)

	arg_3_0.curtainCg.alpha = 1

	setText(arg_3_0.dataTxt, "")
	arg_3_3()
end

function var_0_0.OnInit(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	if arg_4_1:ShouldHideBGAlpha() then
		arg_4_0.color = arg_4_0.mainImg.color
		arg_4_0.mainImg.color = Color.New(1, 1, 1, 0)
	end

	local var_4_0 = {
		function(arg_5_0)
			arg_4_0:LoadPainting(arg_4_1, arg_5_0)
		end,
		function(arg_6_0)
			if arg_4_1:GetShowMode() == AsideStep.SHOW_MODE_DEFAUT then
				arg_4_0:PlayAside(arg_4_1, arg_6_0)
			else
				arg_4_0:PlayBubbleAside(arg_4_1, arg_6_0)
			end
		end,
		function(arg_7_0)
			arg_4_0:PlayDateSign(arg_4_1, arg_7_0)
		end
	}

	seriesAsync(var_4_0, arg_4_3)
end

function var_0_0.LoadPainting(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = arg_8_1:GetPainting()

	if not var_8_0 or var_8_0 == "" then
		arg_8_2()

		return
	end

	arg_8_0.paitingName = var_8_0

	arg_8_0:GetLoader():GetPaintingPrefab({
		arg_8_0.meshImagePaintingContainer,
		var_8_0,
		"duihua"
	}, true, function(arg_9_0)
		arg_8_0.rtPaint = arg_9_0

		arg_8_2()
	end)
end

function var_0_0.GetAsideList(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0

	if arg_10_1 == AsideStep.ASIDE_TYPE_HRZ then
		var_10_0 = arg_10_0.hrzList
	elseif arg_10_1 == AsideStep.ASIDE_TYPE_VEC then
		var_10_0 = arg_10_0.vetList
	elseif arg_10_1 == AsideStep.ASIDE_TYPE_LEFTBOTTOMVEC then
		var_10_0 = arg_10_0.leftBotomVetList
	elseif arg_10_1 == AsideStep.ASIDE_TYPE_CENTERWITHFRAME then
		if arg_10_2:ShouldUpdateMargin() then
			var_10_0 = arg_10_0.centerWithFrameVetListMargin
		else
			var_10_0 = arg_10_0.centerWithFrameVetList
		end
	end

	return var_10_0
end

function var_0_0.PlayAside(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0 = {}
	local var_11_1 = arg_11_0:GetAsideList(arg_11_1:GetAsideType(), arg_11_1)

	arg_11_0:UpdateLayoutPaddingAndSpacing(arg_11_1, var_11_1.container)

	local var_11_2 = Mathf.Sign(var_11_1.container.localScale.x)

	setActive(var_11_1.container, true)

	local var_11_3 = arg_11_1:GetSequence()

	var_11_1:make(function(arg_12_0, arg_12_1, arg_12_2)
		if arg_12_0 == UIItemList.EventUpdate then
			local var_12_0 = var_11_3[arg_12_1 + 1]
			local var_12_1 = HXSet.hxLan(var_12_0[1])
			local var_12_2 = var_12_0[2]

			setText(arg_12_2, var_12_1)

			local var_12_3 = GetOrAddComponent(arg_12_2, typeof(CanvasGroup))

			var_12_3.alpha = 0

			table.insert(var_11_0, function(arg_13_0)
				arg_11_0:TweenValueForcanvasGroup(var_12_3, 0, 1, arg_11_1.sequenceSpd or 1, var_12_2, arg_13_0)
			end)

			if var_11_2 ~= Mathf.Sign(arg_12_2.localScale.x) then
				arg_12_2.localScale = Vector3(var_11_2 * arg_12_2.localScale.x, arg_12_2.localScale.y, 1)
			end
		end
	end)
	var_11_1:align(#var_11_3)
	parallelAsync(var_11_0, arg_11_2)
end

function var_0_0.PlayBubbleAside(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = arg_14_0:GetAsideList(arg_14_1:GetAsideType(), arg_14_1)

	arg_14_0:UpdateLayoutPaddingAndSpacing(arg_14_1, var_14_0.container)

	local var_14_1 = Mathf.Sign(var_14_0.container.localScale.x)
	local var_14_2 = arg_14_1:GetSequence()

	setActive(var_14_0.container, true)

	for iter_14_0 = var_14_0.container.childCount, 1, -1 do
		local var_14_3 = var_14_0.container:GetChild(iter_14_0 - 1)

		if var_14_3 ~= var_14_0.item then
			Object.Destroy(var_14_3.gameObject)
		end
	end

	local var_14_4 = {}
	local var_14_5 = 0

	for iter_14_1 = 1, #var_14_2 do
		table.insert(var_14_4, function(arg_15_0)
			local var_15_0 = cloneTplTo(var_14_0.item, var_14_0.container, iter_14_1)

			setText(var_15_0, HXSet.hxLan(var_14_2[iter_14_1][1]))

			local var_15_1 = GetOrAddComponent(var_15_0, typeof(Typewriter))

			function var_15_1.endFunc()
				arg_15_0()
			end

			var_15_1:setSpeed(arg_14_1:GetTypewriterSpeed())
			var_15_1:Play()
		end)
	end

	seriesAsync(var_14_4, arg_14_2)
end

function var_0_0.UpdateLayoutPaddingAndSpacing(arg_17_0, arg_17_1, arg_17_2)
	local var_17_0 = arg_17_1:ShouldUpdateSpacing()
	local var_17_1 = arg_17_1:ShouldUpdatePadding()
	local var_17_2 = arg_17_1:ShouldUpdateMargin()

	if (var_17_0 or var_17_1) and not var_17_2 then
		local var_17_3 = arg_17_2:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

		if var_17_0 then
			var_17_3.spacing, arg_17_0.spacing = arg_17_1:GetSpacing(), var_17_3.spacing
		end

		if var_17_1 then
			local var_17_4, var_17_5, var_17_6, var_17_7 = arg_17_1:GetPadding()
			local var_17_8 = UnityEngine.RectOffset.New()

			var_17_8.bottom = var_17_5
			var_17_8.left = var_17_6
			var_17_8.right = var_17_7
			var_17_8.top = var_17_4
			arg_17_0.padding = var_17_3.padding
			var_17_3.padding = var_17_8
		end
	elseif var_17_2 then
		local var_17_9 = 0
		local var_17_10 = arg_17_2:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

		if var_17_0 then
			var_17_9 = arg_17_1:GetSpacing()
		end

		var_17_10.spacing = var_17_9

		local var_17_11, var_17_12, var_17_13, var_17_14 = arg_17_1:GetMargin()
		local var_17_15 = rtf(arg_17_2)

		var_17_15.offsetMin = Vector2(var_17_13, var_17_12)
		var_17_15.offsetMax = Vector2(-var_17_14, -var_17_11)

		eachChild(arg_17_2, function(arg_18_0)
			GetOrAddComponent(arg_18_0, typeof(LayoutElement)).preferredWidth = var_17_15.rect.width - 50
		end)
	end

	arg_17_0:UpdateRectAlhpa(arg_17_1, arg_17_2)
end

function var_0_0.UpdateRectAlhpa(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = arg_19_2:GetComponent(typeof(Image))

	if not var_19_0 then
		return
	end

	local var_19_1 = arg_19_1:GetRectAlpha()

	var_19_0.color = Color.New(1, 1, 1, var_19_1)
end

function var_0_0.PlayDateSign(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = arg_20_1:GetDateSign()

	if not var_20_0 then
		arg_20_2()

		return
	end

	local var_20_1 = HXSet.hxLan(var_20_0[1])
	local var_20_2 = var_20_0[2]
	local var_20_3 = var_20_0[3] or {}

	setText(arg_20_0.dataTxt, var_20_1)

	local var_20_4 = GetOrAddComponent(arg_20_0.dataTxt, typeof(CanvasGroup))

	var_20_4.alpha = 0

	arg_20_0:TweenValueForcanvasGroup(var_20_4, 1, 0, arg_20_1.sequenceSpd or 1, var_20_2, arg_20_2)
	setAnchoredPosition(arg_20_0.dataTxt, Vector3(var_20_3[1], var_20_3[2], 0))
end

function var_0_0.OnWillClear(arg_21_0, arg_21_1, arg_21_2, arg_21_3)
	if arg_21_0.color then
		arg_21_0.mainImg.color = arg_21_0.color
	end

	arg_21_0.color = nil

	if arg_21_0.padding or arg_21_0.spacing then
		local var_21_0 = arg_21_0:GetAsideList(arg_21_1:GetAsideType(), arg_21_1)

		arg_21_0:ResetPaddingAndSpacing(var_21_0.container, arg_21_0.padding, arg_21_0.spacing)
	end

	arg_21_0.padding = nil
	arg_21_0.spacing = nil

	arg_21_0:GetLoader():RemoveInst(arg_21_0.meshImagePaintingContainer)

	arg_21_0.paitingName = nil
	arg_21_0.rtPaint = nil
end

function var_0_0.ResetPaddingAndSpacing(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	local var_22_0 = arg_22_1:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

	if arg_22_2 then
		var_22_0.padding = arg_22_2
	end

	if arg_22_3 then
		var_22_0.spacing = arg_22_3
	end
end

function var_0_0.OnEnd(arg_23_0)
	return
end

return var_0_0
