local var_0_0 = class("BackyardMsgBoxMgr")

function var_0_0.Init(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.view = arg_1_1
	arg_1_0.loaded = false
	arg_1_0.requestUI = arg_1_0:GetLoader():GetPrefab("ui/BackYardMsgBox", "", true, function(arg_2_0)
		if arg_1_0.exited then
			return
		end

		setParent(arg_2_0, pg.UIMgr.GetInstance().UIMain)

		arg_1_0._go = arg_2_0
		arg_1_0._tf = arg_2_0.transform
		arg_1_0.frame = findTF(arg_1_0._tf, "msg")
		arg_1_0.closeBtn = findTF(arg_1_0._tf, "frame/close")
		arg_1_0.context = findTF(arg_1_0._tf, "msg/Text"):GetComponent(typeof(Text))
		arg_1_0.cancelBtn = findTF(arg_1_0._tf, "msg/btns/btn2")
		arg_1_0.confirmBtn = findTF(arg_1_0._tf, "msg/btns/btn1")
		arg_1_0.helpPanel = findTF(arg_1_0._tf, "help_panel")
		arg_1_0._helpList = arg_1_0.helpPanel:Find("list")

		setText(arg_1_0._tf:Find("frame/title"), i18n("words_information"))
		setText(arg_1_0.cancelBtn:Find("Text"), i18n("word_cancel"))
		setText(arg_1_0.confirmBtn:Find("Text"), i18n("battle_result_confirm"))

		arg_1_0.loaded = true

		setActive(arg_1_0._tf, false)
		arg_1_2()
	end)

	pg.DelegateInfo.New(arg_1_0.view)
end

function var_0_0.GetLoader(arg_3_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Show(arg_4_0, arg_4_1)
	setActive(arg_4_0.frame, true)
	setActive(arg_4_0.helpPanel, false)

	if not arg_4_0.loaded then
		return
	end

	arg_4_0.isShowMsg = true
	arg_4_0.context.text = arg_4_1.content
	arg_4_0.onYes = arg_4_1.onYes
	arg_4_0.onNo = arg_4_1.onNo

	arg_4_0:Common(arg_4_1)
end

function var_0_0.Common(arg_5_0, arg_5_1)
	onButton(arg_5_0.view, arg_5_0.confirmBtn, function()
		if arg_5_0.onYes then
			arg_5_0.onYes()
		end

		arg_5_0:Hide()
	end, arg_5_1.yesSound or SFX_PANEL)
	onButton(arg_5_0.view, arg_5_0._tf, function()
		arg_5_0:Hide()
	end, SFX_PANEL)
	onButton(arg_5_0.view, arg_5_0.closeBtn, function()
		arg_5_0:Hide()
	end, SFX_PANEL)
	onButton(arg_5_0.view, arg_5_0.cancelBtn, function()
		if arg_5_0.onNo then
			arg_5_0.onNo()
		end

		arg_5_0:Hide()
	end, SFX_PANEL)
	setActive(arg_5_0.cancelBtn, not arg_5_1.hideNo)
	setActive(arg_5_0._tf, true)
	pg.UIMgr.GetInstance():OverlayPanel(arg_5_0._tf)
end

function var_0_0.ShowHelp(arg_10_0, arg_10_1)
	setActive(arg_10_0.frame, false)
	setActive(arg_10_0.helpPanel, true)

	local var_10_0 = arg_10_1.helps

	for iter_10_0 = #var_10_0, arg_10_0._helpList.childCount - 1 do
		Destroy(arg_10_0._helpList:GetChild(iter_10_0))
	end

	for iter_10_1 = arg_10_0._helpList.childCount, #var_10_0 - 1 do
		cloneTplTo(arg_10_0._helpTpl, arg_10_0._helpList)
	end

	for iter_10_2, iter_10_3 in ipairs(var_10_0) do
		local var_10_1 = arg_10_0._helpList:GetChild(iter_10_2 - 1)

		setActive(var_10_1, true)

		local var_10_2 = var_10_1:Find("icon")

		setActive(var_10_2, iter_10_3.icon)
		setActive(findTF(var_10_1, "line"), iter_10_3.line)

		local var_10_3 = var_10_1:Find("richText"):GetComponent("RichText")

		setText(var_10_1, HXSet.hxLan(iter_10_3.info and SwitchSpecialChar(iter_10_3.info, true) or ""))
	end

	arg_10_0:Common(arg_10_1)
end

function var_0_0.Hide(arg_11_0)
	arg_11_0.onYes = nil
	arg_11_0.onNo = nil
	arg_11_0.isShowMsg = false

	setActive(arg_11_0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_11_0._tf, pg.UIMgr.GetInstance().UIMain)
end

function var_0_0.Destroy(arg_12_0)
	arg_12_0.exited = true

	if arg_12_0.isShowMsg then
		arg_12_0:Hide()
	end

	if arg_12_0.requestUI then
		arg_12_0:GetLoader():CancelRequest(arg_12_0.requestUI)

		arg_12_0.requestUI = nil
	end
end

return var_0_0
