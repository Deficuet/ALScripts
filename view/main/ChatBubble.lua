local var_0_0 = class("ChatBubble")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.tf = tf(arg_2_1)
	arg_2_0.isLoadChatBg = false

	arg_2_0:init()

	arg_2_0.chatFrameTr = findTF(arg_2_0.tf, "chat_fram")

	if IsNil(arg_2_0.chatFrameTr) then
		arg_2_0.chatFrameTr = arg_2_0.tf
	end
end

function var_0_0.init(arg_3_0)
	arg_3_0.nameTF = findTF(arg_3_0.tf, "desc/name"):GetComponent("Text")
	arg_3_0.face = findTF(arg_3_0.tf, "face/content")
	arg_3_0.circle = findTF(arg_3_0.tf, "shipicon/frame")
	arg_3_0.timeTF = findTF(arg_3_0.tf, "time"):GetComponent("Text")
	arg_3_0.headTF = findTF(arg_3_0.tf, "shipicon/icon"):GetComponent("Image")
	arg_3_0.stars = findTF(arg_3_0.tf, "shipicon/stars")
	arg_3_0.star = findTF(arg_3_0.stars, "star")
	arg_3_0.dutyTF = findTF(arg_3_0.tf, "desc/duty")
	arg_3_0.channel = findTF(arg_3_0.tf, "desc/channel")
	arg_3_0.chatBgWidth = 665
end

function var_0_0.update(arg_4_0, arg_4_1)
	if arg_4_0.data == arg_4_1 then
		return
	end

	arg_4_0.data = arg_4_1

	local var_4_0 = arg_4_1.isSelf
	local var_4_1 = arg_4_1.player

	if var_4_1.icon == 0 then
		var_4_1.icon = 101171
	end

	local var_4_2 = pg.ship_data_statistics[var_4_1.icon]
	local var_4_3 = false

	if not var_4_0 then
		var_4_3 = var_4_1.propose
	else
		local var_4_4 = var_4_1.character

		if var_4_4 then
			local var_4_5 = getProxy(BayProxy):getShipById(var_4_4)

			if var_4_5 then
				var_4_3 = var_4_5:ShowPropose()
			end
		end
	end

	arg_4_0.nameTF.text = var_4_1.name

	local var_4_6 = arg_4_1.timestamp
	local var_4_7 = getOfflineTimeStamp(var_4_6)

	arg_4_0.timeTF.text = var_4_7

	if arg_4_0.dutyTF then
		arg_4_0:UpdateDuty(var_4_1)
	end

	local var_4_8 = Ship.New({
		configId = var_4_2.id
	})
	local var_4_9 = arg_4_0.stars.childCount
	local var_4_10 = var_4_8:getStar()

	for iter_4_0 = var_4_9, var_4_10 - 1 do
		cloneTplTo(arg_4_0.star, arg_4_0.stars)
	end

	local var_4_11 = arg_4_0.stars.childCount

	for iter_4_1 = 0, var_4_11 - 1 do
		arg_4_0.stars:GetChild(iter_4_1).gameObject:SetActive(iter_4_1 < var_4_2.star)
	end

	if arg_4_0.channel then
		arg_4_0:UpdateChannel(arg_4_1)
	end

	arg_4_0.headTF.color = Color.New(1, 1, 1, 0)

	LoadSpriteAsync("qicon/" .. var_4_1:getPainting(), "", function(arg_5_0)
		if not IsNil(arg_4_0.headTF) then
			arg_4_0.headTF.color = Color.white
			arg_4_0.headTF.sprite = arg_5_0 or LoadSprite("heroicon/unknown")
		end
	end)

	local var_4_12 = AttireFrame.attireFrameRes(var_4_1, var_4_0, AttireConst.TYPE_ICON_FRAME, var_4_3)

	arg_4_0:GetLoader():RegisterInst(arg_4_0.circle, arg_4_0:GetLoader():GetPrefab("IconFrame/" .. var_4_12, "", true, function(arg_6_0)
		arg_6_0.name = var_4_12
		findTF(arg_6_0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

		setParent(arg_6_0, arg_4_0.circle, false)
	end))

	if arg_4_1.emojiId then
		local var_4_13 = pg.emoji_template[arg_4_1.emojiId]

		arg_4_0:GetLoader():RegisterInst(arg_4_0.face, arg_4_0:GetLoader():GetPrefab("emoji/" .. var_4_13.pic, "", true, function(arg_7_0)
			arg_7_0.name = var_4_13.pic

			local var_7_0 = arg_7_0:GetComponent("Animator")

			if var_7_0 then
				var_7_0.enabled = true
			end

			setParent(arg_7_0, arg_4_0.face, false)

			rtf(arg_7_0).sizeDelta = Vector2.New(180, 180)
			rtf(arg_7_0).localPosition = var_4_0 and Vector3(-50, 0, 0) or Vector3(50, 0, 0)
		end))
	else
		local var_4_14 = arg_4_0:GetAttireFrameRes(var_4_1, var_4_0, var_4_3)

		arg_4_0:GetLoader():RegisterInst(arg_4_0.chatFrameTr, arg_4_0:GetLoader():GetPrefab("ChatFrame/" .. var_4_14, "", true, function(arg_8_0)
			local var_8_0 = tf(arg_8_0):Find("Text"):GetComponent("RichText")

			var_8_0.supportRichText = false

			eachChild(tf(arg_8_0):Find("Text"), function(arg_9_0)
				Destroy(arg_9_0)
			end)

			local var_8_1 = string.gmatch(arg_4_1.content or "", ChatConst.EmojiIconCodeMatch)
			local var_8_2 = false

			for iter_8_0 in var_8_1 do
				if table.contains(pg.emoji_small_template.all, tonumber(iter_8_0)) then
					var_8_2 = true

					local var_8_3 = pg.emoji_small_template[tonumber(iter_8_0)]
					local var_8_4 = LoadSprite("emoji/" .. var_8_3.pic .. "_small", nil)

					var_8_0:AddSprite(iter_8_0, var_8_4)
				end
			end

			local var_8_5 = GetComponent(arg_8_0, "VerticalLayoutGroup")

			if var_8_2 then
				onNextTick(function()
					var_8_5.padding.bottom = 30

					Canvas.ForceUpdateCanvases()
				end)
			else
				var_8_5.padding.bottom = var_8_5.padding.top
			end

			local var_8_6 = arg_4_1.content

			if arg_4_1.needBanRichText then
				var_8_6 = SwitchSpecialChar(arg_4_1.content)
			end

			local var_8_7 = string.gsub(var_8_6, ChatConst.EmojiIconCodeMatch, function(arg_11_0)
				if table.contains(pg.emoji_small_template.all, tonumber(arg_11_0)) then
					return string.format("<icon name=%s w=1 h=1/>", arg_11_0)
				end
			end)

			var_8_0.text = var_8_7

			arg_4_0:UpdateContent(var_8_0, var_8_7)

			arg_4_0.isLoadChatBg = true
			arg_8_0:GetComponent(typeof(LayoutElement)).preferredWidth = arg_4_0.chatBgWidth
			arg_8_0.name = var_4_14

			setParent(arg_8_0, arg_4_0.chatFrameTr, false)
			tf(arg_8_0):SetAsFirstSibling()
			Canvas.ForceUpdateCanvases()
			arg_4_0:OnChatFrameLoaded(arg_8_0)
		end))
	end

	setActive(arg_4_0.face.parent, arg_4_1.emojiId)
end

function var_0_0.UpdateContent(arg_12_0, arg_12_1, arg_12_2)
	arg_12_1.text = arg_12_2
end

function var_0_0.GetAttireFrameRes(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	return (AttireFrame.attireFrameRes(arg_13_1, arg_13_2, AttireConst.TYPE_CHAT_FRAME, arg_13_3))
end

function var_0_0.UpdateDuty(arg_14_0, arg_14_1)
	setActive(arg_14_0.dutyTF, arg_14_1.duty)

	if arg_14_1.duty then
		local var_14_0 = LoadSprite("dutyicon", arg_14_1.duty)

		setImageSprite(arg_14_0.dutyTF, var_14_0, true)
	end
end

function var_0_0.UpdateChannel(arg_15_0, arg_15_1)
	local var_15_0 = LoadSprite("channel", ChatConst.GetChannelSprite(arg_15_1.type) .. "_1920")

	setImageSprite(arg_15_0.channel, var_15_0, true)
end

function var_0_0.dispose(arg_16_0)
	arg_16_0:GetLoader():RemoveInst(arg_16_0.face)
	arg_16_0:GetLoader():RemoveInst(arg_16_0.circle)
	arg_16_0:GetLoader():RemoveInst(arg_16_0.chatFrameTr)

	if arg_16_0.isLoadChatBg then
		arg_16_0.isLoadChatBg = false
	end

	arg_16_0.data = nil
end

function var_0_0.OnChatFrameLoaded(arg_17_0, arg_17_1)
	return
end

return var_0_0
