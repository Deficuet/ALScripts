pg = pg or {}
pg.UserAgreementMgr = singletonClass("UserAgreementMgr")

local var_0_0 = pg.UserAgreementMgr
local var_0_1 = "UserAgreementUI"
local var_0_2 = 0
local var_0_3 = 1
local var_0_4 = 2

function var_0_0.Init(arg_1_0, arg_1_1)
	arg_1_0.state = var_0_2

	if arg_1_1 then
		arg_1_1()
	end
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Show(arg_3_0, arg_3_1)
	arg_3_0.onClose = arg_3_1.onClose
	arg_3_0.content = arg_3_1.content
	arg_3_0.forceRead = arg_3_1.forceRead
	arg_3_0.title = arg_3_1.title

	if arg_3_0.state == var_0_2 then
		arg_3_0:LoadUI()
	elseif arg_3_0.state == var_0_4 then
		arg_3_0:Flush()
	elseif arg_3_0.state == var_0_3 then
		-- block empty
	end
end

function var_0_0.LoadUI(arg_4_0)
	arg_4_0.state = var_0_3

	pg.UIMgr.GetInstance():LoadingOn()

	arg_4_0.requestUI = arg_4_0:GetLoader():GetPrefab("ui/" .. var_0_1, "", true, function(arg_5_0)
		arg_4_0.state = var_0_4

		pg.UIMgr.GetInstance():LoadingOff()

		arg_4_0._go = arg_5_0

		arg_4_0:OnLoaded()
		arg_4_0:Flush()
		setActive(arg_4_0._go, true)
		pg.UIMgr.GetInstance():BlurPanel(arg_4_0._go.transform)
	end)
end

function var_0_0.OnLoaded(arg_6_0)
	arg_6_0.contentTxt = arg_6_0._go.transform:Find("window/container/scrollrect/content/Text"):GetComponent(typeof(Text))
	arg_6_0.acceptBtn = arg_6_0._go.transform:Find("window/accept_btn")
	arg_6_0.acceptBtnTxt = arg_6_0.acceptBtn:Find("Text"):GetComponent(typeof(Text))
	arg_6_0.scrollrect = arg_6_0._go.transform:Find("window/container/scrollrect"):GetComponent(typeof(ScrollRect))
	arg_6_0.titleTxt = arg_6_0._go.transform:Find("window/title"):GetComponent(typeof(Text))
	arg_6_0.msgboxTitleTxt = arg_6_0._go.transform:Find("window/title1/Text"):GetComponent(typeof(Text))
end

function var_0_0.Flush(arg_7_0)
	arg_7_0.msgboxTitleTxt.text = i18n("title_info")
	arg_7_0.contentTxt.text = arg_7_0.content
	arg_7_0.acceptBtnTxt.text = i18n("word_back")
	arg_7_0.titleTxt.text = arg_7_0.title

	local var_7_0 = not arg_7_0.forceRead

	onButton(nil, arg_7_0.acceptBtn, function()
		if var_7_0 then
			arg_7_0:Hide()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("read_the_user_agreement"))
		end
	end)
	onScroll(nil, arg_7_0.scrollrect.gameObject, function(arg_9_0)
		if arg_9_0.y <= 0.01 and not var_7_0 then
			var_7_0 = true

			setButtonEnabled(arg_7_0.acceptBtn, var_7_0)
		end
	end)
	setButtonEnabled(arg_7_0.acceptBtn, var_7_0)
	scrollTo(arg_7_0.scrollrect.gameObject, 0, 1)
end

function var_0_0.Hide(arg_10_0)
	if arg_10_0.onClose then
		arg_10_0.onClose()
	end

	if arg_10_0.acceptBtn then
		removeOnButton(arg_10_0.acceptBtn)
	end

	if arg_10_0.scrollrect then
		arg_10_0.scrollrect.onValueChanged:RemoveAllListeners()
	end

	arg_10_0.onClose = nil
	arg_10_0.content = nil
	arg_10_0.forceRead = nil
	arg_10_0.title = nil

	if arg_10_0._go then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_10_0._go.transform, pg.UIMgr.GetInstance().UIMain)

		arg_10_0._go = nil
	end

	if arg_10_0.requestUI then
		arg_10_0:GetLoader():CancelRequest(arg_10_0.requestUI)

		arg_10_0.requestUI = nil
	end

	arg_10_0.state = var_0_2
end

function var_0_0.ShowForBiliPrivate(arg_11_0)
	local var_11_0 = require("GameCfg.useragreems.BiliPrivate")

	arg_11_0:Show({
		content = var_11_0.content,
		title = var_11_0.title
	})
end

function var_0_0.ShowForBiliLicence(arg_12_0)
	local var_12_0 = require("GameCfg.useragreems.BiliLicence")

	arg_12_0:Show({
		content = var_12_0.content,
		title = var_12_0.title
	})
end

function var_0_0.ShowChtPrivate(arg_13_0)
	local var_13_0 = require("GameCfg.useragreems.ChtPrivate")

	arg_13_0:Show({
		content = var_13_0.content,
		title = var_13_0.title
	})
end

function var_0_0.ShowChtLicence(arg_14_0)
	local var_14_0 = require("GameCfg.useragreems.ChtLicence")

	arg_14_0:Show({
		content = var_14_0.content,
		title = var_14_0.title
	})
end
