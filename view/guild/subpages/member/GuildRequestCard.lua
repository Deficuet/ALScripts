local var_0_0 = class("GuildRequestCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.tf = tf(arg_2_1)
	arg_2_0.nameTF = arg_2_0.tf:Find("frame/request_info/name"):GetComponent(typeof(Text))
	arg_2_0.levelTF = arg_2_0.tf:Find("frame/request_info/level"):GetComponent(typeof(Text))
	arg_2_0.dateTF = arg_2_0.tf:Find("frame/request_info/date"):GetComponent(typeof(Text))
	arg_2_0.msg = arg_2_0.tf:Find("frame/request_content/Text"):GetComponent(typeof(Text))
	arg_2_0.iconTF = arg_2_0.tf:Find("frame/shipicon/icon"):GetComponent(typeof(Image))
	arg_2_0.starsTF = arg_2_0.tf:Find("frame/shipicon/stars")
	arg_2_0.circle = arg_2_0.tf:Find("frame/shipicon/frame")
	arg_2_0.starTF = arg_2_0.tf:Find("frame/shipicon/stars/star")
	arg_2_0.rejectBtn = arg_2_0.tf:Find("frame/refuse_btn")
	arg_2_0.accpetBtn = arg_2_0.tf:Find("frame/accpet_btn")
end

function var_0_0.Update(arg_3_0, arg_3_1)
	arg_3_0:Clear()

	arg_3_0.requestVO = arg_3_1
	arg_3_0.nameTF.text = arg_3_1.player.name
	arg_3_0.levelTF.text = "Lv." .. arg_3_1.player.level

	local var_3_0 = getOfflineTimeStamp(arg_3_1.timestamp)

	arg_3_0.dateTF.text = var_3_0
	arg_3_0.msg.text = arg_3_1.content

	local var_3_1 = arg_3_1.player
	local var_3_2 = AttireFrame.attireFrameRes(var_3_1, var_3_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, var_3_1.propose)

	arg_3_0:GetLoader():RegisterInst(arg_3_0.circle, arg_3_0:GetLoader():GetPrefab("IconFrame/" .. var_3_2, "", true, function(arg_4_0)
		arg_4_0.name = var_3_2
		findTF(arg_4_0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

		setParent(arg_4_0, arg_3_0.circle, false)
	end))

	local var_3_3 = pg.ship_data_statistics[arg_3_1.player.icon]

	if var_3_3 then
		local var_3_4 = arg_3_1.player:getPainting()

		LoadSpriteAsync("qicon/" .. var_3_4, "", function(arg_5_0)
			arg_3_0.iconTF.sprite = arg_5_0
		end)

		local var_3_5 = arg_3_0.starsTF.childCount

		for iter_3_0 = var_3_5, var_3_3.star - 1 do
			cloneTplTo(arg_3_0.starTF, arg_3_0.starsTF)
		end

		for iter_3_1 = 1, var_3_5 do
			local var_3_6 = arg_3_0.starsTF:GetChild(iter_3_1 - 1)

			setActive(var_3_6, iter_3_1 <= var_3_3.star)
		end
	end
end

function var_0_0.Clear(arg_6_0)
	arg_6_0:GetLoader():RemoveInst(arg_6_0.circle)
end

function var_0_0.Dispose(arg_7_0)
	arg_7_0:Clear()
end

return var_0_0
