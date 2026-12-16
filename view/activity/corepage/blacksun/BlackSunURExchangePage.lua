local var_0_0 = class("BlackSunURExchangePage", import("view.activity.CorePage.CoreURExchangeTemplatePage"))

function var_0_0.getResource(arg_1_0, arg_1_1)
	local var_1_0 = {
		"ui/blacksunurexchangepage_atlas"
	}

	table.insertto(var_1_0, var_0_0.super.getResource(arg_1_0, arg_1_1))

	return var_1_0
end

function var_0_0.OnInit(arg_2_0)
	var_0_0.super.OnInit(arg_2_0)

	arg_2_0._btnExchange = arg_2_0._tf:Find("AD/btn_exchange_on")
	arg_2_0._btnExchange_off = arg_2_0._tf:Find("AD/btn_exchange_off")
	arg_2_0._msgBoxBtnCancel = arg_2_0._msgBox:Find("msg_box/btn_cancel")
	arg_2_0._msgBoxBtnConfirm = arg_2_0._msgBox:Find("msg_box/btn_confirm")
	arg_2_0._msgBoxLabel = arg_2_0._msgBox:Find("msg_box/label/text_cn")
	arg_2_0._msgBoxItem = arg_2_0._msgBox:Find("msg_box/item/IconTpl")
	arg_2_0._msgBoxItemName = arg_2_0._msgBox:Find("msg_box/item/name")
	arg_2_0._msgBoxItemDesc = arg_2_0._msgBox:Find("msg_box/item/desc")

	setText(arg_2_0._msgBoxLabel, i18n("title_info"))
end

function var_0_0.OnFirstFlush(arg_3_0)
	var_0_0.super.OnFirstFlush(arg_3_0)
	onButton(arg_3_0, arg_3_0._btnExchange, function()
		local var_4_0 = Drop.Create({
			arg_3_0.curGoods.commodity_type,
			arg_3_0.curGoods.commodity_id,
			1
		})

		updateDrop(arg_3_0._msgBoxItem, var_4_0)
		setText(arg_3_0._msgBoxItemName, var_4_0:getName())
		setText(arg_3_0._msgBoxItemDesc, var_4_0.desc)
		pg.UIMgr.GetInstance():BlurPanel(arg_3_0._msgBox)
		setActive(arg_3_0._msgBox, true)

		arg_3_0.isMsgBoxShow = true
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0._btnExchange_off, function()
		setActive(arg_3_0._ptTip, true)

		arg_3_0.leantween = LeanTween.delayedCall(1, System.Action(function()
			setActive(arg_3_0._ptTip, false)
		end)).uniqueId
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0._btnHelp, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("UrExchange_Pt_NPC_help")
		})
	end, SFX_PANEL)
end

function var_0_0.OnUpdateFlush(arg_8_0)
	arg_8_0:UpdateExchangeStatus()
	arg_8_0.uilist:align(#arg_8_0.taskConfig)
	arg_8_0:UpdatePtCount()
	setActive(arg_8_0._btnExchange:Find("red"), arg_8_0.canExchange)
	setActive(arg_8_0._btnExchange, arg_8_0.canExchange)
	setActive(arg_8_0._btnExchange_off, not arg_8_0.canExchange)

	local var_8_0 = math.max(1, arg_8_0.restExchange)

	GetImageSpriteFromAtlasAsync("ui/blacksunurexchangepage_atlas", "btn_exchange_on_" .. var_8_0, arg_8_0._btnExchange)
	GetImageSpriteFromAtlasAsync("ui/blacksunurexchangepage_atlas", "btn_exchange_off_" .. var_8_0, arg_8_0._btnExchange_off)
end

return var_0_0
