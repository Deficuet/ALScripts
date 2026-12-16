local var_0_0 = class("AutoLoader")

function var_0_0.Ctor(arg_1_0)
	arg_1_0._loadingRequest = {}
	arg_1_0._instRequestDic = {}
	arg_1_0._requestInstDict = {}
end

function var_0_0.StartRequest(arg_2_0, arg_2_1)
	arg_2_0._loadingRequest[arg_2_1] = true

	arg_2_1:Start(function(arg_3_0)
		assert(arg_2_0._loadingRequest[arg_2_1])
		existCall(arg_2_1.loadResultCallback, arg_3_0)

		if arg_3_0 then
			-- block empty
		else
			arg_2_0:CancelRequest(arg_2_1)
		end
	end)
end

function var_0_0.CancelRequest(arg_4_0, arg_4_1)
	if not arg_4_0._loadingRequest[arg_4_1] then
		return
	end

	arg_4_0._loadingRequest[arg_4_1] = nil

	if arg_4_0._requestInstDict[arg_4_1] then
		arg_4_0:RemoveInst(arg_4_0._requestInstDict[arg_4_1])

		arg_4_0._requestInstDict[arg_4_1] = nil
	end

	arg_4_1:Stop()
end

function var_0_0.RegisterInst(arg_5_0, arg_5_1, ...)
	local var_5_0 = arg_5_0._instRequestDic[arg_5_1] or {}

	for iter_5_0, iter_5_1 in ipairs({
		...
	}) do
		assert(not arg_5_0._requestInstDict[iter_5_1])

		if arg_5_0._loadingRequest[iter_5_1] then
			table.insert(var_5_0, iter_5_1)

			arg_5_0._requestInstDict[iter_5_1] = arg_5_1
		end
	end

	arg_5_0._instRequestDic[arg_5_1] = var_5_0
end

function var_0_0.RemoveInst(arg_6_0, arg_6_1)
	if not arg_6_0._instRequestDic[arg_6_1] then
		return
	end

	local var_6_0 = arg_6_0._instRequestDic[arg_6_1]

	arg_6_0._instRequestDic[arg_6_1] = nil

	for iter_6_0, iter_6_1 in ipairs(var_6_0) do
		arg_6_0:CancelRequest(iter_6_1)
	end
end

function var_0_0.GetInstRequest(arg_7_0, arg_7_1)
	return arg_7_0._instRequestDic[arg_7_1]
end

function var_0_0.GetRequest(arg_8_0, arg_8_1, ...)
	local var_8_0 = arg_8_1.New(...)

	arg_8_0:StartRequest(var_8_0)

	return var_8_0
end

function var_0_0.GetAsset(arg_9_0, ...)
	return arg_9_0:GetRequest(RequestPackage, ...)
end

function var_0_0.GetPrefab(arg_10_0, ...)
	return arg_10_0:GetRequest(GetPrefabRequestPackage, ...)
end

function var_0_0.GetSpine(arg_11_0, ...)
	return arg_11_0:GetRequest(GetSpineRequestPackage, ...)
end

function var_0_0.GetSpineChar(arg_12_0, ...)
	return arg_12_0:GetRequest(GetSpineCharRequestPackage, ...)
end

function var_0_0.GetPainting(arg_13_0, ...)
	return arg_13_0:GetRequest(GetPaintingRequestPackage, ...)
end

function var_0_0.GetSpinePainting(arg_14_0, ...)
	return arg_14_0:GetRequest(GetSpinePaintingRequestPackage, ...)
end

function var_0_0.GetLive2D(arg_15_0, ...)
	return arg_15_0:GetRequest(GetLive2DRequestPackage, ...)
end

function var_0_0.GetPaintingPrefab(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	local var_16_0 = arg_16_1[1]

	arg_16_0:RemoveInst(var_16_0)

	local var_16_1 = arg_16_0:GetRequest(GetPaintingPrefabRequestPackage, arg_16_1, arg_16_2, arg_16_3)

	arg_16_0:RegisterInst(var_16_0, var_16_1)

	return var_16_1
end

function var_0_0.GetImageSprite(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5)
	arg_17_0:RemoveInst(arg_17_3)

	local var_17_0 = arg_17_3:GetComponent(typeof(Image))

	var_17_0.enabled = false

	local var_17_1 = arg_17_0:GetAsset(arg_17_1, arg_17_2, typeof(Sprite), true, function(arg_18_0)
		if IsNil(var_17_0) then
			return
		end

		var_17_0.enabled = true
		var_17_0.sprite = arg_18_0

		if arg_17_4 then
			var_17_0:SetNativeSize()
		end
	end)

	arg_17_0:RegisterInst(arg_17_3, var_17_1)

	return var_17_1
end

function var_0_0.GetLoveLetterMedal(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	arg_19_0:RemoveInst(arg_19_1)

	local var_19_0 = {}
	local var_19_1
	local var_19_2

	parallelAsync({
		function(arg_20_0)
			var_19_0.prefab = arg_19_0:GetPrefab(arg_19_2:GetPrefabName(), "", true, function(arg_21_0)
				var_19_1 = tf(arg_21_0)

				setParent(var_19_1, arg_19_1)
				SetComponentEnabled(var_19_1:Find("mask/icon"), typeof(Image), false)
				arg_20_0()
			end)
		end,
		function(arg_22_0)
			local var_22_0 = arg_19_2:GetPainting()

			var_19_0.sprite = arg_19_0:GetAsset("SquareIcon/" .. var_22_0, "", typeof(Sprite), true, function(arg_23_0)
				var_19_2 = arg_23_0

				arg_22_0()
			end)
		end
	}, function()
		setImageSprite(var_19_1:Find("mask/icon"), var_19_2, false)
		SetComponentEnabled(var_19_1:Find("mask/icon"), typeof(Image), true)
		setText(var_19_1:Find("front/mark/Text"), arg_19_2:GetDisplayLevelMark())
		setActive(var_19_1:Find("pick_up"), arg_19_3 and arg_19_3.showPickUp)
		setActive(var_19_1:Find("front/mark"), true)

		if arg_19_3 and arg_19_3.hideMark then
			setActive(var_19_1:Find("front/mark"), false)
		end

		if arg_19_3 and arg_19_3.position then
			local var_24_0 = arg_19_3.position

			var_19_1.localPosition = Vector3(var_24_0.x or var_19_1.localPosition.x, var_24_0.y or var_19_1.localPosition.y, var_24_0.z or var_19_1.localPosition.z)
		end
	end)
	arg_19_0:RegisterInst(arg_19_1, var_19_0.prefab, var_19_0.sprite)

	return var_19_0.prefab, var_19_0.sprite
end

function var_0_0.StoreBundle(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0 = StoreBundleRequestPackage.New(arg_25_1, arg_25_2)

	arg_25_0:StartRequest(var_25_0)

	return var_25_0
end

function var_0_0.ClearRequests(arg_26_0)
	for iter_26_0, iter_26_1 in pairs(arg_26_0._loadingRequest) do
		if iter_26_1 then
			arg_26_0:CancelRequest(iter_26_0)
		end
	end

	arg_26_0._loadingRequest = {}
end

function var_0_0.Clear(arg_27_0)
	arg_27_0:ClearRequests()

	arg_27_0._loadingRequest = nil
end

return var_0_0
