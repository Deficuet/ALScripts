local var_0_0 = class("SummaryPage")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0._go = arg_1_1
	arg_1_0._tf = tf(arg_1_1)

	pg.DelegateInfo.New(arg_1_0)
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("summary", AutoLoader)
end

function var_0_0.Init(arg_3_0, arg_3_1)
	arg_3_0.summaryInfoVO = arg_3_1

	arg_3_0:OnInit()
end

function var_0_0.OnInit(arg_4_0)
	assert(false)
end

function var_0_0.Show(arg_5_0, arg_5_1)
	setActive(arg_5_0._tf, true)

	if arg_5_1 then
		arg_5_1()
	end
end

function var_0_0.Hide(arg_6_0, arg_6_1)
	setActive(arg_6_0._tf, false)

	if arg_6_1 then
		arg_6_1()
	end
end

function var_0_0.inAnim(arg_7_0)
	assert(false)
end

function var_0_0.Clear(arg_8_0)
	return
end

function var_0_0.Dispose(arg_9_0)
	pg.DelegateInfo.Dispose(arg_9_0)
	arg_9_0:Clear()
end

return var_0_0
