local var_0_0 = class("CatteryCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0._go = arg_2_1
	arg_2_0._tf = tf(arg_2_1)
	arg_2_0.lockTF = findTF(arg_2_0._tf, "lock")
	arg_2_0.unlockTF = findTF(arg_2_0._tf, "unlock")
	arg_2_0.style = arg_2_0.unlockTF:Find("mask/bg"):GetComponent(typeof(Image))
	arg_2_0.char = findTF(arg_2_0.unlockTF, "char")
	arg_2_0.empty = findTF(arg_2_0.unlockTF, "empty")
	arg_2_0.commanderExp = findTF(arg_2_0.unlockTF, "commander_exp")
	arg_2_0.bubble = findTF(arg_2_0.unlockTF, "bubble")
	arg_2_0.levelTxt = findTF(arg_2_0.commanderExp, "level/Text"):GetComponent(typeof(Text))
	arg_2_0.expTxt = findTF(arg_2_0.commanderExp, "exp/Text"):GetComponent(typeof(Text))
	arg_2_0.clean = findTF(arg_2_0.bubble, "clean")
	arg_2_0.feed = findTF(arg_2_0.bubble, "feed")
	arg_2_0.play = findTF(arg_2_0.bubble, "play")
	arg_2_0.expAddition = findTF(arg_2_0.unlockTF, "exp_addition")
	arg_2_0.expAdditionTxt = arg_2_0.expAddition:Find("Text"):GetComponent(typeof(Text))
end

function var_0_0.Update(arg_3_0, arg_3_1)
	arg_3_0.cattery = arg_3_1

	local var_3_0 = arg_3_1:GetState()
	local var_3_1 = var_3_0 == Cattery.STATE_LOCK

	if var_3_1 then
		setActive(arg_3_0.bubble, false)
	elseif var_3_0 == Cattery.STATE_EMPTY then
		arg_3_0:FlushEmpty()
	elseif var_3_0 == Cattery.STATE_OCCUPATION then
		arg_3_0:FlushCommander()
	end

	setActive(arg_3_0.lockTF, var_3_1)
	setActive(arg_3_0.unlockTF, not var_3_1)
	arg_3_0:UpdateStyle()
end

function var_0_0.UpdateStyle(arg_4_0)
	local var_4_0 = arg_4_0.cattery
	local var_4_1 = var_4_0:GetState()

	if not (var_4_1 == Cattery.STATE_LOCK) then
		local var_4_2 = var_4_0:_GetStyle_()

		if var_4_1 == Cattery.STATE_EMPTY then
			arg_4_0.style.sprite = LoadSprite("CatteryStyle/" .. var_4_2:GetName(false), "")
		else
			arg_4_0.style.sprite = LoadSprite("CatteryStyle/" .. var_4_2:GetName(var_4_0:IsDirty()), "")
		end
	end
end

function var_0_0.FlushEmpty(arg_5_0)
	setActive(arg_5_0.empty, true)
	setActive(arg_5_0.commanderExp, false)
	setActive(arg_5_0.bubble, false)
	arg_5_0:ReturnChar()
	arg_5_0:InitBubble()
end

function var_0_0.FlushCommander(arg_6_0)
	setActive(arg_6_0.empty, false)
	setActive(arg_6_0.commanderExp, true)
	setActive(arg_6_0.bubble, true)

	local var_6_0 = arg_6_0.cattery:GetCommander()

	arg_6_0.levelTxt.text = "LV." .. var_6_0:getLevel()
	arg_6_0.expTxt.text = var_6_0.exp .. "/" .. var_6_0:getNextLevelExp()

	arg_6_0:LoadChar(var_6_0)
	arg_6_0:InitBubble()
end

function var_0_0.LoadChar(arg_7_0, arg_7_1)
	arg_7_0.painting = arg_7_1:getPainting()

	arg_7_0:GetLoader():GetPaintingPrefab({
		arg_7_0.char,
		arg_7_0.painting,
		"info",
		nil,
		"commanderpainting/"
	}, false, nil)
end

function var_0_0.ReturnChar(arg_8_0)
	if arg_8_0.painting then
		arg_8_0:GetLoader():RemoveInst(arg_8_0.char)

		arg_8_0.painting = nil
	end
end

function var_0_0.InitBubble(arg_9_0)
	local var_9_0 = arg_9_0.cattery
	local var_9_1 = var_9_0:ExistCleanOP()
	local var_9_2 = var_9_0:ExiseFeedOP()
	local var_9_3 = var_9_0:ExistPlayOP()

	setActive(arg_9_0.clean, var_9_1)
	setActive(arg_9_0.feed, var_9_2)
	setActive(arg_9_0.play, var_9_3)
	setActive(arg_9_0.bubble, var_9_1 or var_9_2 or var_9_3)
end

function var_0_0.AddExpAnim(arg_10_0, arg_10_1, arg_10_2)
	arg_10_0:RemoveTimer()

	arg_10_0.expAdditionTxt.text = arg_10_1

	setActive(arg_10_0.expAddition, true)

	arg_10_0.timer = Timer.New(function()
		arg_10_0:RemoveTimer()
		setActive(arg_10_0.expAddition, false)
		arg_10_2()
	end, 1, 1)

	arg_10_0.timer:Start()
end

function var_0_0.RemoveTimer(arg_12_0)
	if arg_12_0.timer then
		arg_12_0.timer:Stop()

		arg_12_0.timer = nil
	end
end

function var_0_0.Dispose(arg_13_0)
	arg_13_0:ReturnChar()
	arg_13_0:RemoveTimer()
end

return var_0_0
