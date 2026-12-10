local var_0_0 = class("SettingsBasePanel")
local var_0_1 = 0
local var_0_2 = 1
local var_0_3 = 2

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.parentTF = arg_1_1

	pg.DelegateInfo.New(arg_1_0)

	arg_1_0.state = var_0_1
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Init(arg_3_0, arg_3_1)
	if arg_3_0.state == var_0_1 then
		arg_3_0:Load(arg_3_1)
	else
		arg_3_1()
	end
end

function var_0_0.IsLoaded(arg_4_0)
	return arg_4_0.state == var_0_3
end

function var_0_0.Load(arg_5_0, arg_5_1)
	arg_5_0.state = var_0_2

	seriesAsync({
		function(arg_6_0)
			local var_6_0 = arg_5_0:getResource()

			SplitPackConst.DownloadByLuaArr(var_6_0, arg_6_0)
		end,
		function(arg_7_0)
			arg_5_0.requestUI = arg_5_0:GetLoader():GetPrefab("ui/" .. arg_5_0:GetUIName(), "", true, function(arg_8_0)
				arg_5_0.state = var_0_3
				arg_5_0._go = arg_8_0
				arg_5_0._tf = arg_8_0.transform

				setParent(arg_5_0._tf, arg_5_0.parentTF)
				arg_5_0:InitTitle()
				arg_5_0:OnInit()
				arg_5_0:OnUpdate()
				setActive(arg_5_0._tf, true)
				arg_7_0()
			end)
		end
	}, arg_5_1)
end

function var_0_0.InitTitle(arg_9_0)
	setText(arg_9_0._tf:Find("title"), arg_9_0:GetTitle())
	setText(arg_9_0._tf:Find("title/title_text"), arg_9_0:GetTitleEn())
end

function var_0_0.Dispose(arg_10_0)
	arg_10_0.exited = true

	pg.DelegateInfo.Dispose(arg_10_0)

	if arg_10_0.requestUI then
		arg_10_0:GetLoader():CancelRequest(arg_10_0.requestUI)

		arg_10_0.requestUI = nil
	end
end

function var_0_0.GetUIName(arg_11_0)
	assert(false, "overwrite me !!!")
end

function var_0_0.getResource(arg_12_0)
	return {
		"ui/" .. arg_12_0:GetUIName()
	}
end

function var_0_0.GetTitle(arg_13_0)
	assert(false, "overwrite me !!!")
end

function var_0_0.GetTitleEn(arg_14_0)
	assert(false, "overwrite me !!!")
end

function var_0_0.OnInit(arg_15_0)
	return
end

function var_0_0.OnUpdate(arg_16_0)
	return
end

return var_0_0
