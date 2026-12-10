local var_0_0 = class("FriendCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0.go = arg_2_1
	arg_2_0.tf = tf(arg_2_1)
	arg_2_0.nameTF = arg_2_0.tf:Find("frame/request_info/name_bg/Text"):GetComponent(typeof(Text))
	arg_2_0.iconTF = arg_2_0.tf:Find("icon/icon_bg/icon"):GetComponent(typeof(Image))
	arg_2_0.circle = arg_2_0.tf:Find("icon/icon_bg/frame")
	arg_2_0.starList = UIItemList.New(arg_2_0.tf:Find("icon/icon_bg/stars"), arg_2_0.tf:Find("icon/icon_bg/stars/star"))
	arg_2_0.manifestoTF = arg_2_0.tf:Find("frame/request_content/Text"):GetComponent(typeof(Text))
	arg_2_0.resumeBtn = arg_2_0.tf:Find("resume_btn")
end

function var_0_0.update(arg_3_0, arg_3_1)
	arg_3_0:clear()

	arg_3_0.friendVO = arg_3_1
	arg_3_0.nameTF.text = arg_3_1.name

	local var_3_0 = pg.ship_data_statistics[arg_3_1.icon]
	local var_3_1 = Ship.New({
		configId = arg_3_1.icon
	})

	LoadSpriteAsync("qicon/" .. var_3_1:getPrefab(), "", function(arg_4_0)
		arg_3_0.iconTF.sprite = arg_4_0
	end)

	local var_3_2 = AttireFrame.attireFrameRes(arg_3_1, arg_3_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, arg_3_1.propose)

	arg_3_0:GetLoader():RegisterInst(arg_3_0.circle, arg_3_0:GetLoader():GetPrefab("IconFrame/" .. var_3_2, var_3_2, true, function(arg_5_0)
		arg_5_0.name = var_3_2
		findTF(arg_5_0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

		setParent(arg_5_0, arg_3_0.circle, false)
	end))

	local var_3_3 = var_3_1:getStar()

	arg_3_0.starList:align(var_3_3)
end

function var_0_0.clear(arg_6_0)
	arg_6_0:GetLoader():RemoveInst(arg_6_0.circle)
end

function var_0_0.dispose(arg_7_0)
	pg.DelegateInfo.Dispose(arg_7_0)
	arg_7_0:clear()
end

return var_0_0
