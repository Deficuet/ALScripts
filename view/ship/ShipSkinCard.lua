local var_0_0 = class("ShipSkinCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.go = arg_2_1
	arg_2_0.tr = arg_2_1.transform
	arg_2_0.painting = findTF(arg_2_0.tr, "bg/mask/painting")
	arg_2_0.paintingDefaultAngle = arg_2_0.painting.localEulerAngles
	arg_2_0.nameBar = findTF(arg_2_0.tr, "bg/desc/name_bar")
	arg_2_0.name = findTF(arg_2_0.nameBar, "name")
	arg_2_0.effectBar = findTF(arg_2_0.tr, "bg/desc/effect_bar")
	arg_2_0.effect = findTF(arg_2_0.effectBar, "effect")
	arg_2_0.bgUsing = findTF(arg_2_0.tr, "bg/bg_using")
	arg_2_0.bgMark = findTF(arg_2_0.tr, "bg/bg_mark")
	arg_2_0.picNotBuy = findTF(arg_2_0.bgMark, "bg/pic_not_buy")
	arg_2_0.picActivity = findTF(arg_2_0.bgMark, "bg/pic_activity")
	arg_2_0.picPropose = findTF(arg_2_0.bgMark, "bg/pic_propose")
	arg_2_0.picShare = findTF(arg_2_0.bgMark, "bg/pic_share")
	arg_2_0.outline = findTF(arg_2_0.tr, "bg/outline")
	arg_2_0.tags = findTF(arg_2_0.tr, "bg/tags")
	arg_2_0.timelimitTag = findTF(arg_2_0.tr, "bg/timelimit")
	arg_2_0.timelimitTimeTxt = findTF(arg_2_0.tr, "bg/timelimit_time")
	arg_2_0.shareFlag = findTF(arg_2_0.tr, "bg/share")
	arg_2_0.npcFlag = findTF(arg_2_0.tr, "bg/npc")
	arg_2_0.changeSkinTF = findTF(arg_2_0.tr, "bg/change_skin")
	arg_2_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_2_0.changeSkinTF, "ToggleUI"))

	setActive(arg_2_0.changeSkinTF, false)
	setActive(arg_2_0.timelimitTag, false)
	setActive(arg_2_0.timelimitTimeTxt, false)

	arg_2_0.hideObjToggleTF = findTF(arg_2_0.tr, "hideObjToggle")

	setActive(arg_2_0.hideObjToggleTF, false)

	arg_2_0.hideObjToggle = GetComponent(arg_2_0.hideObjToggleTF, typeof(Toggle))

	setText(findTF(arg_2_0.hideObjToggleTF, "Label"), i18n("paint_hide_other_obj_tip"))
end

function var_0_0.updateSkin(arg_3_0, arg_3_1, arg_3_2)
	if arg_3_0.skin ~= arg_3_1 or arg_3_0.own ~= arg_3_2 then
		arg_3_0.skin = arg_3_1
		arg_3_0.own = arg_3_2

		setActive(arg_3_0.nameBar, true)
		setActive(arg_3_0.effectBar, false)
		setActive(arg_3_0.shareFlag, false)
		setText(arg_3_0.name, shortenString(arg_3_1.name, 7))

		local var_3_0 = not arg_3_2

		setActive(arg_3_0.bgMark, var_3_0)

		if var_3_0 then
			setActive(arg_3_0.picNotBuy, false)
			setActive(arg_3_0.picActivity, false)
			setActive(arg_3_0.picPropose, false)
			setActive(arg_3_0.picShare, false)

			if arg_3_1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
				setActive(arg_3_0.picPropose, true)
			elseif arg_3_0.skin.shop_id > 0 then
				setActive(arg_3_0.picNotBuy, true)
			elseif _.any(pg.activity_shop_template.all, function(arg_4_0)
				local var_4_0 = pg.activity_shop_template[arg_4_0]

				return var_4_0.commodity_type == DROP_TYPE_SKIN and var_4_0.commodity_id == arg_3_0.skin.id
			end) or _.any(pg.activity_shop_extra.all, function(arg_5_0)
				local var_5_0 = pg.activity_shop_extra[arg_5_0]

				return var_5_0.commodity_type == DROP_TYPE_SKIN and var_5_0.commodity_id == arg_3_0.skin.id
			end) then
				setActive(arg_3_0.picActivity, true)
			else
				setActive(arg_3_0.picActivity, true)
			end
		end

		setActive(arg_3_0.tags, true)

		for iter_3_0 = 0, arg_3_0.tags.childCount - 1 do
			setActive(arg_3_0.tags:GetChild(iter_3_0), false)
		end

		_.each(arg_3_1.tag, function(arg_6_0)
			setActive(arg_3_0.tags:Find("tag" .. arg_6_0), true)
		end)
		arg_3_0:flushSkin()
	end
end

function var_0_0.updateData(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	if arg_7_0.ship ~= arg_7_1 or arg_7_0.skin ~= arg_7_2 or arg_7_0.own ~= arg_7_3 or arg_7_0.skinId ~= arg_7_2.id then
		arg_7_0.ship = arg_7_1
		arg_7_0.skin = arg_7_2
		arg_7_0.own = arg_7_3
		arg_7_0.skinId = arg_7_0.skin.id

		local var_7_0 = ShipSkin.GetChangeSkinData(arg_7_0.skin.id)

		if arg_7_3 and var_7_0 then
			setActive(arg_7_0.changeSkinTF, true)
		else
			setActive(arg_7_0.changeSkinTF, false)
		end

		if var_7_0 then
			arg_7_0.changeSkinToggle:setShipData(arg_7_0.skin.id, arg_7_0.ship:GetShipPhantomMark())
			setActive(arg_7_0.changeSkinTF, not arg_7_0.changeSkinToggle:IsAsmrSkin())
		end

		setActive(arg_7_0.nameBar, true)
		setActive(arg_7_0.effectBar, false)
		setText(arg_7_0.name, shortenString(arg_7_2.name, 7))

		local var_7_1 = arg_7_0.skin.id == arg_7_0.ship:getConfig("skin_id")
		local var_7_2 = ShipSkin.IsShareSkin(arg_7_0.ship, arg_7_0.skin.id)
		local var_7_3 = false

		if var_7_2 then
			var_7_3 = ShipSkin.CanUseShareSkinForShip(arg_7_0.ship, arg_7_0.skin.id)
		end

		setActive(arg_7_0.shareFlag, var_7_2)

		local var_7_4 = not var_7_1 and not arg_7_3 or var_7_2 and not var_7_3

		setActive(arg_7_0.bgMark, var_7_4)

		if var_7_4 then
			setActive(arg_7_0.picNotBuy, false)
			setActive(arg_7_0.picActivity, false)
			setActive(arg_7_0.picPropose, false)
			setActive(arg_7_0.picShare, false)

			if arg_7_2.skin_type == ShipSkin.SKIN_TYPE_PROPOSE then
				setActive(arg_7_0.picPropose, true)
			elseif not arg_7_3 and arg_7_0.skin.shop_id > 0 then
				setActive(arg_7_0.picNotBuy, true)
			elseif not arg_7_3 and (_.any(pg.activity_shop_template.all, function(arg_8_0)
				local var_8_0 = pg.activity_shop_template[arg_8_0]

				return var_8_0.commodity_type == DROP_TYPE_SKIN and var_8_0.commodity_id == arg_7_0.skin.id
			end) or _.any(pg.activity_shop_extra.all, function(arg_9_0)
				local var_9_0 = pg.activity_shop_extra[arg_9_0]

				return var_9_0.commodity_type == DROP_TYPE_SKIN and var_9_0.commodity_id == arg_7_0.skin.id
			end)) then
				setActive(arg_7_0.picActivity, true)
			elseif var_7_2 and not var_7_3 then
				setActive(arg_7_0.picShare, true)
			else
				setActive(arg_7_0.picActivity, true)
			end
		end

		setActive(arg_7_0.tags, true)

		for iter_7_0 = 0, arg_7_0.tags.childCount - 1 do
			setActive(arg_7_0.tags:GetChild(iter_7_0), false)
		end

		_.each(arg_7_2.tag, function(arg_10_0)
			setActive(arg_7_0.tags:Find("tag" .. arg_10_0), true)
		end)
		arg_7_0:flushSkin()

		local var_7_5 = arg_7_0.skin.id

		if ShipSkin.IsChangeSkin(arg_7_0.skin.id) then
			var_7_5 = ShipSkin.GetChangeSkinMainId(arg_7_0.skin.id)
		end

		local var_7_6 = getProxy(ShipSkinProxy):getSkinById(var_7_5)
		local var_7_7 = var_7_6 and var_7_6:isExpireType() and not var_7_6:isExpired()

		setActive(arg_7_0.timelimitTag, var_7_7)
		setActive(arg_7_0.timelimitTimeTxt, var_7_7)

		if arg_7_0.skinTimer then
			arg_7_0.skinTimer:Stop()
		end

		if var_7_7 then
			arg_7_0.skinTimer = Timer.New(function()
				local var_11_0 = skinTimeStamp(var_7_6:getRemainTime())

				setText(arg_7_0.timelimitTimeTxt:Find("Text"), var_11_0)
			end, 1, -1)

			arg_7_0.skinTimer:Start()
			arg_7_0.skinTimer.func()
		end
	end

	UpdateNpcTag(arg_7_0.npcFlag, arg_7_0.ship)
end

function var_0_0.updateSelected(arg_12_0, arg_12_1)
	if arg_12_0.selected ~= arg_12_1 then
		arg_12_0.selected = arg_12_1

		setActive(arg_12_0.outline, tobool(arg_12_0.selected))
	end
end

function var_0_0.updateUsing(arg_13_0, arg_13_1)
	if arg_13_0.using ~= arg_13_1 then
		arg_13_0.using = arg_13_1

		setActive(arg_13_0.bgUsing, arg_13_0.using)
	end
end

function var_0_0.flushSkin(arg_14_0)
	arg_14_0:loadPainting()
end

function var_0_0.clearPainting(arg_15_0)
	if arg_15_0.paintingName then
		arg_15_0:GetLoader():RemoveInst(arg_15_0.painting)

		arg_15_0.paintingName = nil
	end
end

function var_0_0.loadPainting(arg_16_0)
	arg_16_0.paintingName = arg_16_0.skin and arg_16_0.skin.painting or "unknown"

	local var_16_0 = checkABExist("painting/" .. arg_16_0.paintingName .. "_n")

	setActive(arg_16_0.hideObjToggle, var_16_0)

	arg_16_0.hideObjToggle.isOn = PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_16_0.paintingName, 0) ~= 0

	arg_16_0:GetLoader():GetPaintingPrefab({
		arg_16_0.painting,
		arg_16_0.paintingName,
		"pifu",
		[6] = {
			skinID = arg_16_0.skin.id,
			rotateZ = arg_16_0.paintingDefaultAngle
		}
	}, true, nil)
end

function var_0_0.clear(arg_17_0)
	arg_17_0:clearPainting()

	arg_17_0.skin = nil
	arg_17_0.selected = nil
	arg_17_0.using = nil

	if arg_17_0.skinTimer then
		arg_17_0.skinTimer:Stop()

		arg_17_0.skinTimer = nil
	end
end

return var_0_0
