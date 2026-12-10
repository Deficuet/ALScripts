local var_0_0 = class("GuildMemberCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.go = arg_2_1
	arg_2_0.tf = tf(arg_2_1)
	arg_2_0.iconTF = arg_2_0.tf:Find("shipicon/icon"):GetComponent(typeof(Image))
	arg_2_0.starsTF = arg_2_0.tf:Find("shipicon/stars")
	arg_2_0.starTF = arg_2_0.tf:Find("shipicon/stars/star")
	arg_2_0.levelTF = arg_2_0.tf:Find("level/Text"):GetComponent(typeof(Text))
	arg_2_0.nameTF = arg_2_0.tf:Find("name_bg/Text"):GetComponent(typeof(Text))
	arg_2_0.dutyTF = arg_2_0.tf:Find("duty"):GetComponent(typeof(Image))
	arg_2_0.livenessTF = arg_2_0.tf:Find("liveness/Text"):GetComponent(typeof(Text))
	arg_2_0.onLine = arg_2_0.tf:Find("online_tag")
	arg_2_0.offLine = arg_2_0.tf:Find("last_time")
	arg_2_0.onLineLabel = arg_2_0.tf:Find("online")
	arg_2_0.offLineLabel = arg_2_0.tf:Find("offline")
	arg_2_0.offLineText = arg_2_0.tf:Find("last_time/Text"):GetComponent(typeof(Text))
	arg_2_0.maskTF = arg_2_0.tf:Find("mask")
	arg_2_0.timerTF = arg_2_0.tf:Find("mask/Text"):GetComponent(typeof(Text))
	arg_2_0.borderTF = arg_2_0.tf:Find("selected")
	arg_2_0.bg = arg_2_0.tf:Find("bg")
	arg_2_0.circle = arg_2_0.tf:Find("shipicon/frame")
end

function var_0_0.Update(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0.memberVO = arg_3_1

	arg_3_0:Clear()

	local var_3_0 = pg.ship_data_statistics[arg_3_1.icon]
	local var_3_1 = Ship.New({
		configId = arg_3_1.icon,
		skin_id = arg_3_1.skinId,
		propose = arg_3_1.proposeTime
	})

	LoadSpriteAsync("qicon/" .. var_3_1:getPainting(), "", function(arg_4_0)
		if not IsNil(arg_3_0.iconTF) then
			arg_3_0.iconTF.sprite = arg_4_0
		end
	end)

	local var_3_2 = AttireFrame.attireFrameRes(arg_3_1, arg_3_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, arg_3_1.propose)

	arg_3_0:GetLoader():RegisterInst(arg_3_0.circle, arg_3_0:GetLoader():GetPrefab("IconFrame/" .. var_3_2, var_3_2, true, function(arg_5_0)
		arg_5_0.name = var_3_2
		findTF(arg_5_0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

		setParent(arg_5_0, arg_3_0.circle, false)
	end))

	local var_3_3 = LoadSprite("dutyicon", arg_3_1.duty)

	arg_3_0.dutyTF.sprite = var_3_3

	local var_3_4 = arg_3_0.starsTF.childCount

	for iter_3_0 = var_3_4, var_3_0.star - 1 do
		cloneTplTo(arg_3_0.starTF, arg_3_0.starsTF)
	end

	for iter_3_1 = 1, var_3_4 do
		local var_3_5 = arg_3_0.starsTF:GetChild(iter_3_1 - 1)

		setActive(var_3_5, iter_3_1 <= var_3_0.star)
	end

	arg_3_0.levelTF.text = arg_3_1.level
	arg_3_0.nameTF.text = arg_3_1.name
	arg_3_0.livenessTF.text = arg_3_1.liveness

	setActive(arg_3_0.onLine, arg_3_1:isOnline())
	setActive(arg_3_0.offLine, not arg_3_1:isOnline())
	setActive(arg_3_0.onLineLabel, arg_3_1:isOnline())
	setActive(arg_3_0.offLineLabel, not arg_3_1:isOnline())

	if not arg_3_1:isOnline() then
		arg_3_0.offLineText.text = getOfflineTimeStamp(arg_3_1.preOnLineTime)
	end

	local var_3_6 = arg_3_1.duty == GuildConst.DUTY_COMMANDER and arg_3_2:inKickTime()

	setActive(arg_3_0.maskTF, var_3_6)

	if var_3_6 then
		arg_3_0:AddTimer(function()
			local var_6_0 = arg_3_2:getKickLeftTime()

			if var_6_0 > 0 then
				arg_3_0.timerTF.text = pg.TimeMgr.GetInstance():DescCDTime(var_6_0)
			else
				arg_3_0.timerTF.text = ""

				setActive(arg_3_0.maskTF, false)
			end
		end)
	end
end

function var_0_0.AddTimer(arg_7_0, arg_7_1)
	if arg_7_0.timer then
		arg_7_0.timer:Stop()

		arg_7_0.timer = nil
	end

	arg_7_0.timer = Timer.New(arg_7_1, 1, -1)

	arg_7_0.timer:Start()
	arg_7_0.timer.func()
end

function var_0_0.Clear(arg_8_0)
	arg_8_0:GetLoader():RemoveInst(arg_8_0.circle)

	if arg_8_0.timer then
		arg_8_0.timer:Stop()

		arg_8_0.timer = nil
	end
end

function var_0_0.SetSelected(arg_9_0, arg_9_1)
	setActive(arg_9_0.borderTF, arg_9_1)
	setActive(arg_9_0.bg, not arg_9_1)
end

function var_0_0.Dispose(arg_10_0)
	arg_10_0.exited = true

	arg_10_0:Clear()
end

return var_0_0
