local var_0_0 = class("AttireDescPanel")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0._go = arg_2_1
	arg_2_0._tf = tf(arg_2_1)
	arg_2_0.icon = findTF(arg_2_0._tf, "icon")
	arg_2_0.frame = findTF(arg_2_0._tf, "frame")
	arg_2_0.chatContainer = findTF(arg_2_0._tf, "chatContainer")
	arg_2_0.conditionTF = findTF(arg_2_0._tf, "condition")
	arg_2_0.nameTxt = findTF(arg_2_0._tf, "name/Text"):GetComponent(typeof(Text))
	arg_2_0.stateTxt = findTF(arg_2_0._tf, "get_info/lock"):GetComponent(typeof(Text))
	arg_2_0.timeTxt = findTF(arg_2_0._tf, "get_info/time"):GetComponent(typeof(Text))
	arg_2_0.conditionTxt = findTF(arg_2_0._tf, "condition/Text"):GetComponent(typeof(Text))
	arg_2_0.applyBtn = findTF(arg_2_0._tf, "apply_btn")
	arg_2_0.applyingBtn = findTF(arg_2_0._tf, "applying_btn")
	arg_2_0.getBtn = findTF(arg_2_0._tf, "get_btn")
end

function var_0_0.Update(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0:UpdateIconDesc(arg_3_1, arg_3_2)

	arg_3_0.nameTxt.text = HXSet.hxLan(arg_3_1:getConfig("name"))

	local var_3_0 = arg_3_1:isOwned()
	local var_3_1 = var_3_0 and i18n("word_got") or i18n("word_not_get")

	arg_3_0.stateTxt.text = setColorStr(var_3_1, var_3_0 and "#3DC6FFFF" or "#a5afdf")

	local var_3_2 = arg_3_1:expiredType()

	arg_3_0:RemoveTimer()

	if var_3_0 and var_3_2 then
		arg_3_0:AddTimer(arg_3_1, arg_3_2)
	elseif var_3_0 and not var_3_2 then
		arg_3_0.timeTxt.text = ""
	elseif not var_3_0 then
		arg_3_0.timeTxt.text = ""
	end

	arg_3_0.conditionTxt.text = HXSet.hxLan(arg_3_1:getConfig("desc"))

	local var_3_3 = arg_3_1:getState()
	local var_3_4 = arg_3_2:getAttireByType(arg_3_1:getType()) == arg_3_1.id

	setActive(arg_3_0.applyBtn, var_3_3 == AttireFrame.STATE_UNLOCK and not var_3_4)
	setActive(arg_3_0.applyingBtn, var_3_3 == AttireFrame.STATE_UNLOCK and var_3_4)
	setActive(arg_3_0.getBtn, var_3_3 == AttireFrame.STATE_LOCK)
end

function var_0_0.UpdateIconDesc(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_1:getType() == AttireConst.TYPE_ICON_FRAME
	local var_4_1 = arg_4_1:getType() == AttireConst.TYPE_CHAT_FRAME

	if arg_4_0.loadedIcon and arg_4_0.loadedIconTF then
		local var_4_2 = arg_4_0.loadedIcon:getIcon()

		if var_4_1 then
			arg_4_0.loadedIconTF.transform:Find("Text"):GetComponent(typeof(Text)).supportRichText = false
		end
	end

	if arg_4_0.prefabRequest then
		arg_4_0:GetLoader():CancelRequest(arg_4_0.prefabRequest)

		arg_4_0.prefabRequest = nil
	end

	if var_4_0 then
		if not arg_4_0.startList then
			arg_4_0.startList = UIItemList.New(findTF(arg_4_0._tf, "stars"), findTF(arg_4_0._tf, "stars/tpl"))
		end

		local var_4_3 = arg_4_1:getIcon()

		arg_4_0.prefabRequest = arg_4_0:GetLoader():GetPrefab(var_4_3, arg_4_1:getConfig("id"), true, function(arg_5_0)
			arg_4_0.loadedIcon = arg_4_1
			arg_4_0.loadedIconTF = arg_5_0

			setParent(arg_5_0, arg_4_0.frame, false)
		end)

		local var_4_4 = arg_4_2:GetSecretaryShip()

		LoadSpriteAsync("qicon/" .. var_4_4:getPrefab(), "", function(arg_6_0)
			arg_4_0.icon:GetComponent(typeof(Image)).sprite = arg_6_0
		end)
		arg_4_0.startList:align(var_4_4:getStar())
	elseif var_4_1 then
		LoadSpriteAsync("ChatFrame4Display/" .. arg_4_1:getConfig("id"), "", function(arg_7_0)
			local var_7_0 = arg_4_0.icon:GetComponent(typeof(Image))

			var_7_0.sprite = arg_7_0

			var_7_0:SetNativeSize()
		end)
	end
end

function var_0_0.AddTimer(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = arg_8_1:getExpiredTime()

	arg_8_0.timer = Timer.New(function()
		local var_9_0 = pg.TimeMgr.GetInstance():GetServerTime()
		local var_9_1 = var_8_0 - var_9_0

		if var_9_1 > 0 then
			arg_8_0.timeTxt.text = "/ " .. attireTimeStamp(var_9_1)
		else
			arg_8_0:Update(arg_8_1, arg_8_2)
			arg_8_0:RemoveTimer()
		end
	end, 1, -1)

	arg_8_0.timer:Start()
	arg_8_0.timer.func()
end

function var_0_0.RemoveTimer(arg_10_0)
	if arg_10_0.timer then
		arg_10_0.timer:Stop()

		arg_10_0.timer = nil
	end
end

function var_0_0.Dispose(arg_11_0)
	arg_11_0:RemoveTimer()
end

return var_0_0
