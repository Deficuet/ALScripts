local var_0_0 = class("CourtYardBaseView")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.name = arg_1_1
	arg_1_0.storey = arg_1_2

	arg_1_0:Init()
end

function var_0_0.Init(arg_2_0)
	arg_2_0.isInit = false

	local var_2_0 = arg_2_0:GetStoreyModule()
	local var_2_1

	seriesAsync({
		function(arg_3_0)
			arg_2_0:LoadUI(var_2_0.__cname, function(arg_4_0)
				var_2_1 = arg_4_0

				arg_3_0()
			end)
		end,
		function(arg_5_0)
			arg_2_0:InitObjPool(arg_5_0)
		end,
		function(arg_6_0)
			onNextTick(arg_6_0)
		end
	}, function()
		arg_2_0.storeyModule = var_2_0.New(arg_2_0.storey, var_2_1)
		arg_2_0.isInit = true
	end)
end

function var_0_0.IsInit(arg_8_0)
	return arg_8_0.isInit == true
end

function var_0_0.LoadUI(arg_9_0, arg_9_1, arg_9_2)
	arg_9_0.resName = arg_9_1

	LoadAnyAsync("UI/" .. arg_9_0.resName, "", nil, function(arg_10_0)
		local var_10_0

		if arg_9_0.storey:GetStyle() == CourtYardConst.STYLE_PREVIEW then
			var_10_0 = pg.UIMgr.GetInstance().OverlayMain:Find("BackYardInterActionPreview(Clone)/frame/view")
		else
			var_10_0 = pg.UIMgr.GetInstance().UIMain:Find(arg_9_0.name .. "(Clone)")
		end

		setParent(arg_10_0, var_10_0)

		arg_9_0._go = arg_10_0

		arg_10_0.transform:SetSiblingIndex(1)
		setActive(arg_10_0, true)

		arg_9_0.poolRoot = arg_10_0.transform:Find("root")

		arg_9_2(arg_10_0)
	end)
end

function var_0_0.GetRect(arg_11_0)
	assert(arg_11_0.storeyModule)

	return arg_11_0.storeyModule.rectTF
end

function var_0_0.GetStoreyModule(arg_12_0)
	local var_12_0 = arg_12_0.storey

	return ({
		[CourtYardConst.STYLE_INNER] = CourtYardStoreyModule,
		[CourtYardConst.STYLE_OUTSIDE] = CourtYardOutStoreyModule,
		[CourtYardConst.STYLE_FEAST] = CourtYardFeastStoreyModule,
		[CourtYardConst.STYLE_PREVIEW] = CourtYardStoreyPreviewModule,
		[CourtYardConst.STYLE_REVERSE_PACMAN] = CourtYardReversePacmanStoreyModule
	})[var_12_0:GetStyle()]
end

function var_0_0.InitObjPool(arg_13_0, arg_13_1)
	local var_13_0 = arg_13_0.storey
	local var_13_1 = ({
		[CourtYardConst.STYLE_INNER] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_OUTSIDE] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_FEAST] = CourtYardFeastPoolMgr,
		[CourtYardConst.STYLE_PREVIEW] = CourtYardPoolMgr,
		[CourtYardConst.STYLE_REVERSE_PACMAN] = CourtYardReversePacmanPoolMgr
	})[var_13_0:GetStyle()].New()

	var_13_1:Init(arg_13_0.poolRoot, arg_13_1)

	arg_13_0.poolMgr = var_13_1
end

function var_0_0.GetCurrStorey(arg_14_0)
	return arg_14_0.storeyModule
end

function var_0_0.Dispose(arg_15_0)
	if arg_15_0.storeyModule then
		arg_15_0.storeyModule:Dispose()

		arg_15_0.storeyModule = nil
	end

	arg_15_0.storey = nil

	arg_15_0.poolMgr:Dispose()

	arg_15_0.poolMgr = nil
end

return var_0_0
