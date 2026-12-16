ys = ys or {}

local var_0_0 = ys
local var_0_1 = var_0_0.Battle.BattleConfig

var_0_0.Battle.BattleSkillFloatSpecialView = class("BattleSkillFloatSpecialView")
var_0_0.Battle.BattleSkillFloatSpecialView.__name = "BattleSkillFloatSpecialView"

local var_0_2 = var_0_0.Battle.BattleSkillFloatSpecialView

function var_0_2.Ctor(arg_1_0, arg_1_1)
	arg_1_0._go = arg_1_1
	arg_1_0._tf = tf(arg_1_1)

	arg_1_0:init()
end

function var_0_2.init(arg_2_0)
	arg_2_0._skillList = {}

	local function var_2_0(arg_3_0)
		arg_2_0._skillList[arg_3_0] = {}

		for iter_3_0 = 1, 3 do
			local var_3_0 = arg_2_0._tf:Find("skill_" .. iter_3_0 * arg_3_0)

			table.insert(arg_2_0._skillList[arg_3_0], {
				idle = true,
				tf = var_3_0
			})
		end
	end

	var_2_0(var_0_1.FRIENDLY_CODE)
	var_2_0(var_0_1.FOE_CODE)
end

function var_0_2.DoSkillFloat(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0._skillList[arg_4_2]

	assert(var_4_0, "Invalid IFF for BattleSkillFloatSpecial: " .. tostring(arg_4_2))

	local var_4_1

	for iter_4_0 = 1, 3 do
		if var_4_0[iter_4_0].idle then
			var_4_1 = var_4_0[iter_4_0]

			break
		end
	end

	if not var_4_1 then
		return
	end

	var_4_1.idle = false

	local var_4_2 = var_0_0.Battle.BattleResourceManager.GetInstance()
	local var_4_3 = var_4_2:InstSkillFloatSpecialUI(arg_4_1)
	local var_4_4 = tf(var_4_3):Find("anima")

	assert(var_4_4, "BattleSkillFloatSpecial prefab is missing anima: " .. arg_4_1)
	setParent(var_4_3, var_4_1.tf, false)

	var_4_3.transform.localPosition = Vector3.zero

	local var_4_5 = arg_4_2 < 0 and -1 or 1
	local var_4_6 = var_4_3.transform.localScale

	var_4_3.transform.localScale = Vector3(var_4_5, var_4_6.y, var_4_6.z)

	local var_4_7 = var_4_4.localScale

	var_4_4.localScale = Vector3(var_4_5, var_4_7.y, var_4_7.z)

	local var_4_8 = var_4_4:GetComponent(typeof(DftAniEvent))

	assert(var_4_8, "BattleSkillFloatSpecial anima is missing DftAniEvent: " .. arg_4_1)
	var_4_8:SetEndEvent(function()
		var_4_1.idle = true

		var_4_2:DestroyOb(var_4_3)
	end)
end

function var_0_2.Dispose(arg_6_0)
	arg_6_0._skillList = nil
	arg_6_0._tf = nil
	arg_6_0._go = nil
end
