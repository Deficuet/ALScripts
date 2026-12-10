local var_0_0 = class("WSMapOut", import("...BaseEntity"))

var_0_0.Fields = {
	map = "table",
	transform = "userdata",
	emotion = "string",
	gid = "number",
	emotionTFs = "table",
	fleet = "table",
	requestDic = "table"
}
var_0_0.Listeners = {
	onUpdateSelectedFleet = "OnUpdateSelectedFleet",
	onUpdateFleetEmotion = "OnUpdateFleetEmotion"
}

function var_0_0.Build(arg_1_0)
	return
end

function var_0_0.Setup(arg_2_0)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0.emotionTFs = {}
	arg_2_0.requestDic = {}
end

function var_0_0.Dispose(arg_3_0)
	arg_3_0:RemoveFleetListener(arg_3_0.fleet)
	arg_3_0:RemoveMapListener()

	for iter_3_0, iter_3_1 in pairs(arg_3_0.requestDic) do
		arg_3_0:GetLoader():CancelRequest(iter_3_1)
	end

	arg_3_0.requestDic = nil

	pg.DelegateInfo.Dispose(arg_3_0)
	arg_3_0:Clear()
end

function var_0_0.UpdateMap(arg_4_0, arg_4_1)
	if arg_4_0.map ~= arg_4_1 or arg_4_0.gid ~= arg_4_1.gid then
		arg_4_0:RemoveMapListener()

		arg_4_0.map = arg_4_1
		arg_4_0.gid = arg_4_1.gid

		arg_4_0:AddMapListener()
		arg_4_0:OnUpdateSelectedFleet()
	end
end

function var_0_0.AddMapListener(arg_5_0)
	if arg_5_0.map then
		arg_5_0.map:AddListener(WorldMap.EventUpdateFIndex, arg_5_0.onUpdateSelectedFleet)
	end
end

function var_0_0.RemoveMapListener(arg_6_0)
	if arg_6_0.map then
		arg_6_0.map:RemoveListener(WorldMap.EventUpdateFIndex, arg_6_0.onUpdateSelectedFleet)
	end
end

function var_0_0.AddFleetListener(arg_7_0, arg_7_1)
	if arg_7_1 then
		arg_7_1:AddListener(WorldMapFleet.EventUpdateLocation, arg_7_0.onUpdateFleetEmotion)
	end
end

function var_0_0.RemoveFleetListener(arg_8_0, arg_8_1)
	if arg_8_1 then
		arg_8_1:RemoveListener(WorldMapFleet.EventUpdateLocation, arg_8_0.onUpdateFleetEmotion)
	end
end

function var_0_0.OnUpdateSelectedFleet(arg_9_0)
	local var_9_0 = arg_9_0.map:GetFleet()

	if arg_9_0.fleet ~= var_9_0 then
		arg_9_0:RemoveFleetListener(arg_9_0.fleet)

		arg_9_0.fleet = var_9_0

		arg_9_0:AddFleetListener(arg_9_0.fleet)
	end

	arg_9_0:OnUpdateFleetEmotion()
end

function var_0_0.OnUpdateFleetEmotion(arg_10_0)
	if not arg_10_0.map.active then
		return
	end

	local var_10_0 = arg_10_0.map:GetCell(arg_10_0.fleet.row, arg_10_0.fleet.column):GetEmotion()
	local var_10_1

	if arg_10_0.emotion ~= var_10_0 then
		local var_10_2 = {}

		if arg_10_0.emotion and arg_10_0.emotionTFs[arg_10_0.emotion] then
			setActive(arg_10_0.emotionTFs[arg_10_0.emotion], false)
		end

		arg_10_0.emotion = var_10_0

		if var_10_0 then
			if arg_10_0.emotionTFs[var_10_0] then
				setActive(arg_10_0.emotionTFs[arg_10_0.emotion], true)
			else
				if arg_10_0.requestDic[var_10_0] then
					arg_10_0:GetLoader():CancelRequest(arg_10_0.requestDic[var_10_0])

					arg_10_0.requestDic[var_10_0] = nil
				end

				arg_10_0.requestDic[var_10_0] = arg_10_0:GetLoader():GetPrefab("ui/" .. var_10_0, "", true, function(arg_11_0)
					setParent(arg_11_0, arg_10_0.transform)
					setActive(arg_11_0, true)

					arg_10_0.emotionTFs[var_10_0] = tf(arg_11_0)
				end)
			end
		end
	end
end

return var_0_0
