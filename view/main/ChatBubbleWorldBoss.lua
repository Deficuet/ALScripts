local var_0_0 = class("ChatBubbleWorldBoss")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.tf = tf(arg_2_1)
	arg_2_0.interactable = defaultValue(arg_2_2, true)
	arg_2_0.nameTF = findTF(arg_2_0.tf, "desc/name"):GetComponent("Text")
	arg_2_0.face = findTF(arg_2_0.tf, "face/content")
	arg_2_0.circle = findTF(arg_2_0.tf, "shipicon/frame")
	arg_2_0.timeTF = findTF(arg_2_0.tf, "time"):GetComponent("Text")
	arg_2_0.headTF = findTF(arg_2_0.tf, "shipicon/icon"):GetComponent("Image")
	arg_2_0.stars = findTF(arg_2_0.tf, "shipicon/stars")
	arg_2_0.star = findTF(arg_2_0.stars, "star")
	arg_2_0.dutyTF = findTF(arg_2_0.tf, "desc/duty")
	arg_2_0.channel = findTF(arg_2_0.tf, "desc/channel")
	arg_2_0.chatframe = findTF(arg_2_0.tf, "chat_fram")
	arg_2_0.chatContent = findTF(arg_2_0.tf, "chat_fram/Text"):GetComponent("Text")
	arg_2_0.chatframeSel = findTF(arg_2_0.tf, "chat_fram/sel")
	arg_2_0.chatframeUnsel = findTF(arg_2_0.tf, "chat_fram/unsel")

	setActive(arg_2_0.chatframeSel, true)
	setActive(arg_2_0.chatframeUnsel, false)
end

function var_0_0.update(arg_3_0, arg_3_1)
	if arg_3_0.data == arg_3_1 then
		return
	end

	arg_3_0.data = arg_3_1

	local var_3_0 = false
	local var_3_1 = arg_3_1.player

	if var_3_1.icon == 0 then
		var_3_1.icon = 101171
	end

	local var_3_2 = var_3_1.propose

	arg_3_0.nameTF.text = var_3_1.name

	local var_3_3 = arg_3_1.timestamp
	local var_3_4 = getOfflineTimeStamp(var_3_3)

	arg_3_0.timeTF.text = var_3_4

	local var_3_5 = pg.ship_data_statistics[var_3_1.icon]
	local var_3_6 = Ship.New({
		configId = var_3_5.id
	})
	local var_3_7 = arg_3_0.stars.childCount
	local var_3_8 = var_3_6:getStar()

	for iter_3_0 = var_3_7, var_3_8 - 1 do
		cloneTplTo(arg_3_0.star, arg_3_0.stars)
	end

	local var_3_9 = arg_3_0.stars.childCount

	for iter_3_1 = 0, var_3_9 - 1 do
		arg_3_0.stars:GetChild(iter_3_1).gameObject:SetActive(iter_3_1 < var_3_5.star)
	end

	if arg_3_0.channel then
		local var_3_10 = LoadSprite("channel", ChatConst.GetChannelSprite(arg_3_1.type) .. "_1920")

		setImageSprite(arg_3_0.channel, var_3_10, true)
	end

	arg_3_0.headTF.color = Color.New(1, 1, 1, 0)

	LoadSpriteAsync("qicon/" .. var_3_1:getPainting(), "", function(arg_4_0)
		if not IsNil(arg_3_0.headTF) then
			arg_3_0.headTF.color = Color.white
			arg_3_0.headTF.sprite = arg_4_0 or LoadSprite("heroicon/unknown")
		end
	end)

	if arg_3_0.dutyTF then
		setActive(arg_3_0.dutyTF, var_3_1.duty)

		if var_3_1.duty then
			local var_3_11 = LoadSprite("dutyicon", var_3_1.duty)

			setImageSprite(arg_3_0.dutyTF, var_3_11, true)
		end
	end

	local var_3_12 = AttireFrame.attireFrameRes(var_3_1, var_3_0, AttireConst.TYPE_ICON_FRAME, var_3_2)

	arg_3_0:GetLoader():RegisterInst(arg_3_0.circle, arg_3_0:GetLoader():GetPrefab("IconFrame/" .. var_3_12, "", true, function(arg_5_0)
		arg_5_0.name = var_3_12
		findTF(arg_5_0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

		setParent(arg_5_0, arg_3_0.circle, false)
	end))

	local var_3_13 = arg_3_1.args.wordBossId

	onButton(nil, arg_3_0.chatframe, function()
		if not arg_3_0.interactable then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_inbattle"))

			return
		end

		if arg_3_1.args.isDeath then
			arg_3_0:SetGray()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))

			return
		end

		pg.WorldBossTipMgr.GetInstance():OnClick("", var_3_13, arg_3_1.args.lastTime, function()
			arg_3_0:SetGray()
		end)
	end, SFX_PANEL)

	if arg_3_1.args.isDeath then
		arg_3_0:SetGray()
	end

	arg_3_0.chatContent.text = i18n("world_boss_ad", arg_3_1.args.bossName, arg_3_1.args.level)
end

function var_0_0.SetGray(arg_8_0)
	setActive(arg_8_0.chatframeSel, false)
	setActive(arg_8_0.chatframeUnsel, true)
end

function var_0_0.dispose(arg_9_0)
	removeOnButton(arg_9_0.chatframe)
	arg_9_0:GetLoader():RemoveInst(arg_9_0.circle)
end

return var_0_0
