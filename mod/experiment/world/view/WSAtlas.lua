local var_0_0 = class("WSAtlas", import("...BaseEntity"))

var_0_0.Fields = {
	transform = "userdata",
	atlas = "table",
	tfMapSelect = "userdata",
	tfCamera = "userdata",
	defaultSprite = "userdata",
	tfEntity = "userdata",
	cmPointer = "userdata",
	staticEntranceDic = "table",
	onClickColor = "function",
	tfSpriteScene = "userdata",
	addSprite = "userdata",
	tfMapScene = "userdata",
	tfActiveMark = "userdata",
	selectEntrance = "table"
}
var_0_0.Listeners = {
	onUpdateActiveEntrance = "OnUpdateActiveEntrance",
	onUpdatePressingAward = "OnUpdatePressingAward",
	onUpdateProgress = "OnUpdateProgress"
}
var_0_0.spriteBaseSize = Vector2(2048, 1347)

function var_0_0.Setup(arg_1_0)
	pg.DelegateInfo.New(arg_1_0)
	arg_1_0:Init()
end

function var_0_0.Dispose(arg_2_0)
	pg.DelegateInfo.Dispose(arg_2_0)
	arg_2_0:RemoveAtlasListener()
	arg_2_0:UpdateStaticMark()
	arg_2_0:ActiveSelect(arg_2_0.selectEntrance, false)

	if arg_2_0.tfActiveMark then
		arg_2_0:DestroyActiveMark()
	end

	eachChild(arg_2_0.tfMapScene:Find("lock_layer"), function(arg_3_0)
		arg_2_0:RemoveExtraMarkPrefab(arg_3_0)
	end)
	arg_2_0:ReturnScene()
	arg_2_0:Clear()
end

function var_0_0.Init(arg_4_0)
	arg_4_0.staticEntranceDic = {}
end

function var_0_0.UpdateAtlas(arg_5_0, arg_5_1)
	if arg_5_0.atlas ~= arg_5_1 then
		arg_5_0:RemoveAtlasListener()

		arg_5_0.atlas = arg_5_1

		arg_5_0:AddAtlasListener()
		arg_5_0:UpdateModelMask()
		arg_5_0:OnUpdateActiveEntrance(nil, nil, arg_5_0.atlas:GetActiveEntrance())
		arg_5_0:OnUpdatePressingAward()
	end
end

function var_0_0.AddAtlasListener(arg_6_0)
	if arg_6_0.atlas then
		arg_6_0.atlas:AddListener(WorldAtlas.EventUpdateProgress, arg_6_0.onUpdateProgress)
		arg_6_0.atlas:AddListener(WorldAtlas.EventUpdateActiveEntrance, arg_6_0.onUpdateActiveEntrance)
		arg_6_0.atlas:AddListener(WorldAtlas.EventAddPressingEntrance, arg_6_0.onUpdatePressingAward)
	end
end

function var_0_0.RemoveAtlasListener(arg_7_0)
	if arg_7_0.atlas then
		arg_7_0.atlas:RemoveListener(WorldAtlas.EventUpdateProgress, arg_7_0.onUpdateProgress)
		arg_7_0.atlas:RemoveListener(WorldAtlas.EventUpdateActiveEntrance, arg_7_0.onUpdateActiveEntrance)
		arg_7_0.atlas:RemoveListener(WorldAtlas.EventAddPressingEntrance, arg_7_0.onUpdatePressingAward)
	end
end

function var_0_0.LoadScene(arg_8_0, arg_8_1)
	assert(false, "overwrite by subclass")
end

function var_0_0.ReturnScene(arg_9_0)
	assert(false, "overwrite by subclass")
end

function var_0_0.ShowOrHide(arg_10_0, arg_10_1)
	setActive(arg_10_0.transform, arg_10_1)
end

function var_0_0.GetMapScreenPos(arg_11_0, arg_11_1)
	return arg_11_0.cmPointer:GetMapScreenPos(arg_11_1)
end

function var_0_0.UpdateSelect(arg_12_0, arg_12_1)
	arg_12_0:ActiveSelect(arg_12_0.selectEntrance, false)
	arg_12_0:ActiveSelect(arg_12_1, true)
end

function var_0_0.ActiveSelect(arg_13_0, arg_13_1, arg_13_2)
	arg_13_0.selectEntrance = arg_13_2 and arg_13_1 or nil

	if not arg_13_1 or arg_13_0.staticEntranceDic[arg_13_1.id] then
		return
	end

	if arg_13_1:HasPort() then
		-- block empty
	else
		setActive(arg_13_0.tfMapSelect:Find("A" .. arg_13_1:GetColormaskUniqueID() .. "_2"), arg_13_2)
	end
end

function var_0_0.ActiveStatic(arg_14_0, arg_14_1, arg_14_2)
	arg_14_0.staticEntranceDic[arg_14_1.id] = arg_14_2

	if arg_14_1 == arg_14_0.selectEntrance then
		return
	end

	if arg_14_1:HasPort() then
		-- block empty
	else
		local var_14_0 = arg_14_0.tfMapSelect:Find("A" .. arg_14_1:GetColormaskUniqueID() .. "_2")

		LeanTween.cancel(go(var_14_0))

		local var_14_1 = var_14_0:GetComponent("SpriteRenderer").color

		var_14_1.a = arg_14_2 and 0 or 1
		var_14_0:GetComponent("SpriteRenderer").color = var_14_1

		if arg_14_2 then
			setActive(var_14_0, true)
			LeanTween.alpha(go(var_14_0), 0.75, 1):setFrom(0):setLoopPingPong()
		else
			setActive(var_14_0, arg_14_0.selectEntrance == arg_14_1)
		end
	end
end

var_0_0.pressingMaskColor = Color.New(0.027450980392156862, 0.27450980392156865, 0.5490196078431373, 0.5019607843137255)
var_0_0.openMaskColor = Color.New(0, 0, 0, 0)
var_0_0.lockMaskColor = Color.New(0, 0, 0, 0.4)

function var_0_0.UpdateModelMask(arg_15_0)
	for iter_15_0, iter_15_1 in pairs(arg_15_0.atlas.entranceDic) do
		arg_15_0:UpdateEntranceMask(iter_15_1)
	end
end

function var_0_0.UpdateEntranceMask(arg_16_0, arg_16_1)
	if arg_16_1:HasPort() then
		-- block empty
	else
		local var_16_0 = arg_16_0.tfMapScene:Find("lock_layer/A" .. arg_16_1:GetColormaskUniqueID()):GetComponent("SpriteRenderer")

		if arg_16_1:IsPressing() then
			var_16_0.color = var_0_0.pressingMaskColor
			var_16_0.material = arg_16_0.addSprite
		elseif arg_16_0.atlas.transportDic[arg_16_1.id] and arg_16_1:IsOpen() then
			var_16_0.color = var_0_0.openMaskColor
			var_16_0.material = arg_16_0.defaultSprite
		else
			var_16_0.color = var_0_0.lockMaskColor
			var_16_0.material = arg_16_0.defaultSprite
		end
	end
end

function var_0_0.SetSairenMarkActive(arg_17_0, arg_17_1, arg_17_2)
	arg_17_0:DoUpdatExtraMark(arg_17_1, "dsj_srgr", arg_17_2, function(arg_18_0)
		if arg_17_2 then
			arg_18_0:GetComponent("SpriteRenderer").sprite = arg_17_1:GetComponent("SpriteRenderer").sprite
		end
	end)
end

function var_0_0.OnUpdateProgress(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	for iter_19_0 in pairs(arg_19_3) do
		local var_19_0 = arg_19_0.atlas:GetEntrance(iter_19_0)

		arg_19_0:UpdateEntranceMask(var_19_0)
	end

	arg_19_0:UpdateCenterEffectDisplay()
end

function var_0_0.BuildActiveMark(arg_20_0)
	arg_20_0.tfActiveMark = tf(GameObject.New())
	arg_20_0.tfActiveMark.gameObject.layer = Layer.UI
	arg_20_0.tfActiveMark.name = "active_mark"

	arg_20_0.tfActiveMark:SetParent(arg_20_0.tfSpriteScene, false)
	setActive(arg_20_0.tfActiveMark, false)
end

function var_0_0.DestroyActiveMark(arg_21_0)
	arg_21_0:RemoveExtraMarkPrefab(arg_21_0.tfActiveMark)
	Destroy(arg_21_0.tfActiveMark)
end

function var_0_0.LoadExtraMarkPrefab(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	arg_22_0:GetLoader():RegisterInst(arg_22_1, arg_22_0:GetLoader():GetPrefab("world/mark/" .. arg_22_2, "", true, function(arg_23_0)
		arg_23_0.name = arg_22_2

		tf(arg_23_0):SetParent(arg_22_1, false)
		setActive(arg_23_0, true)
		existCall(arg_22_3, tf(arg_23_0))
	end))
end

function var_0_0.RemoveExtraMarkPrefab(arg_24_0, arg_24_1)
	arg_24_0:GetLoader():RemoveInst(arg_24_1)
end

function var_0_0.DoUpdatExtraMark(arg_25_0, arg_25_1, arg_25_2, arg_25_3, arg_25_4)
	local var_25_0 = arg_25_1:Find(arg_25_2)

	if var_25_0 then
		setActive(var_25_0, arg_25_3)
		existCall(arg_25_4, var_25_0)
	elseif arg_25_3 then
		arg_25_0:LoadExtraMarkPrefab(arg_25_1, arg_25_2, arg_25_4)
	end
end

function var_0_0.OnUpdateActiveEntrance(arg_26_0, arg_26_1, arg_26_2, arg_26_3)
	if arg_26_3 then
		arg_26_0.tfActiveMark.localPosition = WorldConst.CalcModelPosition(arg_26_3, arg_26_0.spriteBaseSize)
	end

	setActive(arg_26_0.tfActiveMark, arg_26_3)
end

function var_0_0.UpdateStaticMark(arg_27_0, arg_27_1)
	for iter_27_0, iter_27_1 in pairs(arg_27_0.staticEntranceDic) do
		arg_27_0:ActiveStatic(arg_27_0.atlas:GetEntrance(iter_27_0), false)
	end

	for iter_27_2, iter_27_3 in pairs(arg_27_1 or {}) do
		if iter_27_3 then
			arg_27_0:ActiveStatic(arg_27_0.atlas:GetEntrance(iter_27_2), true)
		end
	end
end

function var_0_0.OnUpdatePressingAward(arg_28_0, arg_28_1, arg_28_2, arg_28_3)
	arg_28_3 = arg_28_3 or arg_28_0.atlas.transportDic

	for iter_28_0, iter_28_1 in pairs(arg_28_3) do
		if iter_28_1 then
			arg_28_0:UpdateEntranceMask(arg_28_0.atlas:GetEntrance(iter_28_0))
		end
	end
end

function var_0_0.UpdateCenterEffectDisplay(arg_29_0)
	local var_29_0 = nowWorld():CheckAreaUnlock(5)

	setActive(arg_29_0.tfEntity:Find("decolation_layer/DSJ_xuanwo"), not var_29_0)
	setActive(arg_29_0.tfEntity:Find("decolation_layer/DSJ_xuanwo_jianhua"), var_29_0)
end

return var_0_0
