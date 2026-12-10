local var_0_0 = class("InstagramChatLayer", import("...base.BaseUI"))
local var_0_1 = pg.activity_ins_ship_group_template
local var_0_2 = pg.activity_ins_redpackage
local var_0_3 = pg.emoji_template

function var_0_0.getUIName(arg_1_0)
	return "InstagramChatUI"
end

function var_0_0.getGroupName(arg_2_0)
	return "InstagramMainUI"
end

var_0_0.ReadType = {
	"all",
	"hasReaded",
	"waitingForRead"
}
var_0_0.TypeType = {
	"all",
	"single",
	"multiple"
}
var_0_0.CampIds = {
	0,
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	13
}
var_0_0.CampNames = {
	"word_shipNation_all",
	"word_shipNation_baiYing",
	"word_shipNation_huangJia",
	"word_shipNation_chongYing",
	"word_shipNation_tieXue",
	"word_shipNation_dongHuang",
	"word_shipNation_saDing",
	"word_shipNation_beiLian",
	"word_shipNation_ziyou",
	"word_shipNation_weixi",
	"word_shipNation_mot",
	"word_shipNation_yujinwangguo",
	"word_shipNation_jinghuanlianmeng",
	"word_shipNation_other"
}

function var_0_0.init(arg_3_0)
	arg_3_0.leftPanel = arg_3_0._tf:Find("main/leftPanel")
	arg_3_0.filterBtn = arg_3_0.leftPanel:Find("leftTop/filter")
	arg_3_0.isFiltered = arg_3_0.filterBtn:Find("isFiltered")
	arg_3_0.charaScrollrect = arg_3_0.leftPanel:Find("charaScroll"):GetComponent("LScrollRect")
	arg_3_0.charaScrollContent = arg_3_0.leftPanel:Find("charaScroll/Viewport/Content")
	arg_3_0.rightPanel = arg_3_0._tf:Find("main/rightPanel")
	arg_3_0.rightChatPanel = arg_3_0.rightPanel:Find("chat")
	arg_3_0.rightOfficialAccountsPanel = arg_3_0.rightPanel:Find("officialAccounts")
	arg_3_0.characterName = arg_3_0.rightPanel:Find("chat/rightTop/name")
	arg_3_0.careBtn = arg_3_0.rightPanel:Find("chat/rightTop/careBtn")
	arg_3_0.topicBtn = arg_3_0.rightPanel:Find("chat/rightTop/topicBtn")
	arg_3_0.backgroundBtn = arg_3_0.rightPanel:Find("chat/rightTop/backgroundBtn")
	arg_3_0.messageList = UIItemList.New(arg_3_0.rightPanel:Find("chat/messageScroll/Viewport/Content"), arg_3_0.rightPanel:Find("chat/messageScroll/Viewport/Content/messageCard"))
	arg_3_0.optionPanel = arg_3_0.rightPanel:Find("chat/optionPanel")
	arg_3_0.optionList = UIItemList.New(arg_3_0.optionPanel, arg_3_0.optionPanel:Find("option"))
	arg_3_0.filterUI = arg_3_0._tf:Find("subPages/InstagramFilterUI")
	arg_3_0.topicUI = arg_3_0._tf:Find("subPages/InstagramTopicUI")
	arg_3_0.backgroundUI = arg_3_0._tf:Find("subPages/InstagramBackgroundUI")
	arg_3_0.redPacketUI = arg_3_0._tf:Find("subPages/InstagramRedPacketUI")

	setText(arg_3_0.filterBtn:Find("Text"), i18n("juuschat_filter_title"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/read/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle1"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle2"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle3"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option/Text"), i18n("juuschat_filter_tip1"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option_1/Text"), i18n("juuschat_filter_tip2"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option_2/Text"), i18n("juuschat_filter_tip3"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option/Text"), i18n("juuschat_filter_tip1"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option_1/Text"), i18n("juuschat_filter_tip4"))
	setText(arg_3_0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option_2/Text"), i18n("juuschat_filter_tip5"))
	setText(arg_3_0.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic/waiting"), i18n("juuschat_chattip3"))
	setText(arg_3_0.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic/selected/Text"), i18n("juuschat_label2"))
	setText(arg_3_0.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic/waiting"), i18n("juuschat_chattip3"))
	setText(arg_3_0.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic/selected/Text"), i18n("juuschat_label2"))
	setText(arg_3_0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/selected/Text"), i18n("juuschat_label1"))
	setText(arg_3_0.redPacketUI:Find("panel/got/detailBtn/Text"), i18n("juuschat_redpacket_show_detail"))
	setText(arg_3_0.redPacketUI:Find("panel/detail/title"), i18n("juuschat_redpacket_detail"))
	setText(arg_3_0._tf:Find("main/noFilteredMessageBg/Text"), i18n("juuschat_filter_empty"))
	setText(arg_3_0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/lockFrame/Text"), i18n("juuschat_background_tip1"))

	arg_3_0.redPacketGot = arg_3_0.redPacketUI:Find("panel/got")

	arg_3_0:OverlayPanel(arg_3_0._tf)
	SetActive(arg_3_0.filterUI, false)
	SetActive(arg_3_0.isFiltered, false)
	SetActive(arg_3_0.topicUI, false)
	SetActive(arg_3_0.backgroundUI, false)
	SetActive(arg_3_0.redPacketUI, false)
	SetActive(arg_3_0.rightPanel, false)

	arg_3_0.timerList = {}
	arg_3_0.canFresh = false

	local var_3_0 = arg_3_0.rightPanel:Find("chat/messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))

	arg_3_0.messageScrollWidth = var_3_0.rect.width
	arg_3_0.messageScrollHeight = var_3_0.rect.height

	arg_3_0.filterUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	arg_3_0.topicUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	arg_3_0.backgroundUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	arg_3_0:InitOfficialAccounts()
end

function var_0_0.didEnter(arg_4_0)
	arg_4_0:SetData()

	function arg_4_0.charaScrollrect.onInitItem(arg_5_0)
		arg_4_0:OnInitItem(arg_5_0)
	end

	function arg_4_0.charaScrollrect.onUpdateItem(arg_6_0, arg_6_1)
		arg_4_0:OnUpdateItem(arg_6_0, arg_6_1)
	end

	arg_4_0:UpdateCharaList(false, false)
	arg_4_0:SetFilterPanel()

	arg_4_0.officialAccountsTimerList = {}
	arg_4_0.officialAccountsItemList = {}

	arg_4_0:AddOfficialAccountsTimer()
end

function var_0_0.InsertOfficialAccounts(arg_7_0)
	if InstagramTools.ExistOfficialAccounts() then
		table.insert(arg_7_0.chatList, 1, {
			chatType = InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT
		})
	end
end

function var_0_0.OnInitItem(arg_8_0, arg_8_1)
	return
end

function var_0_0.OnUpdateItem(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = arg_9_0.chatList[arg_9_1 + 1]
	local var_9_1 = tf(arg_9_2)

	setActive(var_9_1, true)

	local var_9_2 = var_9_0.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT

	setActive(var_9_1:Find("chat"), not var_9_2)
	setActive(var_9_1:Find("officialAccounts"), var_9_2)

	if not var_9_2 then
		local var_9_3 = var_9_0.sculpture

		if var_9_0.currentTopic.isII and var_9_0.sculptureII ~= "" then
			var_9_3 = var_9_0.sculptureII
		end

		setImageSprite(var_9_1:Find("chat/charaBg/chara"), LoadSprite("qicon/" .. var_9_3), false)
		setText(var_9_1:Find("chat/name"), var_9_0.name)

		local var_9_4 = var_9_0:GetDisplayWord()

		if not arg_9_0.currentChat or arg_9_0.currentChat.characterId ~= var_9_0.characterId or not arg_9_0.isSlowMsg then
			setText(var_9_1:Find("chat/msg"), var_9_4)
		end

		setText(var_9_1:Find("chat/displayWord"), var_9_4)
		SetActive(var_9_1:Find("chat/care"), var_9_0.care == 1)

		if var_9_0.care == 1 and arg_9_0.careAniTriggerId and arg_9_0.careAniTriggerId == var_9_0.characterId then
			arg_9_0.careAniTriggerId = nil

			var_9_1:Find("chat/care"):GetComponent(typeof(Animation)):Play("anim_newinstagram_care")
		end

		SetActive(var_9_1:Find("chat/tip"), var_9_0:GetCharacterEndFlag() == 0)
		setText(var_9_1:Find("chat/id"), var_9_0.characterId)
		onButton(arg_9_0, var_9_1, function()
			if arg_9_0.currentChat and arg_9_0.currentChat.characterId ~= var_9_0.characterId then
				arg_9_0:ResetCharaTextFunc(arg_9_0.currentChat.characterId)
			end

			arg_9_0.currentChat = var_9_0

			SetActive(arg_9_0.rightPanel, true)
			SetActive(arg_9_0._tf:Find("main/rightNoMessageBg"), false)
			arg_9_0:UpdateChatContent(var_9_0, false, false)
			arg_9_0:SetTopicPanel(var_9_0)
			arg_9_0:SetBackgroundPanel(var_9_0)

			for iter_10_0 = 0, arg_9_0.charaScrollContent.childCount - 1 do
				SetActive(arg_9_0.charaScrollContent:GetChild(iter_10_0):Find("frame"), false)
			end

			SetActive(var_9_1:Find("frame"), true)

			function arg_9_0.cancelFrame()
				if not IsNil(var_9_1) then
					SetActive(var_9_1:Find("frame"), false)
				end
			end

			local var_10_0 = arg_9_0.rightPanel:GetComponent(typeof(Animation))

			var_10_0:Stop()
			var_10_0:Play("anim_newinstagram_chat_right_in")
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, var_9_0.currentTopicId, 1))
		end, SFX_PANEL)
	else
		SetActive(var_9_1:Find("officialAccounts/tip"), getProxy(InstagramProxy):ShouldShowOfficialAccountsTip())
		onButton(arg_9_0, var_9_1, function()
			SetActive(arg_9_0.rightPanel, true)
			SetActive(arg_9_0._tf:Find("main/rightNoMessageBg"), false)

			for iter_12_0 = 0, arg_9_0.charaScrollContent.childCount - 1 do
				SetActive(arg_9_0.charaScrollContent:GetChild(iter_12_0):Find("frame"), false)
			end

			SetActive(var_9_1:Find("frame"), true)

			function arg_9_0.cancelFrame()
				if not IsNil(var_9_1) then
					SetActive(var_9_1:Find("frame"), false)
				end
			end

			arg_9_0.currentChat = var_9_0

			arg_9_0:UpdateOfficialAccounts(var_9_0)

			local var_12_0 = arg_9_0.rightPanel:GetComponent(typeof(Animation))

			var_12_0:Stop()
			var_12_0:Play("anim_newinstagram_chat_right_in")
		end, SFX_PANEL)
	end

	if arg_9_0.currentChat then
		SetActive(var_9_1:Find("frame"), arg_9_0.currentChat == var_9_0)
	end
end

function var_0_0.UpdateCharaList(arg_14_0, arg_14_1, arg_14_2)
	if not arg_14_0.chatList or #arg_14_0.chatList == 0 then
		SetActive(arg_14_0.leftPanel, false)
		SetActive(arg_14_0.rightPanel, false)
		SetActive(arg_14_0._tf:Find("main/noMessageBg"), true)
		SetActive(arg_14_0._tf:Find("main/noFilteredMessageBg"), false)
		SetActive(arg_14_0._tf:Find("main/rightNoMessageBg"), false)

		return
	end

	if not arg_14_0.currentChat then
		SetActive(arg_14_0.rightPanel, false)
		SetActive(arg_14_0._tf:Find("main/rightNoMessageBg"), true)
	else
		SetActive(arg_14_0.rightPanel, true)
		SetActive(arg_14_0._tf:Find("main/rightNoMessageBg"), false)
	end

	arg_14_0.isSlowMsg = arg_14_1

	arg_14_0:SetFilterResult()

	if arg_14_0.currentChat then
		if arg_14_0.currentChat.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT then
			arg_14_0:UpdateOfficialAccounts(arg_14_0.currentChat)
		else
			arg_14_0:UpdateChatContent(arg_14_0.currentChat, arg_14_1, arg_14_2)
			arg_14_0:SetTopicPanel(arg_14_0.currentChat)
		end
	end
end

function var_0_0.UpdateChatContent(arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	setActive(arg_15_0.rightChatPanel, true)
	setActive(arg_15_0.rightOfficialAccountsPanel, false)
	SetActive(arg_15_0.rightPanel, true)
	setText(arg_15_0.characterName, arg_15_1.name)

	local var_15_0 = arg_15_0.careBtn:Find("care")

	SetActive(var_15_0, arg_15_1.care == 1)
	onButton(arg_15_0, arg_15_0.careBtn, function()
		local var_16_0 = arg_15_1.care == 0 and 1 or 0

		arg_15_0:emit(InstagramChatMediator.CHANGE_CARE, arg_15_1.characterId, var_16_0)

		arg_15_0.careAniTriggerId = arg_15_1.characterId
	end, SFX_PANEL)

	local var_15_1 = arg_15_0.rightPanel:Find("chat/paintingMask")
	local var_15_2 = var_15_1:Find("painting")
	local var_15_3 = arg_15_0.rightPanel:Find("chat/paintingMask/hx")
	local var_15_4 = arg_15_0.rightPanel:Find("chat/groupBackground")

	if arg_15_1.type == 1 then
		SetActive(var_15_1, true)
		SetActive(var_15_4, false)

		local var_15_5 = "unknown"

		if arg_15_1.skinId == 0 then
			var_15_5 = arg_15_1:GetPainting()
		else
			for iter_15_0, iter_15_1 in ipairs(arg_15_1.skins) do
				if iter_15_1.id == arg_15_1.skinId then
					var_15_5 = iter_15_1.painting
				end
			end
		end

		if HXSet.isHx() and CUSTOM_HX then
			SetActive(var_15_2, false)
			SetActive(var_15_3, true)
		else
			if arg_15_0.paintingName ~= var_15_5 then
				arg_15_0._loader:GetPaintingPrefab({
					var_15_2,
					var_15_5,
					"pifu"
				}, true, nil)

				arg_15_0.paintingName = var_15_5
			end

			SetActive(var_15_3, false)
		end
	else
		SetActive(var_15_1, false)
		SetActive(var_15_4, true)

		if arg_15_0.paintingName then
			arg_15_0._loader:RemoveInst(var_15_2)

			arg_15_0.paintingName = nil
		end

		setImageSprite(var_15_4, LoadSprite("ui/InstagramChatBackgrounds_atlas", arg_15_1.groupBackground), true)
	end

	local var_15_6 = arg_15_1.currentTopic:GetDisplayWordList()

	if not arg_15_3 then
		arg_15_0:UpdateOptionPanel(arg_15_1.currentTopic, var_15_6)
		arg_15_0:UpdateMessageList(arg_15_1.currentTopic, var_15_6, arg_15_2, arg_15_1.characterId, arg_15_1.type)
	end

	if not arg_15_2 and arg_15_1.currentTopic.readFlag == 0 then
		arg_15_0:emit(InstagramChatMediator.SET_READED, {
			arg_15_1.currentTopic.topicId
		})
	end
end

function var_0_0.UpdateMessageList(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5)
	arg_17_0:RemoveAllTimer()

	local var_17_0

	for iter_17_0 = #arg_17_2, 1, -1 do
		if arg_17_2[iter_17_0].ship_group == 0 or arg_17_2[iter_17_0].type == 3 and arg_17_1:RedPacketGotFlag(tonumber(arg_17_2[iter_17_0].param)) then
			var_17_0 = iter_17_0

			break
		end
	end

	local var_17_1 = {}

	if var_17_0 then
		for iter_17_1 = var_17_0, 1, -1 do
			if arg_17_2[iter_17_1].ship_group == 0 then
				table.insert(var_17_1, iter_17_1)
			else
				break
			end
		end
	end

	if arg_17_0.shouldShowOption and arg_17_3 then
		arg_17_0:SetOptionPanelActive(false)
	end

	if arg_17_3 then
		onButton(arg_17_0, arg_17_0.rightPanel:Find("chat/messageScroll"), function()
			arg_17_0:SpeedUpMessage()
		end, SFX_PANEL)
	end

	local var_17_2 = GetComponent(arg_17_0.rightPanel:Find("chat/messageScroll"), typeof(ScrollRect))

	local function var_17_3(arg_19_0)
		local var_19_0 = Vector2(0, arg_19_0)

		var_17_2.normalizedPosition = var_19_0
	end

	local var_17_4 = pg.gameset.juuschat_dialogue_trigger_time.key_value / 1000
	local var_17_5 = pg.gameset.juuschat_entering_time.key_value / 1000
	local var_17_6 = var_17_4 - var_17_5

	arg_17_0.messageList:make(function(arg_20_0, arg_20_1, arg_20_2)
		if arg_20_0 == UIItemList.EventUpdate then
			local var_20_0 = arg_17_2[arg_20_1 + 1]

			if var_20_0.ship_group == 0 and var_20_0.type == 0 then
				SetActive(arg_20_2, false)

				return
			end

			local var_20_1 = arg_20_2:Find("charaMessageCard")
			local var_20_2 = arg_20_2:Find("playerReplyCard")

			SetActive(var_20_1, var_20_0.ship_group ~= 0)
			SetActive(var_20_2, var_20_0.ship_group == 0)

			if var_20_0.ship_group ~= 0 and arg_17_5 == 2 and var_20_0.type ~= 5 then
				SetActive(arg_20_2:Find("nameBar"), true)
				setText(arg_20_2:Find("nameBar/Text"), var_0_1[var_20_0.ship_group].name)
			else
				SetActive(arg_20_2:Find("nameBar"), false)
			end

			local var_20_3

			if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
				var_20_3 = (arg_20_1 + 1 - var_17_0) * var_17_4 - var_17_5

				if #var_17_1 > 1 then
					var_20_3 = var_20_3 + (#var_17_1 - 1) * var_17_6
				end
			end

			if var_20_0.ship_group ~= 0 then
				local var_20_4 = "unknown"
				local var_20_5 = var_0_1[var_20_0.ship_group]

				if var_20_5 then
					if var_20_0.ship_group == arg_17_4 and arg_17_1.isII and var_20_5.sculpture_ii ~= "" then
						var_20_4 = var_20_5.sculpture_ii
					else
						var_20_4 = var_20_5.sculpture
					end
				end

				if var_20_0.type ~= 5 then
					setImageSprite(arg_20_2:Find("charaMessageCard/charaBg/chara"), LoadSprite("qicon/" .. var_20_4), false)
				end

				if var_20_0.type == 1 then
					arg_17_0:SetCharaMessageCardActive(var_20_1, {
						3
					})
					setText(arg_20_2:Find("charaMessageCard/msgBox/msg"), var_20_0.param)

					if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)
							arg_20_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(arg_20_2:Find("charaMessageCard/waiting"), true)
							SetActive(arg_20_2:Find("charaMessageCard/msgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
							arg_17_0:StartTimer(function()
								SetActive(arg_20_2:Find("charaMessageCard/waiting"), false)
								SetActive(arg_20_2:Find("charaMessageCard/msgBox"), true)
								arg_20_2:Find("charaMessageCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")

								if arg_20_1 + 1 ~= #arg_17_2 then
									arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_0.param)
								else
									arg_17_0:emit(InstagramChatMediator.SET_READED, {
										arg_17_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
								arg_17_0:SetEndAniEvent(arg_20_2:Find("charaMessageCard/msgBox"), function()
									if arg_17_0.shouldShowOption and arg_20_1 + 1 == #arg_17_2 then
										arg_17_0:SetOptionPanelActive(true)
									end
								end)
							end, var_17_5)
						end, var_20_3)
					end
				elseif var_20_0.type == 2 then
					arg_17_0:SetCharaMessageCardActive(var_20_1, {
						2,
						7
					})
					pg.CriMgr.GetInstance():GetCueInfo("cv-" .. var_20_0.ship_group, var_20_0.param[1], function(arg_24_0)
						setText(arg_20_2:Find("charaMessageCard/voiceBox/time"), tostring(math.ceil(tonumber(tostring(arg_24_0.length)) / 1000)) .. "\"")
					end)
					onButton(arg_17_0, arg_20_2:Find("charaMessageCard/voiceBox"), function()
						pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/cv/" .. var_20_0.ship_group .. "/" .. var_20_0.param[1])
					end, SFX_PANEL)
					setText(arg_20_2:Find("charaMessageCard/voiceMsgBox/voiceMsg/msg"), var_20_0.param[2])

					if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)
							arg_20_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(arg_20_2:Find("charaMessageCard/waiting"), true)
							SetActive(arg_20_2:Find("charaMessageCard/voiceBox"), false)
							SetActive(arg_20_2:Find("charaMessageCard/voiceMsgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
							arg_17_0:StartTimer(function()
								SetActive(arg_20_2:Find("charaMessageCard/waiting"), false)
								SetActive(arg_20_2:Find("charaMessageCard/voiceBox"), true)
								SetActive(arg_20_2:Find("charaMessageCard/voiceMsgBox"), true)
								arg_20_2:Find("charaMessageCard/voiceBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")
								arg_20_2:Find("charaMessageCard/voiceMsgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_voicetip_in")

								if arg_20_1 + 1 ~= #arg_17_2 then
									arg_17_0:ChangeCharaTextFunc(arg_17_4, "<color=#ff6666>" .. i18n("juuschat_chattip1") .. "</color>")
								else
									arg_17_0:emit(InstagramChatMediator.SET_READED, {
										arg_17_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
								arg_17_0:SetEndAniEvent(arg_20_2:Find("charaMessageCard/voiceBox"), function()
									if arg_17_0.shouldShowOption and arg_20_1 + 1 == #arg_17_2 then
										arg_17_0:SetOptionPanelActive(true)
									end
								end)
							end, var_17_5)
						end, var_20_3)
					end
				elseif var_20_0.type == 3 then
					arg_17_0:SetCharaMessageCardActive(var_20_1, {
						5
					})

					local var_20_6 = var_0_2[tonumber(var_20_0.param)]

					setText(arg_20_2:Find("charaMessageCard/redPacket/desc"), var_20_6.desc)

					local var_20_7 = arg_17_1:RedPacketGotFlag(var_20_6.id)

					SetActive(arg_20_2:Find("charaMessageCard/redPacket/got"), var_20_7)
					arg_17_0:SetRedPacketPanel(arg_20_2:Find("charaMessageCard/redPacket"), var_20_6, var_20_7, var_20_4, arg_17_1.topicId, var_20_0.id)

					if arg_17_3 and var_17_0 and arg_20_1 + 1 == var_17_0 then
						arg_17_0:ChangeCharaTextFunc(arg_17_4, "<color=#ff6666>" .. i18n("juuschat_chattip2") .. "</color>" .. pg.activity_ins_redpackage[tonumber(var_20_0.param)].desc)
					end

					if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)
							arg_20_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(arg_20_2:Find("charaMessageCard/waiting"), true)
							SetActive(arg_20_2:Find("charaMessageCard/redPacket"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
							arg_17_0:StartTimer(function()
								SetActive(arg_20_2:Find("charaMessageCard/waiting"), false)
								SetActive(arg_20_2:Find("charaMessageCard/redPacket"), true)
								arg_20_2:Find("charaMessageCard/redPacket"):GetComponent(typeof(Animation)):Play("anim_newinstagram_redpacket_in")

								if arg_20_1 + 1 ~= #arg_17_2 then
									arg_17_0:ChangeCharaTextFunc(arg_17_4, "<color=#ff6666>" .. i18n("juuschat_chattip2") .. "</color>" .. pg.activity_ins_redpackage[tonumber(var_20_0.param)].desc)
								else
									arg_17_0:emit(InstagramChatMediator.SET_READED, {
										arg_17_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
								arg_17_0:SetEndAniEvent(arg_20_2:Find("charaMessageCard/redPacket"), function()
									if arg_17_0.shouldShowOption and arg_20_1 + 1 == #arg_17_2 then
										arg_17_0:SetOptionPanelActive(true)
									end
								end)
							end, var_17_5)
						end, var_20_3)
					end
				elseif var_20_0.type == 4 then
					arg_17_0:SetCharaMessageCardActive(var_20_1, {
						4
					})
					arg_17_0:ClearEmoji(arg_20_2:Find("charaMessageCard/emoji/emoticon"))
					arg_17_0:SetEmoji(arg_20_2:Find("charaMessageCard/emoji/emoticon"), var_0_3[tonumber(var_20_0.param)].pic)

					if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)
							arg_20_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(arg_20_2:Find("charaMessageCard/waiting"), true)
							SetActive(arg_20_2:Find("charaMessageCard/emoji"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
							arg_17_0:StartTimer(function()
								SetActive(arg_20_2:Find("charaMessageCard/waiting"), false)
								SetActive(arg_20_2:Find("charaMessageCard/emoji"), true)
								arg_20_2:Find("charaMessageCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

								if arg_20_1 + 1 ~= #arg_17_2 then
									local var_33_0 = var_0_3[tonumber(var_20_0.param)].desc
									local var_33_1 = string.gsub(var_33_0, "#%w+>", "#28af6e>")

									arg_17_0:ChangeCharaTextFunc(arg_17_4, var_33_1)
								else
									arg_17_0:emit(InstagramChatMediator.SET_READED, {
										arg_17_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
								arg_17_0:SetEndAniEvent(arg_20_2:Find("charaMessageCard/emoji"), function()
									if arg_17_0.shouldShowOption and arg_20_1 + 1 == #arg_17_2 then
										arg_17_0:SetOptionPanelActive(true)
									end
								end)
							end, var_17_5)
						end, var_20_3)
					end
				elseif var_20_0.type == 5 then
					arg_17_0:SetCharaMessageCardActive(var_20_1, {
						6
					})

					local var_20_8 = var_20_0.param

					for iter_20_0 in string.gmatch(var_20_0.param, "'%d+'") do
						local var_20_9 = string.sub(iter_20_0, 2, #iter_20_0 - 1)

						var_20_8 = string.gsub(var_20_8, iter_20_0, "<color=#93e9ff>" .. var_0_1[tonumber(var_20_9)].name .. "</color>")
					end

					setText(arg_20_2:Find("charaMessageCard/systemTip/systemTipPanel/panel/Text"), var_20_8)

					if arg_17_3 and var_17_0 and arg_20_1 + 1 > var_17_0 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)
							arg_20_2:Find("charaMessageCard/systemTip/systemTipPanel"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

							if arg_20_1 + 1 ~= #arg_17_2 then
								arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_8)
							else
								arg_17_0:emit(InstagramChatMediator.SET_READED, {
									arg_17_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
							arg_17_0:SetEndAniEvent(arg_20_2:Find("charaMessageCard/systemTip/systemTipPanel"), function()
								if arg_17_0.shouldShowOption and arg_20_1 + 1 == #arg_17_2 then
									arg_17_0:SetOptionPanelActive(true)
								end
							end)
						end, var_20_3)
					end
				end
			else
				if var_20_0.type == 1 then
					arg_17_0:SetPlayerMessageCardActive(var_20_2, {
						0
					})
					setText(arg_20_2:Find("playerReplyCard/msgBox/msg"), var_20_0.param)
				elseif var_20_0.type == 4 then
					arg_17_0:SetPlayerMessageCardActive(var_20_2, {
						1
					})
					arg_17_0:ClearEmoji(arg_20_2:Find("playerReplyCard/emoji/emoticon"))
					arg_17_0:SetEmoji(arg_20_2:Find("playerReplyCard/emoji/emoticon"), var_0_3[tonumber(var_20_0.param)].pic)
				elseif var_20_0.type == 5 then
					arg_17_0:SetPlayerMessageCardActive(var_20_2, {
						2
					})

					local var_20_10 = var_20_0.param

					for iter_20_1 in string.gmatch(var_20_0.param, "'%d+'") do
						local var_20_11 = string.sub(iter_20_1, 2, #iter_20_1 - 1)

						var_20_10 = string.gsub(var_20_10, iter_20_1, "<color=#93e9ff>" .. var_0_1[tonumber(var_20_11)].name .. "</color>")
					end

					setText(arg_20_2:Find("playerReplyCard/systemTip/panel/Text"), var_20_10)
				end

				if arg_17_3 and var_17_0 and _.contains(var_17_1, arg_20_1 + 1) then
					if table.indexof(var_17_1, arg_20_1 + 1) < #var_17_1 then
						SetActive(arg_20_2, false)
						arg_17_0:StartTimer(function()
							SetActive(arg_20_2, true)

							if var_20_0.type == 1 then
								arg_20_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
								arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_0.param)
							elseif var_20_0.type == 4 then
								arg_20_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

								local var_37_0 = var_0_3[tonumber(var_20_0.param)].desc
								local var_37_1 = string.gsub(var_37_0, "#%w+>", "#28af6e>")

								arg_17_0:ChangeCharaTextFunc(arg_17_4, var_37_1)
							elseif var_20_0.type == 5 then
								arg_20_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

								local var_37_2 = var_20_0.param

								for iter_37_0 in string.gmatch(var_20_0.param, "'%d+'") do
									local var_37_3 = string.sub(iter_37_0, 2, #iter_37_0 - 1)

									var_37_2 = string.gsub(var_37_2, iter_37_0, "<color=#93e9ff>" .. var_0_1[tonumber(var_37_3)].name .. "</color>")
								end

								arg_17_0:ChangeCharaTextFunc(arg_17_4, var_37_2)
							end

							if arg_20_1 + 1 == #arg_17_2 then
								arg_17_0:emit(InstagramChatMediator.SET_READED, {
									arg_17_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
						end, (#var_17_1 - table.indexof(var_17_1, arg_20_1 + 1)) * var_17_6)
					else
						if var_20_0.type == 1 then
							arg_20_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
							arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_0.param)
						elseif var_20_0.type == 4 then
							arg_20_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

							local var_20_12 = var_0_3[tonumber(var_20_0.param)].desc
							local var_20_13 = string.gsub(var_20_12, "#%w+>", "#28af6e>")

							arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_13)
						elseif var_20_0.type == 5 then
							arg_20_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

							local var_20_14 = var_20_0.param

							for iter_20_2 in string.gmatch(var_20_0.param, "'%d+'") do
								local var_20_15 = string.sub(iter_20_2, 2, #iter_20_2 - 1)

								var_20_14 = string.gsub(var_20_14, iter_20_2, "<color=#93e9ff>" .. var_0_1[tonumber(var_20_15)].name .. "</color>")
							end

							arg_17_0:ChangeCharaTextFunc(arg_17_4, var_20_14)
						end

						if arg_20_1 + 1 == #arg_17_2 then
							arg_17_0:emit(InstagramChatMediator.SET_READED, {
								arg_17_1.topicId
							})
						end
					end
				end
			end

			if not arg_17_1:isWaiting() and arg_20_1 + 1 == #arg_17_2 then
				if arg_17_3 then
					if var_20_0.ship_group ~= 0 then
						arg_17_0:StartTimer(function()
							setActive(arg_20_2:Find("end"), true)
						end, var_20_3 + var_17_4)
					else
						arg_17_0:StartTimer(function()
							setActive(arg_20_2:Find("end"), true)
						end, (#var_17_1 - table.indexof(var_17_1, arg_20_1 + 1)) * var_17_6 + var_17_6)
					end
				else
					setActive(arg_20_2:Find("end"), true)
				end
			else
				setActive(arg_20_2:Find("end"), false)
			end
		end
	end)
	arg_17_0.messageList:align(#arg_17_2)

	if arg_17_3 then
		Canvas.ForceUpdateCanvases()
		LeanTween.value(go(arg_17_0.rightPanel:Find("chat/messageScroll")), var_17_2.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(var_17_3)):setEase(LeanTweenType.easeInOutCubic)
	else
		scrollToBottom(arg_17_0.rightPanel:Find("chat/messageScroll"))
	end
end

function var_0_0.SetCharaMessageCardActive(arg_40_0, arg_40_1, arg_40_2)
	if _.contains(arg_40_2, 6) then
		SetActive(arg_40_1:GetChild(0), false)
	else
		SetActive(arg_40_1:GetChild(0), true)
	end

	for iter_40_0 = 1, arg_40_1.childCount - 1 do
		if _.contains(arg_40_2, iter_40_0) then
			SetActive(arg_40_1:GetChild(iter_40_0), true)
		else
			SetActive(arg_40_1:GetChild(iter_40_0), false)
		end
	end
end

function var_0_0.SetPlayerMessageCardActive(arg_41_0, arg_41_1, arg_41_2)
	for iter_41_0 = 0, arg_41_1.childCount - 1 do
		if _.contains(arg_41_2, iter_41_0) then
			SetActive(arg_41_1:GetChild(iter_41_0), true)
		else
			SetActive(arg_41_1:GetChild(iter_41_0), false)
		end
	end
end

function var_0_0.SetEmoji(arg_42_0, arg_42_1, arg_42_2)
	arg_42_0._loader:RegisterInst(arg_42_1, arg_42_0._loader:GetPrefab("emoji/" .. arg_42_2, arg_42_2, true, function(arg_43_0)
		arg_43_0.name = arg_42_2
		tf(arg_43_0).sizeDelta = arg_42_1.sizeDelta
		tf(arg_43_0).anchoredPosition = Vector2.zero

		local var_43_0 = arg_43_0:GetComponent("Animator")

		if var_43_0 then
			var_43_0.enabled = true
		end

		setParent(arg_43_0, arg_42_1, false)
	end))
end

function var_0_0.ClearEmoji(arg_44_0, arg_44_1)
	arg_44_0._loader:RemoveInst(arg_44_1)
end

function var_0_0.UpdateOptionPanel(arg_45_0, arg_45_1, arg_45_2)
	local var_45_0 = arg_45_2[#arg_45_2].option

	if var_45_0 and type(var_45_0) == "table" then
		arg_45_0.shouldShowOption = true
		arg_45_0.optionCount = #var_45_0

		arg_45_0:SetOptionPanelActive(true)
		arg_45_0.optionList:make(function(arg_46_0, arg_46_1, arg_46_2)
			if arg_46_0 == UIItemList.EventUpdate then
				local var_46_0 = var_45_0[arg_46_1 + 1]

				setText(arg_46_2:Find("Text"), HXSet.hxLan(var_46_0[2]))
				onButton(arg_45_0, arg_46_2, function()
					arg_45_0:emit(InstagramChatMediator.REPLY, arg_45_1.topicId, arg_45_2[#arg_45_2].id, var_46_0[1])
					pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(1, arg_45_1.topicId, 1))
				end, SFX_PANEL)
			end
		end)
		arg_45_0.optionList:align(#var_45_0)
	else
		arg_45_0:SetOptionPanelActive(false)

		arg_45_0.shouldShowOption = false
	end
end

function var_0_0.SetOptionPanelActive(arg_48_0, arg_48_1)
	SetActive(arg_48_0.optionPanel, arg_48_1)

	local var_48_0 = arg_48_0.rightPanel:Find("chat/messageScroll/Viewport/Content"):GetComponent(typeof(VerticalLayoutGroup))
	local var_48_1 = UnityEngine.RectOffset.New()

	var_48_1.left = 0
	var_48_1.right = 0
	var_48_1.top = 0

	local var_48_2 = arg_48_0.rightPanel:Find("chat/messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))

	if arg_48_1 then
		var_48_1.bottom = 42 + 88 * arg_48_0.optionCount
		var_48_2.sizeDelta = Vector2(arg_48_0.messageScrollWidth, -var_48_1.bottom)
	else
		var_48_1.bottom = 50
		var_48_2.sizeDelta = Vector2(arg_48_0.messageScrollWidth, 0)
	end

	var_48_0.padding = var_48_1

	scrollToBottom(arg_48_0.rightPanel:Find("chat/messageScroll"))
end

function var_0_0.SetFilterPanel(arg_49_0)
	arg_49_0.readFilter = arg_49_0.readFilter or var_0_0.ReadType[1]
	arg_49_0.typeFilter = arg_49_0.typeFilter or var_0_0.TypeType[1]
	arg_49_0.campFilter = arg_49_0.campFilter or {
		var_0_0.CampIds[1]
	}

	local var_49_0 = arg_49_0.filterUI:Find("panel/filterScroll/Viewport/Content/read")
	local var_49_1 = arg_49_0.filterUI:Find("panel/filterScroll/Viewport/Content/type")
	local var_49_2 = arg_49_0.filterUI:Find("panel/filterScroll/Viewport/Content/camp")
	local var_49_3 = UIItemList.New(var_49_2, var_49_2:Find("option"))

	onButton(arg_49_0, arg_49_0.filterBtn, function()
		SetActive(arg_49_0.filterUI, true)
		pg.UIMgr.GetInstance():BlurPanel(arg_49_0.filterUI)

		for iter_50_0, iter_50_1 in ipairs(var_0_0.ReadType) do
			local var_50_0 = var_49_0:GetChild(iter_50_0)
			local var_50_1 = var_50_0:Find("selectedFrame")

			SetActive(var_50_1, arg_49_0.readFilter == iter_50_1)
			onButton(arg_49_0, var_50_0, function()
				for iter_51_0, iter_51_1 in ipairs(var_0_0.ReadType) do
					SetActive(var_49_0:GetChild(iter_51_0):Find("selectedFrame"), false)
				end

				SetActive(var_50_1, true)
			end, SFX_PANEL)
		end

		for iter_50_2, iter_50_3 in ipairs(var_0_0.TypeType) do
			local var_50_2 = var_49_1:GetChild(iter_50_2)
			local var_50_3 = var_50_2:Find("selectedFrame")

			SetActive(var_50_3, arg_49_0.typeFilter == iter_50_3)
			onButton(arg_49_0, var_50_2, function()
				for iter_52_0, iter_52_1 in ipairs(var_0_0.TypeType) do
					SetActive(var_49_1:GetChild(iter_52_0):Find("selectedFrame"), false)
				end

				SetActive(var_50_3, true)
			end, SFX_PANEL)
		end

		var_49_3:make(function(arg_53_0, arg_53_1, arg_53_2)
			if arg_53_0 == UIItemList.EventUpdate then
				setText(arg_53_2:Find("Text"), i18n(var_0_0.CampNames[arg_53_1 + 1]))

				local var_53_0 = arg_53_2:Find("selectedFrame")

				SetActive(var_53_0, _.contains(arg_49_0.campFilter, var_0_0.CampIds[arg_53_1 + 1]))
				onButton(arg_49_0, arg_53_2, function()
					if arg_53_1 == 0 then
						SetActive(var_53_0, true)

						for iter_54_0 = 2, #var_0_0.CampIds do
							SetActive(var_49_2:GetChild(iter_54_0 - 1):Find("selectedFrame"), false)
						end
					else
						SetActive(var_53_0, not isActive(var_53_0))

						local var_54_0 = true
						local var_54_1 = true

						for iter_54_1 = 2, #var_0_0.CampIds do
							if not isActive(var_49_2:GetChild(iter_54_1 - 1):Find("selectedFrame")) then
								var_54_0 = false
							end

							if isActive(var_49_2:GetChild(iter_54_1 - 1):Find("selectedFrame")) then
								var_54_1 = false
							end
						end

						if var_54_0 then
							SetActive(var_49_2:GetChild(0):Find("selectedFrame"), true)

							for iter_54_2 = 2, #var_0_0.CampIds do
								SetActive(var_49_2:GetChild(iter_54_2 - 1):Find("selectedFrame"), false)
							end
						elseif var_54_1 then
							SetActive(var_49_2:GetChild(0):Find("selectedFrame"), true)
						else
							SetActive(var_49_2:GetChild(0):Find("selectedFrame"), false)
						end
					end
				end, SFX_PANEL)
			end
		end)
		var_49_3:align(#var_0_0.CampIds)
	end, SFX_PANEL)
	onButton(arg_49_0, arg_49_0.filterUI:Find("bg"), function()
		arg_49_0:CloseFilterPanel()
	end, SFX_PANEL)
	onButton(arg_49_0, arg_49_0.filterUI:Find("panel/bottom/close"), function()
		arg_49_0:CloseFilterPanel()
	end, SFX_PANEL)
	onButton(arg_49_0, arg_49_0.filterUI:Find("panel/bottom/ok"), function()
		for iter_57_0, iter_57_1 in ipairs(var_0_0.ReadType) do
			local var_57_0 = var_49_0:GetChild(iter_57_0):Find("selectedFrame")

			if isActive(var_57_0) then
				arg_49_0.readFilter = iter_57_1
			end
		end

		for iter_57_2, iter_57_3 in ipairs(var_0_0.TypeType) do
			local var_57_1 = var_49_1:GetChild(iter_57_2):Find("selectedFrame")

			if isActive(var_57_1) then
				arg_49_0.typeFilter = iter_57_3
			end
		end

		arg_49_0.campFilter = {}

		for iter_57_4, iter_57_5 in ipairs(var_0_0.CampIds) do
			local var_57_2 = var_49_2:GetChild(iter_57_4 - 1):Find("selectedFrame")

			if isActive(var_57_2) then
				table.insert(arg_49_0.campFilter, iter_57_5)
			end
		end

		arg_49_0:CloseFilterPanel()
		arg_49_0:SetFilterResult()
	end, SFX_PANEL)
end

function var_0_0.SetFilterResult(arg_58_0)
	local var_58_0 = true
	local var_58_1 = false

	if not arg_58_0.readFilter then
		arg_58_0.readFilter = var_0_0.ReadType[1]
		arg_58_0.typeFilter = var_0_0.TypeType[1]
		arg_58_0.campFilter = {
			var_0_0.CampIds[1]
		}
	end

	arg_58_0.chatList = table.insertto({}, arg_58_0.allChatList)

	for iter_58_0 = #arg_58_0.chatList, 1, -1 do
		local var_58_2 = arg_58_0.chatList[iter_58_0]
		local var_58_3 = true

		if arg_58_0.readFilter ~= "all" then
			local var_58_4 = arg_58_0.readFilter == "hasReaded" and 1 or 0

			if var_58_2:GetCharacterEndFlag() ~= var_58_4 then
				var_58_3 = false
			end
		end

		if arg_58_0.typeFilter ~= "all" then
			local var_58_5 = arg_58_0.typeFilter == "single" and 1 or 2

			if var_58_2.type ~= var_58_5 then
				var_58_3 = false
			end
		end

		if not _.contains(arg_58_0.campFilter, 0) and not _.contains(arg_58_0.campFilter, var_58_2.nationality) then
			var_58_3 = false
		end

		if not var_58_3 then
			table.remove(arg_58_0.chatList, iter_58_0)
		end

		if var_58_3 then
			var_58_0 = false
		end

		if arg_58_0.currentChat and arg_58_0.currentChat.characterId == var_58_2.characterId and var_58_3 then
			var_58_1 = true
		end
	end

	local var_58_6 = arg_58_0.readFilter == "all" and arg_58_0.typeFilter == "all" and _.contains(arg_58_0.campFilter, 0)

	SetActive(arg_58_0.isFiltered, not var_58_6)

	if var_58_6 then
		arg_58_0:InsertOfficialAccounts()
	end

	if var_58_0 then
		SetActive(arg_58_0.leftPanel:Find("charaScroll"), false)
		SetActive(arg_58_0._tf:Find("main/noFilteredMessageBg"), true)
		SetActive(arg_58_0.rightPanel, false)
		SetActive(arg_58_0._tf:Find("main/rightNoMessageBg"), false)
	else
		SetActive(arg_58_0.leftPanel:Find("charaScroll"), true)
		arg_58_0.charaScrollrect:SetTotalCount(#arg_58_0.chatList)
		SetActive(arg_58_0._tf:Find("main/noFilteredMessageBg"), false)

		if var_58_1 then
			SetActive(arg_58_0.rightPanel, true)
			SetActive(arg_58_0._tf:Find("main/rightNoMessageBg"), false)
		else
			SetActive(arg_58_0.rightPanel, false)
			SetActive(arg_58_0._tf:Find("main/rightNoMessageBg"), true)

			arg_58_0.currentChat = nil

			if arg_58_0.cancelFrame then
				arg_58_0.cancelFrame()

				arg_58_0.cancelFrame = nil
			end
		end
	end
end

function var_0_0.CloseFilterPanel(arg_59_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_59_0.filterUI, arg_59_0._tf:Find("subPages"))
	SetActive(arg_59_0.filterUI, false)
end

function var_0_0.SetTopicPanel(arg_60_0, arg_60_1)
	SetActive(arg_60_0.topicBtn:Find("tip"), arg_60_1:GetCharacterEndFlagExceptCurrent() == 0)
	onButton(arg_60_0, arg_60_0.topicBtn, function()
		SetActive(arg_60_0.topicUI, true)
		pg.UIMgr.GetInstance():BlurPanel(arg_60_0.topicUI)

		arg_60_0.currentTopic = nil

		arg_60_1:SortTopicList()

		local var_61_0 = {}
		local var_61_1 = {}

		for iter_61_0, iter_61_1 in ipairs(arg_60_1.topics) do
			if iter_61_1.active then
				if iter_61_1.isII then
					table.insert(var_61_1, iter_61_1)
				else
					table.insert(var_61_0, iter_61_1)
				end
			end
		end

		setActive(arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/self"), #var_61_0 > 0)
		setActive(arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/other"), #var_61_1 > 0)
		setActive(arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/line"), #var_61_0 > 0 and #var_61_1 > 0)

		if #var_61_0 > 0 then
			local var_61_2 = UIItemList.New(arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/self"), arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic"))

			var_61_2:make(function(arg_62_0, arg_62_1, arg_62_2)
				if arg_62_0 == UIItemList.EventUpdate then
					local var_62_0 = var_61_0[arg_62_1 + 1]

					arg_60_0:SetTopic(arg_62_2, arg_60_1, var_62_0, var_61_0, var_61_1)
				end
			end)
			var_61_2:align(#var_61_0)
		end

		if #var_61_1 > 0 then
			local var_61_3 = UIItemList.New(arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/other"), arg_60_0.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic"))

			var_61_3:make(function(arg_63_0, arg_63_1, arg_63_2)
				if arg_63_0 == UIItemList.EventUpdate then
					local var_63_0 = var_61_1[arg_63_1 + 1]

					arg_60_0:SetTopic(arg_63_2, arg_60_1, var_63_0, var_61_0, var_61_1)
				end
			end)
			var_61_3:align(#var_61_1)
		end
	end, SFX_PANEL)
	onButton(arg_60_0, arg_60_0.topicUI:Find("bg"), function()
		arg_60_0:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(arg_60_0, arg_60_0.topicUI:Find("panel/bottom/close"), function()
		arg_60_0:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(arg_60_0, arg_60_0.topicUI:Find("panel/bottom/ok"), function()
		arg_60_0:emit(InstagramChatMediator.SET_CURRENT_TOPIC, arg_60_0.currentTopic.topicId)
		arg_60_0:CloseTopicPanel()

		local var_66_0 = arg_60_0.rightPanel:GetComponent(typeof(Animation))

		var_66_0:Stop()
		var_66_0:Play("anim_newinstagram_chat_right_in")
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, arg_60_0.currentTopic.topicId, 1))
	end, SFX_PANEL)
end

function var_0_0.SetTopic(arg_67_0, arg_67_1, arg_67_2, arg_67_3, arg_67_4, arg_67_5)
	setScrollText(arg_67_1:Find("mask/name"), HXSet.hxLan(arg_67_3.name))
	SetActive(arg_67_1:Find("lock"), not arg_67_3.active)
	SetActive(arg_67_1:Find("waiting"), arg_67_3.active and arg_67_3:isWaiting())
	SetActive(arg_67_1:Find("complete"), arg_67_3.active and arg_67_3:IsCompleted())
	SetActive(arg_67_1:Find("selectedFrame"), arg_67_2.currentTopicId == arg_67_3.topicId)
	SetActive(arg_67_1:Find("selected"), arg_67_2.currentTopicId == arg_67_3.topicId)
	SetActive(arg_67_1:Find("tip"), arg_67_3.active and not arg_67_3:IsCompleted())

	if arg_67_2.currentTopicId == arg_67_3.topicId then
		arg_67_0.currentTopic = arg_67_3
	end

	SetActive(arg_67_1, arg_67_3.active)

	if arg_67_3.active then
		onButton(arg_67_0, arg_67_1, function()
			for iter_68_0 = 1, #arg_67_4 do
				SetActive(arg_67_0.topicUI:Find("panel/topicScroll/Viewport/Content/self"):GetChild(iter_68_0 - 1):Find("selectedFrame"), false)
			end

			for iter_68_1 = 1, #arg_67_5 do
				SetActive(arg_67_0.topicUI:Find("panel/topicScroll/Viewport/Content/other"):GetChild(iter_68_1 - 1):Find("selectedFrame"), false)
			end

			SetActive(arg_67_1:Find("selectedFrame"), true)

			arg_67_0.currentTopic = arg_67_3
		end, SFX_PANEL)
	else
		onButton(arg_67_0, arg_67_1, function()
			pg.TipsMgr.GetInstance():ShowTips(arg_67_3.unlockDesc)
		end, SFX_PANEL)
	end
end

function var_0_0.CloseTopicPanel(arg_70_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_70_0.topicUI, arg_70_0._tf:Find("subPages"))
	SetActive(arg_70_0.topicUI, false)
end

function var_0_0.SetBackgroundPanel(arg_71_0, arg_71_1)
	if arg_71_1.type == 2 then
		SetActive(arg_71_0.backgroundBtn, false)

		return
	end

	SetActive(arg_71_0.backgroundBtn, true)
	onButton(arg_71_0, arg_71_0.backgroundBtn, function()
		SetActive(arg_71_0.backgroundUI, true)
		pg.UIMgr.GetInstance():BlurPanel(arg_71_0.backgroundUI)

		arg_71_0.currentBgId = nil

		local var_72_0 = arg_71_1:GetSkins()
		local var_72_1 = UIItemList.New(arg_71_0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content"), arg_71_0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background"))

		var_72_1:make(function(arg_73_0, arg_73_1, arg_73_2)
			if arg_73_0 == UIItemList.EventUpdate then
				local var_73_0 = var_72_0[arg_73_1 + 1]
				local var_73_1 = var_73_0.id
				local var_73_2 = var_73_0.painting

				LoadImageSpriteAsync("herohrzicon/" .. var_73_2, "", arg_73_2:Find("skinMask/skin"), false)
				setScrollText(arg_73_2:Find("skinMask/Panel/mask/Text"), var_73_0.name)

				local var_73_3 = getProxy(ShipSkinProxy):hasSkin(var_73_0.id) or var_73_0.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or var_73_0.skin_type == ShipSkin.SKIN_TYPE_PROPOSE or var_73_0.skin_type == ShipSkin.SKIN_TYPE_REMAKE

				SetActive(arg_73_2:Find("lockFrame"), not var_73_3)

				if arg_71_1.skinId ~= 0 then
					SetActive(arg_73_2:Find("selectedFrame"), arg_71_1.skinId == var_73_1)
					SetActive(arg_73_2:Find("selected"), arg_71_1.skinId == var_73_1)

					if arg_71_1.skinId == var_73_1 then
						arg_71_0.currentBgId = var_73_1
					end
				else
					local var_73_4 = arg_71_1:GetPaintingId()

					SetActive(arg_73_2:Find("selectedFrame"), var_73_4 == var_73_1)
					SetActive(arg_73_2:Find("selected"), var_73_4 == var_73_1)

					if var_73_4 == var_73_1 then
						arg_71_0.currentBgId = var_73_1
					end
				end

				onButton(arg_71_0, arg_73_2, function()
					if var_73_3 then
						SetActive(arg_73_2:Find("selectedFrame"), true)

						for iter_74_0 = 1, #var_72_0 do
							if iter_74_0 ~= arg_73_1 + 1 then
								local var_74_0 = arg_71_0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content"):GetChild(iter_74_0 - 1)

								SetActive(var_74_0:Find("selectedFrame"), false)
							end
						end

						arg_71_0.currentBgId = var_73_1
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("juuschat_background_tip2"))
					end
				end, SFX_PANEL)
			end
		end)
		var_72_1:align(#var_72_0)
	end, SFX_PANEL)
	onButton(arg_71_0, arg_71_0.backgroundUI:Find("bg"), function()
		arg_71_0:CloseBackgroundPanel()
	end, SFX_PANEL)
	onButton(arg_71_0, arg_71_0.backgroundUI:Find("panel/bottom/close"), function()
		arg_71_0:CloseBackgroundPanel()
	end, SFX_PANEL)
	onButton(arg_71_0, arg_71_0.backgroundUI:Find("panel/bottom/ok"), function()
		arg_71_0:emit(InstagramChatMediator.SET_CURRENT_BACKGROUND, arg_71_1.characterId, arg_71_0.currentBgId)
		arg_71_0:CloseBackgroundPanel()
	end, SFX_PANEL)
end

function var_0_0.CloseBackgroundPanel(arg_78_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_78_0.backgroundUI, arg_78_0._tf:Find("subPages"))
	SetActive(arg_78_0.backgroundUI, false)
end

function var_0_0.SetRedPacketPanel(arg_79_0, arg_79_1, arg_79_2, arg_79_3, arg_79_4, arg_79_5, arg_79_6)
	onButton(arg_79_0, arg_79_1, function()
		SetActive(arg_79_0.redPacketUI, true)
		pg.UIMgr.GetInstance():BlurPanel(arg_79_0.redPacketUI)
		setImageSprite(arg_79_0.redPacketUI:Find("panel/charaBg/chara"), LoadSprite("qicon/" .. arg_79_4), false)

		if not arg_79_3 then
			SetActive(arg_79_0.redPacketUI:Find("panel/panelBg"), true)
			SetActive(arg_79_0.redPacketUI:Find("panel/openImg"), false)
			SetActive(arg_79_0.redPacketUI:Find("panel/get"), true)
			SetActive(arg_79_0.redPacketUI:Find("panel/got"), false)
			SetActive(arg_79_0.redPacketUI:Find("panel/detail"), false)
			setText(arg_79_0.redPacketUI:Find("panel/get/titleBg/title"), arg_79_2.desc)
			onButton(arg_79_0, arg_79_0.redPacketUI:Find("panel/get/getBtn"), function()
				arg_79_0:emit(InstagramChatMediator.GET_REDPACKET, arg_79_5, arg_79_6, arg_79_2.id)
			end, SFX_PANEL)
		else
			arg_79_0:UpdateRedPacketUI(arg_79_2.id)
		end
	end, SFX_PANEL)
	onButton(arg_79_0, arg_79_0.redPacketUI:Find("bg"), function()
		arg_79_0:CloseRedPacketPanel()

		if arg_79_0.canFresh then
			arg_79_0.canFresh = false

			local var_82_0 = arg_79_0.currentChat.currentTopic:GetDisplayWordList()

			if var_82_0[#var_82_0].type == 0 then
				arg_79_0:UpdateCharaList(false, false)
			else
				arg_79_0:UpdateCharaList(true, false)
			end
		end
	end, SFX_PANEL)
end

function var_0_0.UpdateRedPacketUI(arg_83_0, arg_83_1)
	local var_83_0 = var_0_2[arg_83_1]

	SetActive(arg_83_0.redPacketUI:Find("panel/panelBg"), true)
	SetActive(arg_83_0.redPacketUI:Find("panel/openImg"), false)
	SetActive(arg_83_0.redPacketUI:Find("panel/get"), false)
	SetActive(arg_83_0.redPacketUI:Find("panel/got"), true)
	SetActive(arg_83_0.redPacketUI:Find("panel/detail"), false)

	local var_83_1 = Drop.Create(var_83_0.content)

	var_83_1.count = 0

	updateDrop(arg_83_0.redPacketUI:Find("panel/got/item"), var_83_1)
	onButton(arg_83_0, arg_83_0.redPacketUI:Find("panel/got/item"), function()
		arg_83_0:emit(BaseUI.ON_DROP, var_83_1)
	end, SFX_PANEL)

	arg_83_0.redPacketUI:Find("panel/got/item/icon_bg"):GetComponent(typeof(Image)).enabled = false
	arg_83_0.redPacketUI:Find("panel/got/item/icon_bg/frame"):GetComponent(typeof(Image)).enabled = false

	setText(arg_83_0.redPacketUI:Find("panel/got/awardCount"), var_83_0.content[3])

	if var_83_0.type == 1 then
		SetActive(arg_83_0.redPacketUI:Find("panel/got/detailBtn"), false)
	else
		SetActive(arg_83_0.redPacketUI:Find("panel/got/detailBtn"), true)
		onButton(arg_83_0, arg_83_0.redPacketUI:Find("panel/got/detailBtn"), function()
			SetActive(arg_83_0.redPacketUI:Find("panel/panelBg"), false)
			SetActive(arg_83_0.redPacketUI:Find("panel/openImg"), true)
			SetActive(arg_83_0.redPacketUI:Find("panel/got"), false)
			SetActive(arg_83_0.redPacketUI:Find("panel/detail"), true)

			local var_85_0 = 0
			local var_85_1 = 0
			local var_85_2 = UIItemList.New(arg_83_0.redPacketUI:Find("panel/detail/detailScroll/Viewport/Content"), arg_83_0.redPacketUI:Find("panel/detail/detailScroll/Viewport/Content/charaGetCard"))

			var_85_2:make(function(arg_86_0, arg_86_1, arg_86_2)
				if arg_86_0 == UIItemList.EventUpdate then
					local var_86_0 = var_83_0.group_receive[arg_86_1 + 1]
					local var_86_1 = var_86_0[1]
					local var_86_2 = {
						var_86_0[2],
						var_86_0[3],
						var_86_0[4]
					}

					if var_86_0[1] ~= 0 then
						local var_86_3 = "unknown"

						if var_0_1[var_86_1] then
							var_86_3 = var_0_1[var_86_1].sculpture
						end

						setImageSprite(arg_86_2:Find("charaBg/chara"), LoadSprite("qicon/" .. var_86_3), false)
					else
						setImageSprite(arg_86_2:Find("charaBg/chara"), LoadSprite("ui/InstagramUI_atlas", "txdi_3"), false)
					end

					local var_86_4 = Drop.Create(var_86_2)

					var_86_4.count = 0

					updateDrop(arg_86_2:Find("item"), var_86_4)
					onButton(arg_83_0, arg_86_2:Find("item"), function()
						arg_83_0:emit(BaseUI.ON_DROP, var_86_4)
					end, SFX_PANEL)

					arg_86_2:Find("item/icon_bg"):GetComponent(typeof(Image)).enabled = false
					arg_86_2:Find("item/icon_bg/frame"):GetComponent(typeof(Image)).enabled = false

					setText(arg_86_2:Find("awardCount"), var_86_0[4])

					if var_86_0[4] > var_85_1 then
						var_85_0 = arg_86_1
						var_85_1 = var_86_0[4]
					end
				end
			end)
			var_85_2:align(#var_83_0.group_receive)

			for iter_85_0 = 1, #var_83_0.group_receive do
				SetActive(arg_83_0.redPacketUI:Find("panel/detail/detailScroll/Viewport/Content"):GetChild(iter_85_0 - 1):Find("charaBg/king"), var_85_0 == iter_85_0 - 1)
			end
		end, SFX_PANEL)
	end
end

function var_0_0.CloseRedPacketPanel(arg_88_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_88_0.redPacketUI, arg_88_0._tf:Find("subPages"))
	SetActive(arg_88_0.redPacketUI, false)
end

function var_0_0.SetData(arg_89_0)
	local var_89_0 = getProxy(InstagramChatProxy)

	arg_89_0.allChatList = var_89_0:GetChatList()
	arg_89_0.chatList = table.insertto({}, arg_89_0.allChatList)

	var_89_0:SortChatList()
end

function var_0_0.willExit(arg_90_0)
	local var_90_0 = arg_90_0.rightPanel:Find("chat/paintingMask/painting")

	if arg_90_0.paintingName then
		arg_90_0._loader:RemoveInst(var_90_0)

		arg_90_0.paintingName = nil
	end

	arg_90_0:RemoveAllTimer()
	arg_90_0:EixtOfficialAccounts()
end

function var_0_0.StartTimer(arg_91_0, arg_91_1, arg_91_2)
	local var_91_0 = Timer.New(arg_91_1, arg_91_2, 1)

	var_91_0:Start()
	table.insert(arg_91_0.timerList, var_91_0)
end

function var_0_0.RemoveAllTimer(arg_92_0)
	for iter_92_0, iter_92_1 in ipairs(arg_92_0.timerList) do
		iter_92_1:Stop()
	end

	arg_92_0.timerList = {}
end

function var_0_0.StartTimer2(arg_93_0, arg_93_1, arg_93_2)
	arg_93_0.timer = Timer.New(arg_93_1, arg_93_2, 1)

	arg_93_0.timer:Start()
end

function var_0_0.SpeedUpMessage(arg_94_0)
	local var_94_0 = pg.gameset.juuschat_dialogue_trigger_time.key_value / 1000
	local var_94_1 = pg.gameset.juuschat_entering_time.key_value / 1000

	for iter_94_0, iter_94_1 in ipairs(arg_94_0.timerList) do
		if iter_94_1.running then
			if iter_94_1.duration == var_94_1 then
				iter_94_1.time = 0.05
			elseif iter_94_1.time - var_94_0 < 0.05 then
				iter_94_1.time = 0.05

				arg_94_0:StartTimer2(function()
					arg_94_0:SpeedUpWaiting()
				end, 0.05)
			else
				iter_94_1.time = iter_94_1.time - var_94_0
			end
		end
	end
end

function var_0_0.SpeedUpWaiting(arg_96_0)
	local var_96_0 = pg.gameset.juuschat_entering_time.key_value / 1000

	for iter_96_0, iter_96_1 in ipairs(arg_96_0.timerList) do
		if iter_96_1.running and iter_96_1.duration == var_96_0 then
			iter_96_1.time = 0.05

			break
		end
	end
end

function var_0_0.ChangeFresh(arg_97_0)
	arg_97_0.canFresh = true
end

function var_0_0.ChangeCharaTextFunc(arg_98_0, arg_98_1, arg_98_2)
	local function var_98_0(arg_99_0)
		if arg_99_0:Find("chat/id"):GetComponent(typeof(Text)).text == tostring(arg_98_1) then
			setText(arg_99_0:Find("chat/msg"), arg_98_2)
		end
	end

	for iter_98_0 = 0, arg_98_0.charaScrollContent.childCount - 1 do
		local var_98_1 = arg_98_0.charaScrollContent:GetChild(iter_98_0)

		var_98_0(var_98_1)
	end
end

function var_0_0.ResetCharaTextFunc(arg_100_0, arg_100_1)
	local function var_100_0(arg_101_0)
		if arg_101_0:Find("chat/id"):GetComponent(typeof(Text)).text == tostring(arg_100_1) then
			setText(arg_101_0:Find("chat/msg"), arg_101_0:Find("chat/displayWord"):GetComponent(typeof(Text)).text)
		end
	end

	for iter_100_0 = 0, arg_100_0.charaScrollContent.childCount - 1 do
		local var_100_1 = arg_100_0.charaScrollContent:GetChild(iter_100_0)

		var_100_0(var_100_1)
	end
end

function var_0_0.SetEndAniEvent(arg_102_0, arg_102_1, arg_102_2)
	local var_102_0 = arg_102_1:GetComponent(typeof(DftAniEvent))

	if var_102_0 then
		var_102_0:SetEndEvent(function()
			arg_102_2()
			var_102_0:SetEndEvent(nil)
		end)
	end
end

function var_0_0.onBackPressed(arg_104_0)
	if isActive(arg_104_0.filterUI) then
		arg_104_0:CloseFilterPanel()

		return
	end

	if isActive(arg_104_0.topicUI) then
		arg_104_0:CloseTopicPanel()

		return
	end

	if isActive(arg_104_0.backgroundUI) then
		arg_104_0:CloseBackgroundPanel()

		return
	end

	if isActive(arg_104_0.redPacketUI) then
		arg_104_0:CloseRedPacketPanel()

		return
	end

	if isActive(arg_104_0.rightOfficialAccountsPanel) and isActive(arg_104_0.rightOfficialAccountsInfoPanel) then
		arg_104_0:ExitOfficialAccountsInfo()

		return
	end

	arg_104_0:emit(InstagramChatMediator.CLOSE_ALL)
end

function var_0_0.InitOfficialAccounts(arg_105_0)
	arg_105_0.rightOfficialAccountsListPanel = arg_105_0.rightOfficialAccountsPanel:Find("officialAccountsPanel")
	arg_105_0.rightOfficialAccountsInfoPanel = arg_105_0.rightOfficialAccountsPanel:Find("officialAccountsInfoPanel")

	setText(arg_105_0.rightOfficialAccountsListPanel:Find("topBg/Text"), i18n("juusoa_title"))
	setText(arg_105_0.rightOfficialAccountsInfoPanel:Find("topBg/Text"), i18n("juusoa_title"))

	arg_105_0.officialAccountsScroll = arg_105_0.rightOfficialAccountsListPanel:Find("charaScroll"):GetComponent("LScrollRect")
	arg_105_0.officialAccountsScroll.onInitItem = handler(arg_105_0, arg_105_0.OfficialAccountsInitItem)
	arg_105_0.officialAccountsScroll.onUpdateItem = handler(arg_105_0, arg_105_0.OfficialAccountsUpdateItem)
	arg_105_0.downloadmgr = BulletinBoardMgr.Inst
	arg_105_0.sprites = {}
	arg_105_0.toDownloadList = {}
	arg_105_0.officialAccountsInfoScroll = arg_105_0.rightOfficialAccountsInfoPanel:Find("scroll"):GetComponent(typeof(ScrollRect))
	arg_105_0.officialAccountsInfoItem = arg_105_0.rightOfficialAccountsInfoPanel:Find("scroll/content/infoItem")
	arg_105_0.commentList = UIItemList.New(arg_105_0.rightOfficialAccountsInfoPanel:Find("scroll/content/commentPanel"), arg_105_0.rightOfficialAccountsInfoPanel:Find("scroll/content/commentPanel/tpl"))
	arg_105_0.commentPanel = arg_105_0.rightOfficialAccountsInfoPanel:Find("last/bg2")
	arg_105_0.optionalPanel = arg_105_0.rightOfficialAccountsInfoPanel:Find("last/bg2/option")

	setActive(arg_105_0.rightOfficialAccountsPanel, false)
	setActive(arg_105_0.rightOfficialAccountsInfoPanel, false)
end

function var_0_0.UpdateOfficialAccounts(arg_106_0, arg_106_1)
	setActive(arg_106_0.rightChatPanel, false)
	setActive(arg_106_0.rightOfficialAccountsPanel, true)
	setActive(arg_106_0.rightOfficialAccountsListPanel, true)
	setActive(arg_106_0.rightOfficialAccountsInfoPanel, false)

	arg_106_0.currentChat = arg_106_1
	arg_106_0.instagramOfficialAccounts = {}

	for iter_106_0, iter_106_1 in pairs(getProxy(InstagramProxy):GetOfficialAccounts()) do
		table.insert(arg_106_0.instagramOfficialAccounts, iter_106_1)
	end

	table.sort(arg_106_0.instagramOfficialAccounts, function(arg_107_0, arg_107_1)
		return arg_107_0.id > arg_107_1.id
	end)
	arg_106_0.officialAccountsScroll:SetTotalCount(#arg_106_0.instagramOfficialAccounts)
end

function var_0_0.OfficialAccountsInitItem(arg_108_0, arg_108_1)
	arg_108_0.officialAccountsItemList[arg_108_1] = InstagramOfficialAccountsItem.New(tf(arg_108_1), arg_108_0)
end

function var_0_0.OfficialAccountsUpdateItem(arg_109_0, arg_109_1, arg_109_2)
	local var_109_0 = arg_109_0.officialAccountsItemList[arg_109_2]

	if var_109_0 == nil then
		arg_109_0:OfficialAccountsInitItem(arg_109_2)

		var_109_0 = arg_109_0.officialAccountsItemList[arg_109_2]
	end

	local var_109_1 = arg_109_0.instagramOfficialAccounts[arg_109_1 + 1]
	local var_109_2 = tf(arg_109_2)

	var_109_0:SetData(var_109_1.id)
	arg_109_0:SetImageByUrl(var_109_1.oaListPic, var_109_2:Find("Image"):GetComponent(typeof(RawImage)))
	onButton(arg_109_0, var_109_2, function()
		arg_109_0.currentOfficalID = var_109_1.id

		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, var_109_1.id, 2))
		arg_109_0:ShowOfficialAccountsInfo(var_109_1)
		arg_109_0:ReadOfficialAccountComment()

		arg_109_0.officialAccountsInfoScroll.verticalNormalizedPosition = 1
	end, SFX_PANEL)
end

function var_0_0.ShowOfficialAccountsInfo(arg_111_0, arg_111_1)
	setActive(arg_111_0.rightOfficialAccountsListPanel, false)
	setActive(arg_111_0.rightOfficialAccountsInfoPanel, true)
	arg_111_0:CloseCommentPanel()
	onButton(arg_111_0, arg_111_0.rightOfficialAccountsInfoPanel:Find("topBg"), function()
		arg_111_0:ExitOfficialAccountsInfo()
	end, SFX_PANEL)
	setScrollText(arg_111_0.officialAccountsInfoItem:Find("title/Text"), HXSet.hxLan(arg_111_1:getConfig("title")))
	setText(arg_111_0.officialAccountsInfoItem:Find("content"), arg_111_1:GetContent())
	arg_111_0:SetImageByUrl(arg_111_1:GetImage(), arg_111_0.officialAccountsInfoItem:Find("Image/Image"):GetComponent(typeof(RawImage)))
	setText(arg_111_0.officialAccountsInfoItem:Find("bottom/time"), arg_111_1:GetPushTime())
	arg_111_0:UpdateLinkBtn(arg_111_1.id)
	onButton(arg_111_0, arg_111_0.officialAccountsInfoItem:Find("bottom/time/share"), function()
		arg_111_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_SHARE, arg_111_1.id)
	end, SFX_PANEL)
	arg_111_0:UpdateCommentList(arg_111_1.id)
	Canvas.ForceUpdateCanvases()
	onToggle(arg_111_0, arg_111_0.commentPanel, function(arg_114_0)
		if arg_114_0 then
			arg_111_0:OpenCommentPanel(arg_111_1.id)
		else
			arg_111_0:CloseCommentPanel()
		end
	end, SFX_PANEL)

	local var_111_0 = arg_111_1:getConfig("official_type") == InstagramConst.OFFICIAL_TYPE.STORY
	local var_111_1 = EasterEggTools.GetActivity()

	if var_111_1 then
		var_111_0 = var_111_0 and not EasterEggTools.IsEnabled(var_111_1, EasterEggConst.SCENE.InstagramMainUI)
	end

	setActive(arg_111_0.officialAccountsInfoItem:Find("easterEgg"), var_111_0)
end

function var_0_0.ExitOfficialAccountsInfo(arg_115_0)
	setActive(arg_115_0.rightOfficialAccountsListPanel, true)
	setActive(arg_115_0.rightOfficialAccountsInfoPanel, false)

	arg_115_0.currentOfficalID = nil
end

function var_0_0.UpdateLinkBtn(arg_116_0, arg_116_1)
	local var_116_0 = getProxy(InstagramProxy):GetOfficialAccounts()[arg_116_1]
	local var_116_1 = var_116_0:IsLiking()
	local var_116_2 = arg_116_0.officialAccountsInfoItem:Find("bottom/notCare")

	if not var_116_1 then
		onButton(arg_116_0, var_116_2, function()
			arg_116_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_LIKE, var_116_0.id)
		end, SFX_PANEL)
	else
		removeOnButton(var_116_2)
	end

	setActive(var_116_2, not var_116_1)
	setActive(arg_116_0.officialAccountsInfoItem:Find("bottom/care"), var_116_1)
	setText(arg_116_0.officialAccountsInfoItem:Find("bottom/careText"), i18n("ins_word_like", var_116_0:GetLikeCnt()))
end

function var_0_0.UpdateCommentList(arg_118_0, arg_118_1)
	if arg_118_0.currentOfficalID ~= arg_118_1 then
		return
	end

	local var_118_0 = getProxy(InstagramProxy):GetOfficialAccounts()[arg_118_1]

	if not var_118_0 then
		return
	end

	local var_118_1, var_118_2 = var_118_0:GetCanDisplayComments()

	table.sort(var_118_1, function(arg_119_0, arg_119_1)
		return arg_119_0.time < arg_119_1.time
	end)
	arg_118_0.commentList:make(function(arg_120_0, arg_120_1, arg_120_2)
		if arg_120_0 == UIItemList.EventUpdate then
			local var_120_0 = var_118_1[arg_120_1 + 1]
			local var_120_1 = var_120_0:HasReply()

			setText(arg_120_2:Find("main/reply"), var_120_0:GetReplyBtnTxt())

			local var_120_2 = var_120_0:GetContent()
			local var_120_3 = SwitchSpecialChar(var_120_2)

			setText(arg_120_2:Find("main/content"), HXSet.hxLan(var_120_3))
			setText(arg_120_2:Find("main/bubble/Text"), var_120_0:GetReplyCnt())
			setText(arg_120_2:Find("main/time"), var_120_0:GetTime())

			if var_120_0:GetType() == Instagram.TYPE_PLAYER_COMMENT then
				local var_120_4, var_120_5 = var_120_0:GetIcon()

				setImageSprite(arg_120_2:Find("main/head/icon"), LoadSprite(var_120_4, var_120_5))
			else
				setImageSprite(arg_120_2:Find("main/head/icon"), LoadSprite("qicon/" .. var_120_0:GetIcon()), false)
			end

			if var_120_1 then
				onToggle(arg_118_0, arg_120_2:Find("main/bubble"), function(arg_121_0)
					setActive(arg_120_2:Find("replys"), arg_121_0)
				end, SFX_PANEL)
				arg_118_0:UpdateReplys(arg_120_2, var_120_0)
				triggerToggle(arg_120_2:Find("main/bubble"), true)
			else
				setActive(arg_120_2:Find("replys"), false)
				triggerToggle(arg_120_2:Find("main/bubble"), false)
			end

			arg_120_2:Find("main/bubble"):GetComponent(typeof(Toggle)).enabled = var_120_1
		end
	end)
	Canvas.ForceUpdateCanvases()
	arg_118_0.commentList:align(#var_118_1)
end

function var_0_0.UpdateReplys(arg_122_0, arg_122_1, arg_122_2)
	local var_122_0, var_122_1 = arg_122_2:GetCanDisplayReply()
	local var_122_2 = UIItemList.New(arg_122_1:Find("replys"), arg_122_1:Find("replys/sub"))

	table.sort(var_122_0, function(arg_123_0, arg_123_1)
		if arg_123_0.level == arg_123_1.level then
			if arg_123_0.time == arg_123_1.time then
				return arg_123_0.id < arg_123_1.id
			else
				return arg_123_0.time < arg_123_1.time
			end
		else
			return arg_123_0.level < arg_123_1.level
		end
	end)
	var_122_2:make(function(arg_124_0, arg_124_1, arg_124_2)
		if arg_124_0 == UIItemList.EventUpdate then
			local var_124_0 = var_122_0[arg_124_1 + 1]

			setImageSprite(arg_124_2:Find("head/icon"), LoadSprite("qicon/" .. var_124_0:GetIcon()), false)

			local var_124_1 = var_124_0:GetContent()
			local var_124_2 = SwitchSpecialChar(var_124_1)

			setText(arg_124_2:Find("content"), HXSet.hxLan(var_124_2))
		end
	end)
	var_122_2:align(#var_122_0)
end

function var_0_0.OpenCommentPanel(arg_125_0, arg_125_1)
	local var_125_0 = getProxy(InstagramProxy):GetOfficialAccounts()[arg_125_1]

	if not var_125_0:CanOpenComment() then
		return
	end

	setActive(arg_125_0.optionalPanel, true)

	local var_125_1 = var_125_0:GetOptionComment()

	arg_125_0.commentPanel.sizeDelta = Vector2(0, #var_125_1 * 120 + 40)

	local var_125_2 = UIItemList.New(arg_125_0.optionalPanel, arg_125_0.optionalPanel:Find("option1"))

	var_125_2:make(function(arg_126_0, arg_126_1, arg_126_2)
		if arg_126_0 == UIItemList.EventUpdate then
			local var_126_0 = arg_126_1 + 1
			local var_126_1 = var_125_1[var_126_0].text
			local var_126_2 = var_125_1[var_126_0].id
			local var_126_3 = var_125_1[var_126_0].index

			setText(arg_126_2:Find("Text"), HXSet.hxLan(var_126_1))
			onButton(arg_125_0, arg_126_2, function()
				pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(1, arg_125_1, 2))
				arg_125_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_COMMENT, arg_125_1, var_126_2, var_126_3)
				arg_125_0:CloseCommentPanel()
			end, SFX_PANEL)
		end
	end)
	var_125_2:align(#var_125_1)
end

function var_0_0.CloseCommentPanel(arg_128_0)
	arg_128_0.commentPanel.sizeDelta = Vector2(0, 0)

	setActive(arg_128_0.optionalPanel, false)
end

function var_0_0.ReadOfficialAccountComment(arg_129_0)
	if arg_129_0.currentChat and arg_129_0.currentChat.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT and arg_129_0.currentOfficalID then
		local var_129_0 = getProxy(InstagramProxy):GetOfficialAccounts()[arg_129_0.currentOfficalID]

		if var_129_0 and not var_129_0:IsReaded() then
			arg_129_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_MARK_READ, arg_129_0.currentOfficalID)
		end
	end
end

function var_0_0.RefreshOfficialAccountTips(arg_130_0)
	for iter_130_0, iter_130_1 in pairs(arg_130_0.officialAccountsItemList) do
		iter_130_1:RefreshTip()
	end

	arg_130_0.charaScrollrect:SetTotalCount(#arg_130_0.chatList)
end

function var_0_0.SetImageByUrl(arg_131_0, arg_131_1, arg_131_2, arg_131_3)
	if not arg_131_1 or arg_131_1 == "" then
		setActive(arg_131_2.gameObject, false)

		if arg_131_3 then
			arg_131_3()
		end
	else
		setActive(arg_131_2.gameObject, true)

		local var_131_0 = arg_131_0.sprites[arg_131_1]

		if var_131_0 then
			arg_131_2.texture = var_131_0

			if arg_131_3 then
				arg_131_3()
			end
		else
			arg_131_2.enabled = false

			arg_131_0.downloadmgr:GetTexture("ins", "1", arg_131_1, UnityEngine.Events.UnityAction_UnityEngine_Texture(function(arg_132_0)
				if arg_131_0.exited then
					return
				end

				if not arg_131_0.sprites then
					return
				end

				arg_131_0.sprites[arg_131_1] = arg_132_0
				arg_131_2.texture = arg_132_0
				arg_131_2.enabled = true

				if arg_131_3 then
					arg_131_3()
				end
			end))
			table.insert(arg_131_0.toDownloadList, arg_131_1)
		end
	end
end

function var_0_0.AddOfficialAccountsTimer(arg_133_0)
	arg_133_0:StopOfficialAccountsTimer()

	local var_133_0 = getProxy(InstagramProxy):GetOfficialAccounts()
	local var_133_1 = pg.TimeMgr.GetInstance():GetServerTime()

	for iter_133_0, iter_133_1 in pairs(var_133_0) do
		local var_133_2 = iter_133_1:GetFastestRefreshTime()

		if var_133_2 then
			local var_133_3 = var_133_2 - var_133_1

			if var_133_3 <= 0 then
				arg_133_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_UPDATE, iter_133_1.id)
			else
				arg_133_0.officialAccountsTimerList[iter_133_1.id] = Timer.New(function()
					arg_133_0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_UPDATE, iter_133_1.id)
				end, var_133_3, 1)

				arg_133_0.officialAccountsTimerList[iter_133_1.id]:Start()
			end
		end
	end
end

function var_0_0.StopOfficialAccountsTimer(arg_135_0)
	for iter_135_0, iter_135_1 in pairs(arg_135_0.officialAccountsTimerList) do
		arg_135_0.officialAccountsTimerList[iter_135_0]:Stop()
	end

	arg_135_0.officialAccountsTimerList = {}
end

function var_0_0.EixtOfficialAccounts(arg_136_0)
	arg_136_0:StopOfficialAccountsTimer()

	arg_136_0.officialAccountsItemList = nil
	arg_136_0.exited = true
	arg_136_0.sprites = nil

	for iter_136_0, iter_136_1 in ipairs(arg_136_0.toDownloadList or {}) do
		arg_136_0.downloadmgr:StopLoader(iter_136_1)
	end

	arg_136_0.toDownloadList = {}
end

return var_0_0
