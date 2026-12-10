local var_0_0 = class("ShipProfileScene", import("...base.BaseUI"))

var_0_0.SHOW_SKILL_INFO = "event show skill info"
var_0_0.SHOW_EVALUATION = "event show evalution"
var_0_0.WEDDING_REVIEW = "event wedding review"
var_0_0.INDEX_DETAIL = 1
var_0_0.INDEX_PROFILE = 2
var_0_0.CHAT_ANIMATION_TIME = 0.3
var_0_0.CHAT_SHOW_TIME = 3

local var_0_1 = 0.35

function var_0_0.getUIName(arg_1_0)
	return "ShipProfileUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = arg_2_0.contextData
	local var_2_1 = getProxy(CollectionProxy):getShipGroup(var_2_0.groupId)
	local var_2_2 = {
		"bg/star_level_bg_" .. var_2_1:rarity2bgPrintForGet(var_2_0.showTrans),
		"ui/share/btn_l2d_atlas"
	}

	for iter_2_0, iter_2_1 in ipairs(ShipGroup.GetDisplayableSkinList(var_2_1.id)) do
		table.insertto(var_2_2, ResPathSupport.GetPaintingListByPaintingName(iter_2_1.painting))
	end

	local var_2_3 = var_2_1:getShipConfigId()

	table.insertto(var_2_2, ResPathSupport.GetSkillIconList(var_2_3))

	local var_2_4 = Ship.New({
		configId = var_2_3
	}):getPrefab()
	local var_2_5 = ResPathSupport.GetSpineCharListByPrefabName(var_2_4)

	table.insertto(var_2_2, var_2_5)

	return table.insertto(var_2_2, var_0_0.super.getResource(arg_2_0))
end

function var_0_0.preload(arg_3_0, arg_3_1)
	local var_3_0 = getProxy(CollectionProxy):getShipGroup(arg_3_0.contextData.groupId)

	LoadSpriteAsync("bg/star_level_bg_" .. var_3_0:rarity2bgPrintForGet(arg_3_0.contextData.showTrans), "", arg_3_1)
end

function var_0_0.setShipGroup(arg_4_0, arg_4_1)
	arg_4_0.shipGroup = arg_4_1
	arg_4_0.groupSkinList = ShipGroup.GetDisplayableSkinList(arg_4_1.id)
	arg_4_0.isBluePrintGroup = arg_4_0.shipGroup:isBluePrintGroup()
	arg_4_0.isMetaGroup = arg_4_0.shipGroup:isMetaGroup()
end

function var_0_0.setShowTrans(arg_5_0, arg_5_1)
	arg_5_0.showTrans = arg_5_1
end

function var_0_0.setOwnedSkinList(arg_6_0, arg_6_1)
	arg_6_0.ownedSkinList = arg_6_1
end

function var_0_0.init(arg_7_0)
	arg_7_0.bg = arg_7_0._tf:Find("bg")
	arg_7_0.staticBg = arg_7_0.bg:Find("static_bg")
	arg_7_0.painting = arg_7_0._tf:Find("paint")
	arg_7_0.paintingFitter = findTF(arg_7_0.painting, "fitter")
	arg_7_0.paintingInitPos = arg_7_0.painting.transform.localPosition
	arg_7_0.chatTF = arg_7_0._tf:Find("paint/chat")

	setActive(arg_7_0.chatTF, false)

	arg_7_0.commonPainting = arg_7_0.painting:Find("fitter")
	arg_7_0.l2dRoot = arg_7_0.painting:Find("live2d")
	arg_7_0.spinePaintingRoot = arg_7_0.painting:Find("spinePainting")
	arg_7_0.spinePaintingBgRoot = arg_7_0._tf:Find("paintBg/spinePainting")
	arg_7_0.chatBg = arg_7_0.chatTF:Find("chatbgtop")
	arg_7_0.initChatBgH = arg_7_0.chatBg.sizeDelta.y
	arg_7_0.chatText = arg_7_0.chatBg:Find("Text")
	arg_7_0.name = arg_7_0._tf:Find("name")
	arg_7_0.nameInitPos = arg_7_0.name.transform.localPosition
	arg_7_0.shipType = arg_7_0.name:Find("type")
	arg_7_0.labelName = arg_7_0.name:Find("name_mask/Text"):GetComponent(typeof(Text))
	arg_7_0.labelEnName = arg_7_0.name:Find("english_name"):GetComponent(typeof(Text))
	arg_7_0.stars = arg_7_0.name:Find("stars")
	arg_7_0.star = arg_7_0:getTpl("star_tpl", arg_7_0.stars)
	arg_7_0.blurPanel = arg_7_0._tf:Find("blur_panel")
	arg_7_0.top = arg_7_0._tf:Find("blur_panel/adapt/top")
	arg_7_0.btnBack = arg_7_0.top:Find("back")
	arg_7_0.bottomTF = arg_7_0._tf:Find("adapt/bottom")
	arg_7_0.labelHeart = arg_7_0.blurPanel:Find("adapt/detail_left_panel/heart/label")
	arg_7_0.btnLike = arg_7_0.blurPanel:Find("adapt/detail_left_panel/heart/btnLike")
	arg_7_0.btnChangeSkin = arg_7_0.blurPanel:Find("adapt/detail_left_panel/change_skin")
	arg_7_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_7_0.btnChangeSkin, "toggle_ui"))
	arg_7_0.btnLikeAct = arg_7_0.btnLike:Find("like")
	arg_7_0.btnLikeDisact = arg_7_0.btnLike:Find("unlike")
	arg_7_0.obtainBtn = arg_7_0._tf:Find("adapt/bottom/others/obtain_btn")
	arg_7_0.evaBtn = arg_7_0._tf:Find("adapt/bottom/others/eva_btn")
	arg_7_0.viewBtn = arg_7_0._tf:Find("adapt/bottom/others/view_btn")
	arg_7_0.shareBtn = arg_7_0._tf:Find("adapt/bottom/others/share_btn")
	arg_7_0.rotateBtn = arg_7_0._tf:Find("adapt/bottom/others/rotate_btn")
	arg_7_0.cryptolaliaBtn = arg_7_0._tf:Find("adapt/bottom/others/cryptolalia_btn")
	arg_7_0.equipCodeBtn = arg_7_0._tf:Find("adapt/bottom/others/equip_code_btn")
	arg_7_0.leftProfile = arg_7_0.blurPanel:Find("adapt/profile_left_panel")
	arg_7_0.modelContainer = arg_7_0.leftProfile:Find("model")
	arg_7_0.live2DBtn = ShipProfileLive2dBtn.New(arg_7_0.blurPanel:Find("L2D_btn"))
	arg_7_0.l2dBtnOn = false

	GetComponent(arg_7_0.blurPanel:Find("L2D_btn"), typeof(Image)):SetNativeSize()
	GetComponent(arg_7_0.blurPanel:Find("L2D_btn/img"), typeof(Image)):SetNativeSize()

	arg_7_0.spinePaintingBtn = arg_7_0.blurPanel:Find("SP_btn")

	GetComponent(arg_7_0.spinePaintingBtn, typeof(Image)):SetNativeSize()
	GetComponent(arg_7_0.blurPanel:Find("SP_btn/img"), typeof(Image)):SetNativeSize()
	GetComponent(arg_7_0.blurPanel:Find("adapt/top/title"), typeof(Image)):SetNativeSize()

	arg_7_0.spinePaintingToggle = arg_7_0.spinePaintingBtn:Find("toggle")
	arg_7_0.cvLoader = ShipProfileCVLoader.New()
	arg_7_0.pageTFs = arg_7_0._tf:Find("adapt/pages")
	arg_7_0.paintingView = ShipProfilePaintingView.New(arg_7_0._tf, arg_7_0.painting)
	arg_7_0.toggles = {
		arg_7_0._tf:Find("adapt/bottom/detail"),
		arg_7_0._tf:Find("adapt/bottom/profile")
	}

	local var_7_0 = ShipProfileInformationPage.New(arg_7_0.pageTFs, arg_7_0.event)
	local var_7_1 = ShipProfileDetailPage.New(arg_7_0.pageTFs, arg_7_0.event)

	var_7_0:SetCvLoader(arg_7_0.cvLoader)
	var_7_0:SetCallback(function(arg_8_0)
		arg_7_0:OnCVBtnClick(arg_8_0)
	end)

	arg_7_0.pages = {
		var_7_1,
		var_7_0
	}
	arg_7_0.UISkinList = UIItemList.New(arg_7_0.leftProfile:Find("scroll/Viewport/skin_container"), arg_7_0.leftProfile:Find("scroll/Viewport/skin_container/skin_tpl"))
end

function var_0_0.didEnter(arg_9_0)
	onButton(arg_9_0, arg_9_0.btnBack, function()
		arg_9_0:emit(var_0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(arg_9_0, arg_9_0.equipCodeBtn, function()
		arg_9_0:emit(ShipProfileMediator.OPEN_EQUIP_CODE_SHARE, arg_9_0.shipGroup.id)
	end, SFX_PANEL)
	onButton(arg_9_0, arg_9_0.cryptolaliaBtn, function()
		arg_9_0:emit(ShipProfileMediator.OPEN_CRYPTOLALIA, arg_9_0.shipGroup.id)
	end, SFX_PANEL)
	onButton(arg_9_0, arg_9_0.obtainBtn, function()
		local var_13_0 = {
			type = MSGBOX_TYPE_OBTAIN,
			shipId = arg_9_0.shipGroup:getShipConfigId(),
			list = arg_9_0.shipGroup.groupConfig.description,
			mediatorName = ShipProfileMediator.__cname
		}

		pg.MsgboxMgr.GetInstance():ShowMsgBox(var_13_0)
	end)
	onButton(arg_9_0, arg_9_0.evaBtn, function()
		arg_9_0:emit(var_0_0.SHOW_EVALUATION, arg_9_0.shipGroup.id)
	end, SFX_PANEL)
	onButton(arg_9_0, arg_9_0.viewBtn, function()
		if LeanTween.isTweening(arg_9_0.chatTF.gameObject) then
			LeanTween.cancel(arg_9_0.chatTF.gameObject)

			arg_9_0.chatTF.localScale = Vector3(0, 0, 0)

			if arg_9_0.dailogueCallback then
				arg_9_0.dailogueCallback()

				arg_9_0.dailogueCallback = nil
			end
		end

		arg_9_0.paintingView:Start()
	end, SFX_PANEL)
	onButton(arg_9_0, arg_9_0.shareBtn, function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeShipProfile)
	end, SFX_PANEL)
	onButton(arg_9_0, arg_9_0.rotateBtn, function()
		setActive(arg_9_0._tf, false)
		setActive(arg_9_0.blurPanel, false)
		arg_9_0:emit(ShipProfileMediator.CLICK_ROTATE_BTN, arg_9_0.shipGroup, arg_9_0.showTrans, arg_9_0.skin)
	end, SFX_PANEL)
	arg_9_0.live2DBtn:AddListener(function(arg_18_0)
		if arg_18_0 then
			arg_9_0:CreateLive2D()
		else
			arg_9_0:clearLive2dPainting()
		end

		arg_9_0.l2dBtnOn = arg_18_0

		setActive(arg_9_0.viewBtn, not arg_18_0)
		setActive(arg_9_0.rotateBtn, not arg_18_0)
		setActive(arg_9_0.commonPainting, not arg_18_0)
		setActive(arg_9_0.l2dRoot, arg_18_0)
		arg_9_0:StopDailogue()

		arg_9_0.l2dActioning = nil

		if arg_9_0.skin then
			arg_9_0.pages[var_0_0.INDEX_PROFILE]:ExecuteAction("Flush", arg_9_0.skin, arg_18_0)
		end
	end)

	for iter_9_0, iter_9_1 in ipairs(arg_9_0.toggles) do
		onToggle(arg_9_0, iter_9_1, function(arg_19_0)
			if iter_9_0 == var_0_0.INDEX_DETAIL then
				arg_9_0.live2DBtn:Update(arg_9_0.paintingName, false)

				arg_9_0.spinePaintingisOn = false

				arg_9_0:updateSpinePaintingState()
				arg_9_0:DisplaySpinePainting(false)
			end

			if arg_19_0 then
				arg_9_0:SwitchPage(iter_9_0)
			end
		end, SFX_PANEL)
	end

	arg_9_0:InitCommon()
	arg_9_0.live2DBtn:Update(arg_9_0.paintingName, false)
	arg_9_0:updateSpinePaintingState()
	onButton(arg_9_0, arg_9_0.btnChangeSkin, function()
		local var_20_0 = arg_9_0.skin

		if ShipSkin.IsChangeSkin(var_20_0.id) then
			local var_20_1 = ShipSkin.GetChangeSkinNextId(var_20_0.id)
			local var_20_2 = pg.ship_skin_template[var_20_1]

			arg_9_0:showSkinProfile(arg_9_0.contextData.skinIndex, var_20_2, arg_9_0.prevSkinBtn)
		end
	end, SFX_CONFIRM)
	setActive(arg_9_0.bottomTF, false)
	triggerToggle(arg_9_0.toggles[var_0_0.INDEX_DETAIL], true)
end

function var_0_0.InitSkinList(arg_21_0)
	arg_21_0.skinBtns = {}

	arg_21_0.UISkinList:make(function(arg_22_0, arg_22_1, arg_22_2)
		if arg_22_0 == UIItemList.EventUpdate then
			local var_22_0 = arg_21_0.groupSkinList[arg_22_1 + 1]
			local var_22_1 = ShipProfileSkinBtn.New(arg_22_2)

			table.insert(arg_21_0.skinBtns, var_22_1)
			var_22_1:Update(var_22_0, arg_21_0.shipGroup, table.contains(arg_21_0.ownedSkinList, var_22_0.id))
			onButton(arg_21_0, var_22_1._tf, function()
				if not var_22_1.unlock then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_profile_skin_locked"))

					return
				end

				arg_21_0:showSkinProfile(arg_22_1, var_22_0, var_22_1)
			end, SFX_PANEL)
			setActive(arg_22_2, var_22_0.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or not HXSet.isHxSkin())
		end
	end)
	arg_21_0.UISkinList:align(#arg_21_0.groupSkinList)
end

function var_0_0.showSkinProfile(arg_24_0, arg_24_1, arg_24_2, arg_24_3)
	local var_24_0 = ShipSkin.IsChangeSkin(arg_24_2.id)

	setActive(arg_24_0.btnChangeSkin, var_24_0)

	if var_24_0 then
		arg_24_0.changeSkinToggle:setSkinData(arg_24_2.id)
		setActive(arg_24_0.btnChangeSkin, not arg_24_0.changeSkinToggle:IsAsmrSkin())
	end

	arg_24_0.contextData.skinIndex = arg_24_1 + 1

	arg_24_0:ShiftSkin(arg_24_2)

	if arg_24_0.prevSkinBtn then
		arg_24_0.prevSkinBtn:UnShift()
	end

	arg_24_3:Shift()

	arg_24_0.prevSkinBtn = arg_24_3
end

function var_0_0.InitCommon(arg_25_0)
	arg_25_0:LoadSkinBg(arg_25_0.shipGroup:rarity2bgPrintForGet(arg_25_0.showTrans))
	setImageSprite(arg_25_0.shipType, LoadSprite("shiptype", arg_25_0.shipGroup:getShipType(arg_25_0.showTrans)))

	arg_25_0.labelName.text = arg_25_0.shipGroup:getName(arg_25_0.showTrans)

	local var_25_0 = arg_25_0.shipGroup.shipConfig
	local var_25_1 = pg.ship_data_template[var_25_0.id].star_max

	arg_25_0.labelEnName.text = var_25_0.english_name

	for iter_25_0 = 1, var_25_1 do
		cloneTplTo(arg_25_0.star, arg_25_0.stars)
	end

	arg_25_0:FlushHearts()

	local var_25_2 = arg_25_0.shipGroup:GetSkin(arg_25_0.showTrans).id

	arg_25_0:SetPainting(var_25_2, arg_25_0.showTrans)
end

function var_0_0.SetPainting(arg_26_0, arg_26_1, arg_26_2)
	if arg_26_2 and arg_26_0.shipGroup.trans then
		arg_26_1 = arg_26_0.shipGroup.groupConfig.trans_skin
	end

	local var_26_0 = pg.ship_skin_template[arg_26_1].painting

	arg_26_0._loader:GetPaintingPrefab({
		arg_26_0.painting,
		var_26_0,
		"chuanwu"
	}, true, function()
		setActive(arg_26_0.commonPainting, true)
	end)

	arg_26_0.paintingName = var_26_0

	arg_26_0:UpdateCryptolaliaBtn(arg_26_1)
end

function var_0_0.FlushHearts(arg_28_0)
	local var_28_0 = arg_28_0.shipGroup.hearts

	setText(arg_28_0.labelHeart, var_28_0 > 999 and "999+" or var_28_0)

	arg_28_0.labelHeart:GetComponent("Text").color = arg_28_0.shipGroup.iheart and Color.New(1, 0.6, 0.6) or Color.New(1, 1, 1)

	setActive(arg_28_0.btnLikeDisact, not arg_28_0.shipGroup.iheart)
	setActive(arg_28_0.btnLikeAct, arg_28_0.shipGroup.iheart)
end

function var_0_0.LoadSkinBg(arg_29_0, arg_29_1)
	arg_29_0.bluePintBg = arg_29_0.isBluePrintGroup and arg_29_0.shipGroup:rarity2bgPrintForGet(arg_29_0.showTrans)
	arg_29_0.metaMainBg = arg_29_0.isMetaGroup and arg_29_0.shipGroup:rarity2bgPrintForGet(arg_29_0.showTrans)

	if arg_29_0.shipSkinBg ~= arg_29_1 then
		arg_29_0.shipSkinBg = arg_29_1

		local function var_29_0(arg_30_0)
			rtf(arg_30_0).localPosition = Vector3(0, 0, 200)
			rtf(arg_30_0).anchorMin = Vector2.zero
			rtf(arg_30_0).anchorMax = Vector2.one
			rtf(arg_30_0).offsetMin = Vector2(0, 0)
			rtf(arg_30_0).offsetMax = Vector2(0, 0)
		end

		local function var_29_1(arg_31_0)
			if arg_29_0.bluePintBg and arg_29_1 == arg_29_0.bluePintBg then
				if arg_29_0.metaBg then
					setActive(arg_29_0.metaBg, false)
				end

				if not arg_29_0.requestDesign or arg_29_0.designName ~= "raritydesign" .. arg_29_0.shipGroup:getRarity(arg_29_0.showTrans) then
					if arg_29_0.requestDesign then
						arg_29_0._loader:CancelRequest(arg_29_0.requestDesign)

						arg_29_0.requestDesign = nil
					end

					arg_29_0.designName = "raritydesign" .. arg_29_0.shipGroup:getRarity(arg_29_0.showTrans)
					arg_29_0.requestDesign = arg_29_0._loader:GetPrefab("ui/" .. arg_29_0.designName, "", true, function(arg_32_0)
						arg_29_0.designBg = arg_32_0

						arg_32_0.transform:SetParent(arg_29_0.staticBg, false)

						arg_32_0.transform.localPosition = Vector3(1, 1, 1)
						arg_32_0.transform.localScale = Vector3(1, 1, 1)

						arg_32_0.transform:SetSiblingIndex(1)
						SetTFLayerOrder(arg_32_0.transform, LayerWeightConst.PAINTING_RARITY_DESIGN_LAYER)
						setActive(arg_32_0, true)
					end)
				elseif arg_29_0.designBg then
					setActive(arg_29_0.designBg, true)
				end
			elseif arg_29_0.metaMainBg and arg_29_1 == arg_29_0.metaMainBg then
				if arg_29_0.designBg then
					setActive(arg_29_0.designBg, false)
				end

				if not arg_29_0.requestMeta or arg_29_0.metaName ~= "raritydesign" .. arg_29_0.shipGroup:getRarity(arg_29_0.showTrans) then
					if arg_29_0.requestMeta then
						arg_29_0._loader:CancelRequest(arg_29_0.requestMeta)

						arg_29_0.requestMeta = nil
					end

					arg_29_0.metaName = "raritymeta" .. arg_29_0.shipGroup:getRarity(arg_29_0.showTrans)
					arg_29_0.requestMeta = arg_29_0._loader:GetPrefab("ui/" .. arg_29_0.metaName, "", true, function(arg_33_0)
						arg_29_0.metaBg = arg_33_0
						arg_29_0.metaName = "raritymeta" .. arg_29_0.shipGroup:getRarity(arg_29_0.showTrans)

						arg_33_0.transform:SetParent(arg_29_0.staticBg, false)

						arg_33_0.transform.localPosition = Vector3(1, 1, 1)
						arg_33_0.transform.localScale = Vector3(1, 1, 1)

						arg_33_0.transform:SetSiblingIndex(1)
						setActive(arg_33_0, true)
					end)
				elseif arg_29_0.metaBg then
					setActive(arg_29_0.metaBg, true)
				end
			else
				if arg_29_0.designBg then
					setActive(arg_29_0.designBg, false)
				end

				if arg_29_0.metaBg then
					setActive(arg_29_0.metaBg, false)
				end
			end
		end

		pg.DynamicBgMgr.GetInstance():LoadBg(arg_29_0, arg_29_1, arg_29_0.bg, arg_29_0.staticBg, var_29_0, var_29_1)
	end
end

function var_0_0.SwitchPage(arg_34_0, arg_34_1)
	if arg_34_0.index ~= arg_34_1 then
		seriesAsync({
			function(arg_35_0)
				arg_34_0:OverlayPanel(arg_34_0.blurPanel)
				arg_35_0()
			end,
			function(arg_36_0)
				local var_36_0 = arg_34_0.pages[arg_34_1]
				local var_36_1 = arg_34_1 == var_0_0.INDEX_PROFILE and not var_36_0:GetLoaded()

				var_36_0:ExecuteAction("Update", arg_34_0.shipGroup, arg_34_0.showTrans, function()
					if var_36_1 then
						arg_34_0:InitSkinList()
					end

					arg_36_0()
				end)
			end,
			function(arg_38_0)
				if not arg_34_0.index then
					arg_38_0()

					return
				end

				arg_34_0.pages[arg_34_0.index]:ExecuteAction("ExistAnim", var_0_1)
				arg_38_0()
			end,
			function(arg_39_0)
				local var_39_0 = arg_34_0.pages[arg_34_1]

				SetParent(arg_34_0.bottomTF, var_39_0._tf)
				setActive(arg_34_0.bottomTF, true)
				setAnchoredPosition(arg_34_0.bottomTF, {
					z = 0,
					x = -7,
					y = 24
				})
				var_39_0:ExecuteAction("EnterAnim", var_0_1)
				arg_34_0:TweenPage(arg_34_1)
				arg_39_0()
			end,
			function(arg_40_0)
				arg_34_0.index = arg_34_1

				local var_40_0 = arg_34_0.contextData.skinIndex or 1

				if arg_34_1 == var_0_0.INDEX_PROFILE and var_40_0 <= #arg_34_0.skinBtns then
					triggerButton(arg_34_0.skinBtns[var_40_0]._tf)
				end
			end
		})
	end
end

function var_0_0.TweenPage(arg_41_0, arg_41_1)
	if arg_41_1 == var_0_0.INDEX_DETAIL then
		LeanTween.moveX(rtf(arg_41_0.leftProfile), -700, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(arg_41_0.live2DBtn._tf), -70, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(arg_41_0.spinePaintingBtn), -70, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(arg_41_0.painting), arg_41_0.paintingInitPos.x, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(arg_41_0.name), arg_41_0.nameInitPos.x, var_0_1):setEase(LeanTweenType.easeInOutSine)
	elseif arg_41_1 == var_0_0.INDEX_PROFILE then
		LeanTween.moveX(rtf(arg_41_0.leftProfile), 0, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(arg_41_0.live2DBtn._tf), 60, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(arg_41_0.spinePaintingBtn), 60, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(arg_41_0.painting), arg_41_0.paintingInitPos.x + 50, var_0_1):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(arg_41_0.name), arg_41_0.nameInitPos.x + 50, var_0_1):setEase(LeanTweenType.easeInOutSine)
	end
end

function var_0_0.ShiftSkin(arg_42_0, arg_42_1)
	if arg_42_0.index ~= var_0_0.INDEX_PROFILE or arg_42_0.skin and arg_42_1.id == arg_42_0.skin.id then
		return
	end

	arg_42_0.skin = arg_42_1

	arg_42_0:SetPainting(arg_42_1.id, false)
	arg_42_0:LoadModel(arg_42_1)
	arg_42_0.live2DBtn:Disable()
	arg_42_0.live2DBtn:Update(arg_42_0.paintingName, false)

	local var_42_0
	local var_42_1 = arg_42_1 and arg_42_1.spine_use_live2d == 1 and "spine_painting_bg" or "live2d_bg"

	LoadSpriteAsync("ui/share/btn_l2d_atlas", var_42_1, function(arg_43_0)
		GetComponent(arg_42_0.blurPanel:Find("L2D_btn"), typeof(Image)).sprite = arg_43_0
		GetComponent(arg_42_0.blurPanel:Find("L2D_btn/img"), typeof(Image)).sprite = arg_43_0

		GetComponent(arg_42_0.blurPanel:Find("L2D_btn"), typeof(Image)):SetNativeSize()
		GetComponent(arg_42_0.blurPanel:Find("L2D_btn/img"), typeof(Image)):SetNativeSize()
	end)

	arg_42_0.spinePaintingisOn = false

	arg_42_0:updateSpinePaintingState()
	arg_42_0:DestroySpinePainting()
	arg_42_0.pages[var_0_0.INDEX_PROFILE]:ExecuteAction("Flush", arg_42_1, false)

	local var_42_2
	local var_42_3 = PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_42_0.skin.painting, 0) == 0

	if arg_42_0.skin.bg_sp and arg_42_0.skin.bg_sp ~= "" and var_42_3 then
		var_42_2 = arg_42_0.skin.bg_sp
	elseif arg_42_0.skin.bg and arg_42_0.skin.bg ~= "" then
		var_42_2 = arg_42_0.skin.bg
	else
		var_42_2 = arg_42_0.shipGroup:rarity2bgPrintForGet(arg_42_0.showTrans, arg_42_0.skin.id)
	end

	arg_42_0:LoadSkinBg(var_42_2)

	arg_42_0.haveOp = checkABExist("ui/skinunlockanim/star_level_unlock_anim_" .. arg_42_0.skin.id)
end

function var_0_0.UpdateCryptolaliaBtn(arg_44_0, arg_44_1)
	local var_44_0 = ShipSkin.New({
		id = arg_44_1
	}):getConfig("ship_group")

	setActive(arg_44_0.cryptolaliaBtn, getProxy(PlayerProxy):getRawData():ExistCryptolalia(var_44_0))
end

function var_0_0.LoadModel(arg_45_0, arg_45_1)
	if arg_45_0.inLoading then
		return
	end

	arg_45_0:ReturnModel()

	local var_45_0 = arg_45_1.prefab

	arg_45_0.inLoading = true

	local var_45_1 = SpineAnimChar.New()

	var_45_1:SetPaint(var_45_0)
	var_45_1:Load(true, function(arg_46_0)
		arg_45_0.inLoading = false

		arg_46_0:SetName(var_45_0)
		arg_46_0:SetLocalPosition(Vector3.zero)
		arg_46_0:SetLocalScale(Vector3(0.8, 0.8, 1))
		arg_46_0:SetParent(arg_45_0.modelContainer)
		arg_46_0:SetAction(arg_45_1.show_skin or "stand", 0)

		arg_45_0.characterModel = arg_46_0
		arg_45_0.modelName = var_45_0
	end)
end

function var_0_0.ReturnModel(arg_47_0)
	if arg_47_0.characterModel then
		arg_47_0.characterModel:Dispose()

		arg_47_0.characterModel = nil
	end
end

function var_0_0.CreateLive2D(arg_48_0)
	arg_48_0.live2DBtn:SetEnable(false)

	if arg_48_0.l2dChar then
		arg_48_0.l2dChar:Dispose()

		arg_48_0.l2dChar = nil
	end

	local var_48_0 = arg_48_0.shipGroup:getShipConfigId()
	local var_48_1 = pg.ship_skin_template[arg_48_0.skin.id].live2d_offset_profile
	local var_48_2

	if var_48_1 and #var_48_1 >= 3 then
		local var_48_3 = var_48_1
	else
		local var_48_4 = {
			0,
			0,
			0,
			52
		}
	end

	local var_48_5 = Live2DPainting.GenerateData({
		ship = Ship.New({
			noChangeSkin = true,
			configId = var_48_0,
			skin_id = arg_48_0.skin.id,
			propose = arg_48_0.shipGroup.married
		}),
		position = Vector3(0, 0, 0),
		offset = var_48_1,
		parent = arg_48_0.l2dRoot
	})

	arg_48_0.l2dChar = Live2DPainting.New(var_48_5, function(arg_49_0)
		arg_49_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		arg_48_0.live2DBtn:SetEnable(true)
	end)

	if isHalfBodyLive2D(arg_48_0.skin.prefab) then
		setAnchoredPosition(arg_48_0.l2dRoot, {
			y = -77 - (arg_48_0.painting.rect.height - arg_48_0.l2dRoot.rect.height * 1.5) / 2
		})
	else
		setAnchoredPosition(arg_48_0.l2dRoot, {
			y = -40
		})
	end
end

function var_0_0.GetModelAction(arg_50_0, arg_50_1)
	local var_50_0

	if not arg_50_1.spine_action or arg_50_1.spine_action == "" then
		return "stand"
	else
		return arg_50_1.spine_action
	end
end

function var_0_0.OnCVBtnClick(arg_51_0, arg_51_1)
	if arg_51_0.l2dActioning then
		return
	end

	local var_51_0 = arg_51_1.voice

	local function var_51_1()
		local var_52_0

		if arg_51_1:isEx() then
			local var_52_1 = var_51_0.l2d_action .. "_ex"

			if arg_51_0.l2dChar and arg_51_0.l2dChar:checkActionExist(var_52_1) then
				var_52_0 = var_52_1
			else
				var_52_0 = var_51_0.l2d_action
			end
		else
			var_52_0 = var_51_0.l2d_action
		end

		if arg_51_0.l2dBtnOn and arg_51_0.l2dChar and not arg_51_0.l2dChar:enablePlayAction(var_52_0) then
			return
		end

		arg_51_0:UpdatePaintingFace(arg_51_1)

		if arg_51_0.characterModel then
			local var_52_2 = arg_51_0:GetModelAction(var_51_0)

			arg_51_0.characterModel:SetAction(var_52_2, 0)
		end

		local var_52_3 = {
			var_0_0.CHAT_SHOW_TIME
		}

		if arg_51_0.live2DBtn.isOn and arg_51_0.l2dChar then
			if arg_51_0.l2dChar:IsLoaded() then
				arg_51_0.l2dActioning = true

				if not arg_51_1:L2dHasEvent() then
					parallelAsync({
						function(arg_53_0)
							arg_51_0:RemoveLive2DTimer()

							arg_51_0.l2dActioning = arg_51_0.l2dChar:TriggerAction(var_52_0, arg_53_0)
						end,
						function(arg_54_0)
							arg_51_0:PlayVoice(arg_51_1, var_52_3)
							arg_51_0:ShowDailogue(arg_51_1, var_52_3, arg_54_0)
						end
					}, function()
						arg_51_0.l2dActioning = false
					end)
				else
					seriesAsync({
						function(arg_56_0)
							arg_51_0:RemoveLive2DTimer()

							if arg_51_0.l2dChar:checkActionProfile(var_52_0) then
								arg_51_0.l2dActioning = arg_51_0.l2dChar:TriggerAction(var_52_0, arg_56_0, nil, function(arg_57_0)
									arg_51_0:PlayVoice(arg_51_1, var_52_3)
									arg_51_0:ShowDailogue(arg_51_1, var_52_3, arg_56_0)
								end)
							else
								arg_51_0:PlayVoice(arg_51_1, var_52_3)
								arg_51_0:ShowDailogue(arg_51_1, var_52_3, arg_56_0)
							end
						end
					}, function()
						arg_51_0.l2dActioning = false
					end)
				end
			end
		else
			arg_51_0:PlayVoice(arg_51_1, var_52_3)
			arg_51_0:ShowDailogue(arg_51_1, var_52_3)
		end
	end

	if var_51_0.key == "unlock" and arg_51_0.haveOp then
		arg_51_0:playOpening(var_51_1)
	elseif arg_51_1.voice.resource_key == "get" then
		local var_51_2 = arg_51_1.skin.id

		if PaintingShowScene.GetSkinShowAble(var_51_2) then
			arg_51_0:emit(ShipProfileMediator.OPEN_PAINTING_SHOW, var_51_2, function()
				onNextTick(function()
					var_51_1()
				end)
			end)
		else
			var_51_1()
		end
	else
		var_51_1()
	end
end

function var_0_0.UpdatePaintingFace(arg_61_0, arg_61_1)
	local var_61_0 = arg_61_1.wordData
	local var_61_1 = var_61_0.mainIndex ~= nil
	local var_61_2 = arg_61_1.voice.key

	if var_61_1 then
		var_61_2 = "main_" .. var_61_0.mainIndex
	end

	if arg_61_0.paintingFitter.childCount > 0 then
		ShipExpressionHelper.SetExpression(arg_61_0.paintingFitter:GetChild(0), arg_61_0.paintingName, var_61_2, var_61_0.maxfavor, arg_61_1.skin.id)
	end

	if arg_61_0.spinePainting then
		local var_61_3

		if pg.AssistantInfo.GetAssistantEventsByDialog(var_61_2) then
			var_61_3 = pg.AssistantInfo.GetAssistantEventsByDialog(var_61_2).action
		end

		local var_61_4 = ShipExpressionHelper.GetExpression(arg_61_0.paintingName, var_61_2, var_61_0.maxfavor, arg_61_1.skin.id)

		if var_61_4 ~= "" then
			arg_61_0.spinePainting:SetAction(var_61_4, 1)

			if var_61_3 and arg_61_0.spinePainting:getAnimationExist(var_61_3) then
				arg_61_0.spinePainting:SetEmptyAction(1)
				arg_61_0.spinePainting:SetOnceAction(var_61_3, nil, function()
					return
				end, true)
			elseif arg_61_0.spinePainting:isInAction() then
				arg_61_0.spinePainting:SetAction(arg_61_0.spinePainting:getIdleName(), 0, true)
				arg_61_0.spinePainting:ClearAction()
			end
		else
			arg_61_0.spinePainting:SetEmptyAction(1)

			if var_61_3 and arg_61_0.spinePainting:getAnimationExist(var_61_3) then
				arg_61_0.spinePainting:SetOnceAction(var_61_3, nil, function()
					return
				end, true)
			elseif arg_61_0.spinePainting:isInAction() then
				arg_61_0.spinePainting:SetAction(arg_61_0.spinePainting:getIdleName(), 0, true)
				arg_61_0.spinePainting:ClearAction()
			end
		end
	end
end

function var_0_0.PlayVoice(arg_64_0, arg_64_1, arg_64_2)
	local var_64_0 = arg_64_1.wordData
	local var_64_1 = arg_64_1.skin
	local var_64_2 = arg_64_1.words

	arg_64_0:RemoveCvTimer()

	if not var_64_0.cvPath or var_64_0.cvPath == "" then
		return
	end

	if var_64_2.voice_key >= ShipWordHelper.CV_KEY_REPALCE or var_64_2.voice_key_2 >= ShipWordHelper.CV_KEY_REPALCE or var_64_2.voice_key == ShipWordHelper.CV_KEY_BAN_NEW then
		local var_64_3 = 0

		if arg_64_1.isLive2d and arg_64_0.l2dChar and var_64_0.voiceCalibrate then
			var_64_3 = var_64_0.voiceCalibrate
		end

		arg_64_0.cvLoader:DelayPlaySound(var_64_0.cvPath, var_64_3, function(arg_65_0)
			if arg_65_0 then
				arg_64_2[1] = long2int(arg_65_0.length) * 0.001
			end
		end)
	end

	local var_64_4 = var_64_0.se

	if arg_64_1.isLive2d and arg_64_0.l2dChar and var_64_4 then
		arg_64_0.cvLoader:RawPlaySound("event:/ui/" .. var_64_4[1], var_64_4[2])
	end
end

function var_0_0.RemoveCvSeTimer(arg_66_0)
	if arg_66_0.cvSeTimer then
		arg_66_0.cvSeTimer:Stop()

		arg_66_0.cvSeTimer = nil
	end
end

function var_0_0.RemoveCvTimer(arg_67_0)
	if arg_67_0.cvTimer then
		arg_67_0.cvTimer:Stop()

		arg_67_0.cvTimer = nil
	end
end

function var_0_0.RemoveLive2DTimer(arg_68_0)
	if arg_68_0.Live2DTimer then
		LeanTween.cancel(arg_68_0.Live2DTimer)

		arg_68_0.Live2DTimer = nil
	end
end

function var_0_0.ShowDailogue(arg_69_0, arg_69_1, arg_69_2, arg_69_3)
	arg_69_0.dailogueCallback = arg_69_3 or function()
		return
	end

	local var_69_0 = arg_69_1.wordData.textContent

	if not var_69_0 or var_69_0 == "" or var_69_0 == "nil" then
		if arg_69_0.dailogueCallback then
			arg_69_0.dailogueCallback()

			arg_69_0.dailogueCallback = nil
		end

		return
	end

	local var_69_1 = arg_69_1.wordData.voiceCalibrate
	local var_69_2 = arg_69_0.chatText:GetComponent(typeof(Text))

	setText(arg_69_0.chatText, SwitchSpecialChar(var_69_0))

	var_69_2.alignment = #var_69_2.text > CHAT_POP_STR_LEN and TextAnchor.MiddleLeft or TextAnchor.MiddleCenter

	local var_69_3 = var_69_2.preferredHeight + 120

	arg_69_0.chatBg.sizeDelta = var_69_3 > arg_69_0.initChatBgH and Vector2.New(arg_69_0.chatBg.sizeDelta.x, var_69_3) or Vector2.New(arg_69_0.chatBg.sizeDelta.x, arg_69_0.initChatBgH)

	arg_69_0:StopDailogue()
	setActive(arg_69_0.chatTF, true)
	LeanTween.scale(rtf(arg_69_0.chatTF.gameObject), Vector3.New(1, 1, 1), var_0_0.CHAT_ANIMATION_TIME):setEase(LeanTweenType.easeOutBack):setDelay(var_69_1 and var_69_1 or 0):setOnComplete(System.Action(function()
		LeanTween.scale(rtf(arg_69_0.chatTF.gameObject), Vector3.New(0, 0, 1), var_0_0.CHAT_ANIMATION_TIME):setEase(LeanTweenType.easeInBack):setDelay(var_0_0.CHAT_ANIMATION_TIME + arg_69_2[1]):setOnComplete(System.Action(function()
			if arg_69_0.dailogueCallback then
				arg_69_0.dailogueCallback()

				arg_69_0.dailogueCallback = nil
			end

			if arg_69_0.spinePainting then
				arg_69_0.spinePainting:SetEmptyAction(1)
			end
		end))
	end))
end

function var_0_0.StopDailogue(arg_73_0)
	LeanTween.cancel(arg_73_0.chatTF.gameObject)

	arg_73_0.chatTF.localScale = Vector3(0, 0)
end

function var_0_0.onBackPressed(arg_74_0)
	if arg_74_0.paintingView.isPreview then
		arg_74_0.paintingView:Finish(true)

		return
	end

	triggerButton(arg_74_0.btnBack)
end

function var_0_0.playOpening(arg_75_0, arg_75_1)
	local var_75_0 = "star_level_unlock_anim_" .. arg_75_0.skin.id

	if checkABExist("ui/skinunlockanim/" .. var_75_0) then
		pg.CpkPlayMgr.GetInstance():PlayCpkMovie(function()
			return
		end, function()
			if arg_75_1 then
				arg_75_1()
			end
		end, "ui/skinunlockanim", var_75_0, true, false)
	elseif arg_75_1 then
		arg_75_1()
	end
end

function var_0_0.updateSpinePaintingState(arg_78_0)
	local var_78_0 = HXSet.autoHxShiftPath("spinepainting/" .. arg_78_0.paintingName)

	if checkABExist(var_78_0) then
		setActive(arg_78_0.spinePaintingBtn, true)
		setActive(arg_78_0.spinePaintingToggle:Find("on"), arg_78_0.spinePaintingisOn)
		setActive(arg_78_0.spinePaintingToggle:Find("off"), not arg_78_0.spinePaintingisOn)
		removeOnButton(arg_78_0.spinePaintingBtn)
		onButton(arg_78_0, arg_78_0.spinePaintingBtn, function()
			arg_78_0.spinePaintingisOn = not arg_78_0.spinePaintingisOn

			setActive(arg_78_0.spinePaintingToggle:Find("on"), arg_78_0.spinePaintingisOn)
			setActive(arg_78_0.spinePaintingToggle:Find("off"), not arg_78_0.spinePaintingisOn)

			if arg_78_0.spinePaintingisOn then
				arg_78_0:CreateSpinePainting()
			end

			setActive(arg_78_0.viewBtn, not arg_78_0.spinePaintingisOn)
			setActive(arg_78_0.rotateBtn, not arg_78_0.spinePaintingisOn)
			setActive(arg_78_0.commonPainting, not arg_78_0.spinePaintingisOn)
			setActive(arg_78_0.spinePaintingRoot, arg_78_0.spinePaintingisOn)
			setActive(arg_78_0.spinePaintingBgRoot, arg_78_0.spinePaintingisOn)
			arg_78_0:StopDailogue()

			if arg_78_0.skin then
				arg_78_0.pages[var_0_0.INDEX_PROFILE]:ExecuteAction("Flush", arg_78_0.skin, false)
			end
		end, SFX_PANEL)
	else
		setActive(arg_78_0.spinePaintingBtn, false)
	end
end

function var_0_0.CreateSpinePainting(arg_80_0)
	if arg_80_0.skin.id ~= arg_80_0.preSkinId then
		arg_80_0:DestroySpinePainting()

		local var_80_0 = arg_80_0.shipGroup:getShipConfigId()
		local var_80_1 = SpinePainting.GenerateData({
			ship = Ship.New({
				noChangeSkin = true,
				configId = var_80_0,
				skin_id = arg_80_0.skin.id
			}),
			position = Vector3(0, 0, 0),
			parent = arg_80_0.spinePaintingRoot,
			offset = pg.ship_skin_template[arg_80_0.skin.id].spine_offset_profile,
			effectParent = arg_80_0.spinePaintingBgRoot
		})

		arg_80_0.spinePainting = SpinePainting.New(var_80_1, function()
			return
		end)
		arg_80_0.preSkinId = arg_80_0.skin.id
	end

	arg_80_0:DisplaySpinePainting(true)
end

function var_0_0.clearLive2dPainting(arg_82_0)
	if arg_82_0.l2dChar then
		arg_82_0.l2dChar:Dispose()

		arg_82_0.l2dChar = nil
		arg_82_0.l2dActioning = false
		arg_82_0.cvLoader.prevCvPath = nil

		arg_82_0:StopDailogue()
		arg_82_0.cvLoader:StopSound()
	end
end

function var_0_0.DestroySpinePainting(arg_83_0)
	if arg_83_0.spinePainting then
		arg_83_0.spinePainting:Dispose()

		arg_83_0.spinePainting = nil
	end

	arg_83_0.preSkinId = nil
end

function var_0_0.onWeddingReview(arg_84_0, arg_84_1)
	if not arg_84_1 and arg_84_0.exitLoadL2d then
		arg_84_0.exitLoadL2d = false

		arg_84_0.live2DBtn:Update(arg_84_0.paintingName, true)
	else
		arg_84_0.live2DBtn:Update(arg_84_0.paintingName, false)
	end

	arg_84_0.live2DBtn:SetEnable(not arg_84_1)

	if arg_84_0.l2dChar and arg_84_1 then
		arg_84_0.l2dChar:Dispose()

		arg_84_0.l2dChar = nil
		arg_84_0.l2dActioning = false
		arg_84_0.cvLoader.prevCvPath = nil

		arg_84_0:StopDailogue()
		arg_84_0.cvLoader:StopSound()

		arg_84_0.exitLoadL2d = true
	end

	if arg_84_0.spinePaintingRoot.childCount > 0 then
		setActive(arg_84_0.commonPainting, not arg_84_0.spinePaintingisOn)
	end
end

function var_0_0.DisplaySpinePainting(arg_85_0, arg_85_1)
	setActive(arg_85_0.spinePaintingRoot, arg_85_1)
	setActive(arg_85_0.spinePaintingBgRoot, arg_85_1)
end

function var_0_0.willExit(arg_86_0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()
	SetParent(arg_86_0.bottomTF, arg_86_0._tf)
	arg_86_0:UnOverlayPanel(arg_86_0.blurPanel, arg_86_0._tf)

	for iter_86_0, iter_86_1 in ipairs(arg_86_0.pages) do
		iter_86_1:Destroy()
	end

	if arg_86_0.l2dChar then
		arg_86_0.l2dChar:Dispose()

		arg_86_0.l2dChar = nil
	end

	arg_86_0:DestroySpinePainting()
	arg_86_0.paintingView:Dispose()
	arg_86_0.live2DBtn:Dispose()
	arg_86_0.cvLoader:Dispose()
	arg_86_0:ReturnModel()
	_.each(arg_86_0.skinBtns or {}, function(arg_87_0)
		arg_87_0:Dispose()
	end)
	arg_86_0:RemoveCvTimer()
	arg_86_0:RemoveCvSeTimer()
	arg_86_0:RemoveLive2DTimer()
end

return var_0_0
