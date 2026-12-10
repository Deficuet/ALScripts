local var_0_0 = class("DockyardShipItem")

var_0_0.DetailType0 = 0
var_0_0.DetailType1 = 1
var_0_0.DetailType2 = 2
var_0_0.DetailType3 = 3
var_0_0.SKILL_COLOR = {
	COLOR_RED,
	COLOR_BLUE,
	COLOR_YELLOW
}

local var_0_1 = 0.8

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.go = arg_1_1
	arg_1_0.tr = arg_1_1.transform
	arg_1_0.hideTagFlags = arg_1_2 or {}
	arg_1_0.blockTagFlags = arg_1_3 or {}
	arg_1_0.btn = GetOrAddComponent(arg_1_1, "Button")
	arg_1_0.content = findTF(arg_1_0.tr, "content").gameObject

	setActive(findTF(arg_1_0.content, "dockyard"), true)
	setActive(findTF(arg_1_0.content, "collection"), false)

	arg_1_0.quit = findTF(arg_1_0.tr, "quit_button").gameObject
	arg_1_0.detail = findTF(arg_1_0.tr, "content/dockyard/detail").gameObject
	arg_1_0.detailLayoutTr = findTF(arg_1_0.detail, "layout")
	arg_1_0.imageQuit = arg_1_0.quit:GetComponent("Image")
	arg_1_0.imageFrame = findTF(arg_1_0.tr, "content/front/frame"):GetComponent("Image")
	arg_1_0.nameTF = findTF(arg_1_0.tr, "content/info/name_mask/name")
	arg_1_0.npc = findTF(arg_1_0.tr, "content/dockyard/npc")

	setActive(arg_1_0.npc, false)

	arg_1_0.lock = findTF(arg_1_0.tr, "content/dockyard/container/lock")
	arg_1_0.maskStatusOb = findTF(arg_1_0.tr, "content/front/status_mask")
	arg_1_0.iconStatus = findTF(arg_1_0.tr, "content/dockyard/status")
	arg_1_0.iconStatusMask = arg_1_0.iconStatus:GetComponent(typeof(RectMask2D))
	arg_1_0.iconStatusTxt = findTF(arg_1_0.tr, "content/dockyard/status/Text"):GetComponent("Text")
	arg_1_0.selectedGo = findTF(arg_1_0.tr, "content/front/selected").gameObject
	arg_1_0.energyTF = findTF(arg_1_0.tr, "content/dockyard/container/energy")
	arg_1_0.proposeTF = findTF(arg_1_0.tr, "content/dockyard/propose")

	arg_1_0.selectedGo:SetActive(false)

	arg_1_0.hpBar = findTF(arg_1_0.tr, "content/dockyard/blood")
	arg_1_0.expBuff = findTF(arg_1_0.tr, "content/expbuff")
	arg_1_0.intimacyTF = findTF(arg_1_0.tr, "content/intimacy")
	arg_1_0.detailType = var_0_0.DetailType0
	arg_1_0.proposeModel = arg_1_0.proposeTF:Find("heartShipCard(Clone)")

	if arg_1_0.proposeModel then
		arg_1_0.sg = GetComponent(arg_1_0.proposeModel, "SkeletonGraphic")
	end

	arg_1_0.activityProxy = getProxy(ActivityProxy)
	arg_1_0.userTF = findTF(arg_1_0.tr, "content/user")

	if arg_1_0.userTF then
		arg_1_0.userIconTF = arg_1_0.userTF:Find("icon"):GetComponent(typeof(Image))
		arg_1_0.userIconFrame = arg_1_0.userTF:Find("frame")
		arg_1_0.userNameTF = findTF(arg_1_0.tr, "content/user_name/Text"):GetComponent(typeof(Text))
		arg_1_0.levelTF = findTF(arg_1_0.tr, "content/dockyard/lv")
	end

	arg_1_0.tagRecommand = findTF(arg_1_0.tr, "content/recommand")
	arg_1_0.palyerId = getProxy(PlayerProxy):getRawData().id

	ClearTweenItemAlphaAndWhite(arg_1_0.go)

	arg_1_0.isClear = true
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.update(arg_3_0, arg_3_1)
	arg_3_0.isClear = false

	TweenItemAlphaAndWhite(arg_3_0.go)

	if arg_3_0.proposeModel then
		LeanTween.cancel(arg_3_0.proposeModel)
		LeanTween.value(go(arg_3_0.proposeModel), 0, 1, 0.4):setOnUpdate(System.Action_float(function(arg_4_0)
			arg_3_0.sg.color = Color.New(1, 1, 1, arg_4_0)
		end))
	end

	if arg_3_1 then
		arg_3_0.go.name = arg_3_1.configId
	end

	if arg_3_0.shipVO ~= arg_3_1 then
		arg_3_0.shipVO = arg_3_1

		arg_3_0:flush()
		arg_3_0:flushDetail()
	end

	setActive(arg_3_0.nameTF, false)
	setActive(arg_3_0.nameTF, true)

	if not IsNil(arg_3_0.levelTF) then
		setActive(arg_3_0.levelTF, false)
		setActive(arg_3_0.levelTF, true)
	end
end

function var_0_0.updateDetail(arg_5_0, arg_5_1)
	arg_5_0.detailType = arg_5_1

	arg_5_0:flushDetail()
end

function var_0_0.updateSelected(arg_6_0, arg_6_1)
	arg_6_0.selected = arg_6_1

	arg_6_0.selectedGo:SetActive(arg_6_0.selected)

	if arg_6_0.selected then
		if not arg_6_0.selectedTwId then
			arg_6_0.selectedTwId = LeanTween.alpha(arg_6_0.selectedGo.transform, 0.5, var_0_1):setFrom(0):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId
		end
	elseif arg_6_0.selectedTwId then
		LeanTween.cancel(arg_6_0.selectedTwId)

		arg_6_0.selectedTwId = nil
	end
end

function var_0_0.flush(arg_7_0)
	local var_7_0 = arg_7_0.shipVO
	local var_7_1 = tobool(var_7_0)

	if var_7_1 then
		if not var_7_0:getConfigTable() then
			return
		end

		flushShipCard(arg_7_0.tr, var_7_0)

		local var_7_2 = var_7_0:isActivityNpc()

		setActive(arg_7_0.npc, var_7_2)

		if arg_7_0.lock then
			arg_7_0.lock.gameObject:SetActive(var_7_0:GetLockState() == Ship.LOCK_STATE_LOCK)
		end

		local var_7_3 = var_7_0.energy <= Ship.ENERGY_MID

		if var_7_3 then
			local var_7_4 = LoadSprite("energy", var_7_0:getEnergyPrint())

			if not var_7_4 then
				warning("找不到疲劳")
			end

			setImageSprite(arg_7_0.energyTF, var_7_4)
		end

		setActive(arg_7_0.energyTF, var_7_3)
		setText(arg_7_0.nameTF, var_7_0:GetColorName(shortenString(var_7_0:getName(), PLATFORM_CODE == PLATFORM_US and 6 or 7)))

		local var_7_5

		if var_7_0.user then
			local var_7_6 = Clone(var_7_0)

			var_7_6.id = GuildAssaultFleet.GetRealId(var_7_6.id)
			var_7_5 = ShipStatus.ShipStatusToTag(var_7_6, arg_7_0.hideTagFlags)
		else
			var_7_5 = ShipStatus.ShipStatusToTag(var_7_0, arg_7_0.hideTagFlags)
		end

		if var_7_5 then
			arg_7_0.iconStatusTxt.text = var_7_5[3]

			LoadSpriteAsync(var_7_5[1], var_7_5[2], function(arg_8_0)
				setImageSprite(arg_7_0.iconStatus, arg_8_0, true)
				setActive(arg_7_0.iconStatus, true)

				if var_7_5[1] == "shipstatus" then
					arg_7_0.iconStatus.sizeDelta = Vector2(195, 36)
					arg_7_0.iconStatusTxt.fontSize = 30
				end

				arg_7_0.iconStatusMask.enabled = false
			end)
		else
			setActive(arg_7_0.iconStatus, false)
		end

		if not LOCK_PROPOSE then
			if arg_7_0.proposeModel then
				arg_7_0.sg.enabled = arg_7_0:CheckHeartState()
			elseif arg_7_0:CheckHeartState() and not arg_7_0:GetLoader():GetInstRequest(arg_7_0.proposeTF) then
				arg_7_0:GetLoader():RegisterInst(arg_7_0.proposeTF, arg_7_0:GetLoader():GetPrefab("ui/heartShipCard", "", false, function(arg_9_0)
					arg_7_0.proposeModel = arg_9_0
					arg_7_0.sg = GetComponent(arg_7_0.proposeModel, "SkeletonGraphic")

					arg_7_0.proposeModel.transform:SetParent(arg_7_0.proposeTF, false)

					arg_7_0.sg.enabled = arg_7_0:CheckHeartState()
				end))
			end
		end

		if arg_7_0.hpBar then
			setActive(arg_7_0.hpBar, false)
		end

		arg_7_0:UpdateExpBuff()
		arg_7_0:updateNpcTfPosY()
	end

	if arg_7_0.userTF then
		arg_7_0:UpdateUser(var_7_0)
	end

	arg_7_0.content:SetActive(var_7_1)
	arg_7_0.quit:SetActive(not var_7_1)

	arg_7_0.btn.targetGraphic = var_7_1 and arg_7_0.imageFrame or arg_7_0.imageQuit
end

function var_0_0.CheckHeartState(arg_10_0)
	if tobool(arg_10_0.shipVO) then
		local var_10_0, var_10_1 = arg_10_0.shipVO:getIntimacyIcon()
		local var_10_2 = arg_10_0.shipVO:isActivityNpc()

		return var_10_1 and not var_10_2
	end

	return false
end

local var_0_2 = {
	90,
	60,
	30
}

function var_0_0.updateNpcTfPosY(arg_11_0)
	if isActive(arg_11_0.npc) then
		local var_11_0 = 1
		local var_11_1 = findTF(arg_11_0.tr, "content/energy")

		if isActive(var_11_1) then
			var_11_0 = var_11_0 + 1
		end

		if isActive(arg_11_0.intimacyTF) then
			var_11_0 = var_11_0 + 1
		end

		local var_11_2 = arg_11_0.npc.anchoredPosition

		var_11_2.y = var_0_2[var_11_0]
		arg_11_0.npc.anchoredPosition = var_11_2
	end
end

function var_0_0.UpdateUser(arg_12_0, arg_12_1)
	local var_12_0 = tobool(arg_12_1) and arg_12_1.user
	local var_12_1 = var_12_0 and var_12_0.id ~= arg_12_0.palyerId

	setActive(arg_12_0.userTF, var_12_1 and arg_12_0.detailType == var_0_0.DetailType0)
	setActive(arg_12_0.userNameTF.gameObject.transform.parent, var_12_1)

	if var_12_1 and var_12_0 ~= arg_12_0.user then
		local var_12_2 = Ship.New({
			configId = var_12_0.icon
		})

		LoadSpriteAsync("qicon/" .. var_12_2:getPrefab(), "", function(arg_13_0)
			arg_12_0.userIconTF.sprite = arg_13_0
		end)

		local var_12_3 = AttireFrame.attireFrameRes(var_12_0, false, AttireConst.TYPE_ICON_FRAME, var_12_0.propose)

		arg_12_0:GetLoader():RemoveInst(arg_12_0.userIconFrame)
		arg_12_0:GetLoader():RegisterInst(arg_12_0.userIconFrame, arg_12_0:GetLoader():GetPrefab("IconFrame/" .. var_12_3, "", true, function(arg_14_0)
			arg_14_0.name = var_12_3

			setParent(arg_14_0, arg_12_0.userIconFrame, false)
		end))

		arg_12_0.userNameTF.text = var_12_0.name
		arg_12_0.user = var_12_0

		setAnchoredPosition(arg_12_0.levelTF, {
			x = -108
		})
	else
		setAnchoredPosition(arg_12_0.levelTF, {
			x = -16
		})
	end
end

function var_0_0.flushDetail(arg_15_0)
	local var_15_0 = arg_15_0.shipVO
	local var_15_1 = tobool(var_15_0)

	if var_15_1 and arg_15_0.detailType > var_0_0.DetailType0 then
		local var_15_2 = var_15_0:getShipProperties()
		local var_15_3 = {
			{
				AttributeType.Durability,
				AttributeType.Cannon,
				AttributeType.Torpedo,
				AttributeType.Air,
				AttributeType.Reload,
				AttributeType.Intimacy
			},
			{
				AttributeType.ArmorType,
				AttributeType.AntiAircraft,
				AttributeType.Dodge,
				AttributeType.AntiSub,
				AttributeType.Expend
			},
			{}
		}
		local var_15_4 = var_15_0:getShipCombatPower()
		local var_15_5
		local var_15_6

		if arg_15_0.detailType == var_0_0.DetailType3 then
			var_15_5 = var_15_0:getDisplaySkillIds()
			var_15_6 = pg.skill_data_template
		end

		for iter_15_0 = 1, 6 do
			local var_15_7 = arg_15_0.detailLayoutTr:GetChild(iter_15_0 - 1)
			local var_15_8 = true
			local var_15_9 = var_15_7:GetChild(0):GetComponent("Text")
			local var_15_10 = var_15_7:GetChild(1):GetComponent("Text")

			var_15_9.alignment = TextAnchor.MiddleLeft
			var_15_10.alignment = TextAnchor.MiddleRight

			local var_15_11 = var_15_3[arg_15_0.detailType][iter_15_0]

			if arg_15_0.detailType == var_0_0.DetailType1 then
				if iter_15_0 == 6 then
					local var_15_12, var_15_13 = arg_15_0.shipVO:getIntimacyDetail()

					var_15_9.text = AttributeType.Type2Name(var_15_11)
					var_15_10.text = setColorStr(var_15_13, var_15_12 <= var_15_13 and COLOR_GREEN or COLOR_WHITE)
				else
					local var_15_14 = tostring(math.floor(var_15_2[var_15_11]))

					var_15_9.text = AttributeType.Type2Name(var_15_11)
					var_15_10.text = setColorStr(var_15_14, arg_15_0:canModAttr(var_15_0, var_15_11, var_15_2) and COLOR_GREEN or COLOR_WHITE)
				end
			elseif arg_15_0.detailType == var_0_0.DetailType2 then
				if iter_15_0 == 1 then
					var_15_9.alignment = TextAnchor.MiddleCenter
					var_15_9.text = var_15_0:getShipArmorName()
					var_15_10.text = ""
				elseif iter_15_0 == 5 then
					local var_15_15 = var_15_0:getBattleTotalExpend()

					var_15_9.text = AttributeType.Type2Name(AttributeType.Expend)
					var_15_10.text = tostring(math.floor(var_15_15))
				elseif iter_15_0 == 6 then
					var_15_9.text = setColorStr(i18n("word_synthesize_power"), COLOR_GREEN)
					var_15_10.text = tostring(var_15_4)
				else
					var_15_9.text = AttributeType.Type2Name(var_15_11)
					var_15_10.text = tostring(math.floor(var_15_2[var_15_11]))
				end
			elseif arg_15_0.detailType == var_0_0.DetailType3 then
				local var_15_16 = var_15_5[iter_15_0]

				if var_15_16 and var_15_0.skills[var_15_16] and var_15_6[var_15_16].max_level ~= 1 then
					local var_15_17 = var_15_0.skills[var_15_16]
					local var_15_18 = var_0_0.SKILL_COLOR[pg.skill_data_template[var_15_17.id].type] or COLOR_WHITE

					var_15_9.alignment = TextAnchor.MiddleLeft
					var_15_9.text = setColorStr(i18n("skill") .. iter_15_0, var_15_18)

					local var_15_19 = var_15_17.level == var_15_6[var_15_16].max_level and "Lv.Max" or "Lv." .. var_15_17.level

					var_15_10.text = setColorStr(var_15_19, var_15_18)
				else
					var_15_8 = false
				end
			end

			setActive(var_15_7, var_15_8)
		end
	end

	arg_15_0.detail:SetActive(var_15_1 and arg_15_0.detailType > var_0_0.DetailType0)

	if arg_15_0.userTF then
		arg_15_0:UpdateUser(var_15_0)
	end

	arg_15_0:UpdateRecommandTag(var_15_0)
end

function var_0_0.UpdateRecommandTag(arg_16_0, arg_16_1)
	if arg_16_1 and arg_16_0.tagRecommand then
		local var_16_0 = defaultValue(arg_16_1.guildRecommand, false)

		setActive(arg_16_0.tagRecommand, var_16_0)
	end
end

function var_0_0.canModAttr(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	if arg_17_1:isBluePrintShip() then
		return arg_17_1:getBluePrint():isMaxIntensifyLevel()
	elseif arg_17_1:isMetaShip() then
		return arg_17_1:getMetaCharacter():isMaxRepairExp()
	elseif not ShipModAttr.ATTR_TO_INDEX[arg_17_2] then
		return true
	elseif arg_17_1:getModAttrTopLimit(arg_17_2) == 0 then
		return true
	else
		local var_17_0 = arg_17_1.level >= 100 or arg_17_1.level == arg_17_1:getMaxLevel()
		local var_17_1 = arg_17_1:getModAttrBaseMax(arg_17_2)

		return var_17_0 and var_17_1 <= arg_17_3[arg_17_2]
	end
end

function var_0_0.updateBlackBlock(arg_18_0, arg_18_1)
	local var_18_0 = false

	if arg_18_0.shipVO then
		for iter_18_0, iter_18_1 in pairs(arg_18_0.blockTagFlags) do
			if iter_18_1 and arg_18_0.shipVO:getFlag(iter_18_0) then
				var_18_0 = true

				break
			end
		end

		if not var_18_0 and arg_18_1 then
			local var_18_1 = getProxy(BayProxy)

			for iter_18_2, iter_18_3 in ipairs(arg_18_1) do
				local var_18_2 = var_18_1:getShipById(iter_18_3)

				if var_18_2 and arg_18_0.shipVO:isSameKind(var_18_2) then
					var_18_0 = var_18_2.id ~= arg_18_0.shipVO.id

					break
				end
			end
		end
	end

	if arg_18_0.maskStatusOb then
		setActive(arg_18_0.maskStatusOb, var_18_0)
	end
end

function var_0_0.updateWorld(arg_19_0)
	local var_19_0 = arg_19_0.shipVO

	if var_19_0:getFlag("inWorld") then
		local var_19_1 = WorldConst.FetchWorldShip(var_19_0.id)

		setActive(arg_19_0.hpBar, true)

		local var_19_2 = arg_19_0.hpBar:Find("fillarea/green")
		local var_19_3 = arg_19_0.hpBar:Find("fillarea/red")

		setActive(var_19_2, var_19_1:IsHpSafe())
		setActive(var_19_3, not var_19_1:IsHpSafe())

		arg_19_0.hpBar:GetComponent(typeof(Slider)).fillRect = var_19_1:IsHpSafe() and var_19_2 or var_19_3

		setSlider(arg_19_0.hpBar, 0, 10000, var_19_1.hpRant)
		setActive(arg_19_0.hpBar:Find("broken"), var_19_1:IsBroken())

		if arg_19_0.maskStatusOb then
			setActive(arg_19_0.maskStatusOb, not var_19_1:IsAlive())
		end
	end
end

function var_0_0.UpdateExpBuff(arg_20_0)
	local var_20_0 = arg_20_0.shipVO
	local var_20_1 = arg_20_0.activityProxy:getBuffShipList()[var_20_0:getGroupId()]

	setActive(arg_20_0.expBuff, false)
	setActive(arg_20_0.expBuff, var_20_1 ~= nil)

	if var_20_1 then
		local var_20_2 = var_20_1 / 100
		local var_20_3 = var_20_1 % 100
		local var_20_4 = tostring(var_20_2)

		if var_20_3 > 0 then
			var_20_4 = var_20_4 .. "." .. tostring(var_20_3)
		end

		setText(arg_20_0.expBuff:Find("text"), string.format("EXP +%s%%", var_20_4))
	end
end

function var_0_0.clear(arg_21_0)
	ClearTweenItemAlphaAndWhite(arg_21_0.go)

	if arg_21_0.selectedTwId then
		LeanTween.cancel(arg_21_0.selectedTwId)

		arg_21_0.selectedTwId = nil
	end

	arg_21_0.isClear = true

	if arg_21_0.userIconFrame then
		arg_21_0:GetLoader():RemoveInst(arg_21_0.userIconFrame)
	end

	if arg_21_0.proposeTF then
		arg_21_0:GetLoader():RemoveInst(arg_21_0.proposeTF)

		arg_21_0.proposeModel = nil
	end
end

function var_0_0.updateIntimacy(arg_22_0, arg_22_1)
	local var_22_0 = arg_22_0.shipVO

	if not var_22_0 then
		return
	end

	local var_22_1 = findTF(arg_22_0.tr, "content/energy")

	if isActive(var_22_1) then
		arg_22_0.intimacyTF = findTF(arg_22_0.tr, "content/intimacy_with_energy")

		setActive(findTF(arg_22_0.tr, "content/intimacy"), false)
	else
		arg_22_0.intimacyTF = findTF(arg_22_0.tr, "content/intimacy")

		setActive(findTF(arg_22_0.tr, "content/intimacy_with_energy"), false)
	end

	local var_22_2, var_22_3 = var_22_0:getIntimacyDetail()

	setText(findTF(arg_22_0.intimacyTF, "Text"), var_22_3)

	if var_22_3 == 100 or var_22_3 == 200 then
		setText(findTF(arg_22_0.intimacyTF, "Text"), setColorStr(var_22_3, "#ff8d8d"))
	end

	setActive(arg_22_0.intimacyTF, arg_22_1)
	arg_22_0:updateNpcTfPosY()
end

function var_0_0.updateIntimacyEnergy(arg_23_0, arg_23_1)
	local var_23_0 = arg_23_0.tr:Find("content/energy")
	local var_23_1 = arg_23_0.shipVO

	setActive(arg_23_0.tr:Find("content/energy"), var_23_1 and arg_23_1)

	if arg_23_1 and tobool(var_23_1) then
		local var_23_2 = LoadSprite("energy", var_23_1:getEnergyPrint())

		setImageSprite(var_23_0:Find("icon/img"), var_23_2, true)
		setText(var_23_0:Find("Text"), var_23_1:getEnergy())
		setActive(var_23_0:Find("Text"), false)
		setActive(var_23_0:Find("Text"), true)
	end
end

return var_0_0
