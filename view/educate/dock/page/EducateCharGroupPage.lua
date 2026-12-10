local var_0_0 = class("EducateCharGroupPage", import("view.base.BaseEventLogic"))

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	pg.DelegateInfo.New(arg_2_0)
	var_0_0.super.Ctor(arg_2_0, arg_2_2)

	arg_2_0.contextData = arg_2_3
	arg_2_0.tf = arg_2_1
	arg_2_0.go = arg_2_1.gameObject
	arg_2_0.confirmBtn = findTF(arg_2_1, "confirm_btn")
	arg_2_0.cancelBtn = findTF(arg_2_1, "cancel_btn")
	arg_2_0.uiItemList = UIItemList.New(findTF(arg_2_1, "main/list"), findTF(arg_2_1, "main/list/tpl"))
	arg_2_0.tabItemList = UIItemList.New(findTF(arg_2_1, "tab/list"), findTF(arg_2_1, "tab/list/tpl"))
	arg_2_0.profileBtn = findTF(arg_2_1, "right/icon")
	arg_2_0.animation = arg_2_1:GetComponent(typeof(Animation))
	arg_2_0.dftAniEvent = arg_2_1:GetComponent(typeof(DftAniEvent))
	arg_2_0.timers = {}

	arg_2_0:RegisterEvent()
end

function var_0_0.RegisterEvent(arg_3_0)
	onButton(arg_3_0, arg_3_0.profileBtn, function()
		arg_3_0:emit(EducateCharDockMediator.GO_PROFILE, arg_3_0.selectedCharacterId)
	end, SFX_PANEL)
	arg_3_0:bind(EducateCharDockScene.MSG_CLEAR_TIP, function(arg_5_0, arg_5_1)
		arg_3_0:FlushList(arg_3_0.selectedId)
	end)
end

function var_0_0.Update(arg_6_0)
	arg_6_0:InitData()
	arg_6_0:InitTabs()
	arg_6_0:InitList()
	arg_6_0:CheckChangeFormShop()
end

function var_0_0.Show(arg_7_0)
	setActive(arg_7_0.tf, true)
end

function var_0_0.Hide(arg_8_0)
	setActive(arg_8_0.tf, false)
	arg_8_0:RemoveAllTimer()
end

function var_0_0.GetSelectedId(arg_9_0)
	return getProxy(PlayerProxy):getRawData():GetEducateCharacter()
end

function var_0_0.GetSelectedCharacterId(arg_10_0)
	local var_10_0 = arg_10_0:GetSelectedId()

	if arg_10_0.contextData.tbSkinId then
		var_10_0 = NewEducateHelper.GetSecIdBySkinId(arg_10_0.contextData.tbSkinId)
	end

	for iter_10_0, iter_10_1 in ipairs(arg_10_0.characterList) do
		if iter_10_1:IsSelected(var_10_0) then
			return iter_10_0
		end
	end

	for iter_10_2, iter_10_3 in ipairs(arg_10_0.characterList) do
		if not iter_10_3:IsLock() then
			return iter_10_2
		end
	end
end

function var_0_0.InitData(arg_11_0)
	arg_11_0.characterList = NewEducateHelper.GetEducateCharacterList()
	arg_11_0.selectedCharacterId = arg_11_0:GetSelectedCharacterId()
	arg_11_0.selectedId = arg_11_0:GetSelectedId()
end

function var_0_0.CheckChangeFormShop(arg_12_0)
	if not arg_12_0.contextData.tbSkinId then
		return
	end

	local var_12_0 = NewEducateHelper.GetSecIdBySkinId(arg_12_0.contextData.tbSkinId)
	local var_12_1 = arg_12_0.characterList[arg_12_0.selectedCharacterId].id
	local var_12_2 = pg.secretary_special_ship[var_12_0].group

	for iter_12_0, iter_12_1 in ipairs(arg_12_0.characterList) do
		if iter_12_1.id == var_12_1 then
			local var_12_3 = iter_12_1:GetGroupById(var_12_2)

			arg_12_0:emit(EducateCharDockScene.ON_SELECT, var_12_3, arg_12_0.selectedId)

			return
		end
	end
end

function var_0_0.InitTabs(arg_13_0)
	arg_13_0.tabItemList:make(function(arg_14_0, arg_14_1, arg_14_2)
		local var_14_0 = arg_14_1 + 1
		local var_14_1 = arg_13_0.characterList[var_14_0]

		if arg_14_0 == UIItemList.EventUpdate then
			setActive(arg_14_2:Find("lock"), var_14_1:IsLock())
			setActive(arg_14_2:Find("border/selected"), var_14_0 == arg_13_0.selectedCharacterId)
			setActive(arg_14_2:Find("border/normal"), var_14_0 ~= arg_13_0.selectedCharacterId)
			setActive(arg_14_2:Find("tip"), var_14_1:ShouldTip())
		elseif arg_14_0 == UIItemList.EventInit then
			GetImageSpriteFromAtlasAsync("qicon/" .. var_14_1:GetDefaultFrame(), "", arg_14_2:Find("frame"))
			onButton(arg_13_0, arg_14_2, function()
				if var_14_1:IsLock() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_character_unlock"))

					return
				end

				if var_14_0 ~= arg_13_0.selectedCharacterId then
					arg_13_0.selectedCharacterId = var_14_0

					arg_13_0.tabItemList:align(#arg_13_0.characterList)
					arg_13_0:InitList()
				end
			end)
		end
	end)
	arg_13_0.tabItemList:align(#arg_13_0.characterList)
end

function var_0_0.InitList(arg_16_0)
	arg_16_0.cards = {}

	local var_16_0 = arg_16_0.characterList[arg_16_0.selectedCharacterId]:GetGroupList()

	table.sort(var_16_0, function(arg_17_0, arg_17_1)
		return arg_17_0:GetSortWeight() < arg_17_1:GetSortWeight()
	end)
	arg_16_0:RemoveAllTimer()
	arg_16_0.uiItemList:make(function(arg_18_0, arg_18_1, arg_18_2)
		if arg_18_0 == UIItemList.EventUpdate then
			local var_18_0 = var_16_0[arg_18_1 + 1]

			arg_16_0:InitCard(arg_18_2, var_18_0, arg_18_1)
			arg_16_0:UpdateCard(arg_18_2, var_18_0)

			arg_16_0.cards[arg_18_2] = var_18_0
		end
	end)
	arg_16_0.uiItemList:align(#var_16_0)
end

function var_0_0.FlushList(arg_19_0, arg_19_1)
	arg_19_0.selectedId = arg_19_1

	arg_19_0:InitList()
	arg_19_0.tabItemList:align(#arg_19_0.characterList)
end

function var_0_0.InitCard(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = arg_20_1:Find("anim_root")
	local var_20_1 = arg_20_2:IsSp()

	setActive(var_20_0:Find("bg"), not var_20_1)
	setActive(var_20_0:Find("sp_bg"), var_20_1)
	setActive(var_20_0:Find("mask"), not var_20_1)
	setActive(var_20_0:Find("sp_mask"), var_20_1)
	setActive(var_20_0:Find("sp"), var_20_1)
	setActive(var_20_0:Find("label"), not var_20_1)
	setActive(var_20_0:Find("sp_label"), var_20_1)

	local var_20_2 = arg_20_2:GetShowPainting()

	if var_20_1 then
		arg_20_0:GetLoader():GetPaintingPrefab({
			var_20_0:Find("sp_mask/painting"),
			var_20_2,
			"tb2"
		}, true, nil)
	else
		local var_20_3 = var_20_0:Find("label/Text"):GetComponent(typeof(Image))

		var_20_3.sprite = LoadSprite("ui/EducateDockUI_atlas", arg_20_2:GetSpriteName())

		var_20_3:SetNativeSize()
		arg_20_0:GetLoader():GetPaintingPrefab({
			var_20_0:Find("mask/painting"),
			var_20_2,
			"tb2"
		}, true, nil)
	end

	onButton(arg_20_0, var_20_0, function()
		if arg_20_0.doAnim then
			return
		end

		if arg_20_2:IsLock() then
			local var_21_0 = pg.secretary_special_ship[arg_20_2.id]

			if var_21_0.unlock_type == 4 then
				local var_21_1 = var_21_0.unlock[1]
				local var_21_2 = pg.ship_skin_template[var_21_1].shop_id

				if var_21_2 ~= 0 and Goods.Create({
					shop_id = var_21_2
				}, Goods.TYPE_SKIN):inTime() then
					local var_21_3 = {}

					if PLATFORM_CODE ~= PLATFORM_JP then
						table.insert(var_21_3, function(arg_22_0)
							pg.MsgboxMgr.GetInstance():ShowMsgBox({
								content = i18n("child2_secretary_skin_confirm"),
								onYes = arg_22_0
							})
						end)
					end

					seriesAsync(var_21_3, function()
						arg_20_0:emit(EducateCharDockMediator.ON_SKIN_SHOP, var_21_1)
					end)

					return
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("child2_secretary_skin_expire"))

				return
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_lock_tip"))

			return
		end

		arg_20_0.doAnim = true

		arg_20_0.dftAniEvent:SetEndEvent(function(arg_24_0)
			arg_20_0.doAnim = nil

			arg_20_0.dftAniEvent:SetEndEvent(nil)
			arg_20_0:emit(EducateCharDockScene.ON_SELECT, arg_20_2, arg_20_0.selectedId)
		end)
		arg_20_0.animation:Play("anim_educate_chardock_grouppage_out")
	end, SFX_PANEL)
	setActive(var_20_0, false)

	arg_20_0.timers[arg_20_3] = Timer.New(function()
		setActive(var_20_0, true)
		var_20_0:GetComponent(typeof(Animation)):Play("anim_educate_chardock_tpl")
	end, math.max(1e-05, arg_20_3 * 0.066), 1)

	arg_20_0.timers[arg_20_3]:Start()
end

function var_0_0.UpdateCard(arg_26_0, arg_26_1, arg_26_2)
	local var_26_0 = arg_26_1:Find("anim_root")

	setActive(var_26_0:Find("lock"), arg_26_2:IsLock())
	setActive(var_26_0:Find("mark"), arg_26_2:IsSelected(arg_26_0.selectedId))
	setScrollText(var_26_0:Find("lock/desc/Text"), arg_26_2:GetUnlockDesc())
	setActive(var_26_0:Find("tip"), arg_26_2:ShouldTip())
end

function var_0_0.RemoveAllTimer(arg_27_0)
	for iter_27_0, iter_27_1 in pairs(arg_27_0.timers) do
		iter_27_1:Stop()

		iter_27_1 = nil
	end

	arg_27_0.timers = {}
end

function var_0_0.Destroy(arg_28_0)
	for iter_28_0, iter_28_1 in pairs(arg_28_0.cards or {}) do
		local var_28_0 = iter_28_1:IsSp() and iter_28_0:Find("sp_mask/painting") or iter_28_0:Find("mask/painting")
		local var_28_1 = iter_28_1:GetShowPainting()

		arg_28_0:GetLoader():RemoveInst(var_28_0)
	end

	pg.DelegateInfo.Dispose(arg_28_0)
	arg_28_0.dftAniEvent:SetEndEvent(nil)
	arg_28_0:RemoveAllTimer()
end

return var_0_0
