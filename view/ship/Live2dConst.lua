local var_0_0 = class("Live2dConst")

var_0_0.l2d_bound_open = false
var_0_0.l2d_arm_32 = false
var_0_0.PAINTING_BGM_VOLUME = "painting_bgm_volume"

local var_0_1 = {}

local function var_0_2(arg_1_0)
	if arg_1_0 == 0 or arg_1_0 ~= arg_1_0 or arg_1_0 == math.huge or arg_1_0 == -math.huge then
		return arg_1_0
	end

	local var_1_0, var_1_1 = math.frexp(arg_1_0)
	local var_1_2 = math.floor(var_1_0 * 16777216 + 0.5) / 16777216

	return math.ldexp(var_1_2, var_1_1)
end

local function var_0_3(arg_2_0)
	return arg_2_0 >= 0 and math.floor(arg_2_0) or math.ceil(arg_2_0)
end

local function var_0_4(arg_3_0)
	local var_3_0 = var_0_1[arg_3_0]

	if var_3_0 == nil then
		var_3_0 = PlayerPrefs.GetFloat(arg_3_0)
		var_0_1[arg_3_0] = var_3_0
	end

	return var_3_0
end

local function var_0_5(arg_4_0)
	local var_4_0 = var_0_1[arg_4_0]

	if var_4_0 == nil then
		var_4_0 = PlayerPrefs.GetInt(arg_4_0)
		var_0_1[arg_4_0] = var_4_0
	end

	return var_4_0
end

local function var_0_6(arg_5_0, arg_5_1)
	PlayerPrefs.SetFloat(arg_5_0, arg_5_1)

	var_0_1[arg_5_0] = var_0_2(arg_5_1)
end

local function var_0_7(arg_6_0, arg_6_1)
	PlayerPrefs.SetInt(arg_6_0, arg_6_1)

	var_0_1[arg_6_0] = var_0_3(arg_6_1)
end

function var_0_0.ClearPrefsCache()
	var_0_1 = {}
end

function var_0_0.SaveL2dIdle(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = var_0_0.GetL2dIdleSaveName(arg_8_0, arg_8_1)

	var_0_7(var_8_0, arg_8_2)
end

function var_0_0.SaveL2dAction(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = var_0_0.GetL2dActionSaveName(arg_9_0, arg_9_1)

	var_0_7(var_9_0, arg_9_2)
end

function var_0_0.GetL2dIdleSaveName(arg_10_0, arg_10_1)
	return "l2d_" .. tostring(arg_10_0) .. "_" .. tostring(arg_10_1) .. "_idle_index"
end

function var_0_0.GetL2dActionSaveName(arg_11_0, arg_11_1)
	return "l2d_" .. tostring(arg_11_0) .. "_" .. tostring(arg_11_1) .. "_action_id"
end

function var_0_0.GetL2dSaveData(arg_12_0, arg_12_1)
	local var_12_0 = var_0_0.GetL2dIdleSaveName(arg_12_0, arg_12_1)
	local var_12_1 = var_0_0.GetL2dActionSaveName(arg_12_0, arg_12_1)

	return var_0_5(var_12_0), var_0_5(var_12_1)
end

function var_0_0.SaveDragData(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	local var_13_0 = var_0_0.GetDragSaveName(arg_13_0, arg_13_1, arg_13_2)

	var_0_6(var_13_0, arg_13_3)
end

function var_0_0.GetDragData(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = var_0_0.GetDragSaveName(arg_14_0, arg_14_1, arg_14_2)

	return var_0_4(var_14_0)
end

function var_0_0.GetDragSaveName(arg_15_0, arg_15_1, arg_15_2)
	return "l2d_drag_" .. tostring(arg_15_0) .. "_" .. tostring(arg_15_1) .. "_" .. tostring(arg_15_2) .. "_target"
end

function var_0_0.SetDragActionIndex(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	local var_16_0 = var_0_0.GetDragActionIndexName(arg_16_0, arg_16_1, arg_16_2)

	var_0_7(var_16_0, arg_16_3)
end

function var_0_0.GetDragActionIndex(arg_17_0, arg_17_1, arg_17_2)
	local var_17_0 = var_0_0.GetDragActionIndexName(arg_17_0, arg_17_1, arg_17_2)
	local var_17_1 = var_0_5(var_17_0)

	if not var_17_1 or var_17_1 <= 0 then
		var_17_1 = 1
	end

	return var_17_1
end

function var_0_0.GetDragActionIndexName(arg_18_0, arg_18_1, arg_18_2)
	return "l2d_drag_" .. tostring(arg_18_0) .. "_" .. tostring(arg_18_1) .. "_" .. tostring(arg_18_2) .. "_action_index"
end

var_0_0.RELATION_DRAG_X = "drag_x"
var_0_0.RELATION_DRAG_Y = "drag_y"
var_0_0.RELATION_DRAG_NAME_LIST = {
	var_0_0.RELATION_DRAG_X,
	var_0_0.RELATION_DRAG_Y
}

function var_0_0.SetRelationData(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	local var_19_0 = var_0_0.GetRelationName()
	local var_19_1 = string.gsub(var_19_0, "%$1", arg_19_0)
	local var_19_2 = string.gsub(var_19_1, "%$2", arg_19_1)
	local var_19_3 = string.gsub(var_19_2, "%$3", arg_19_2)

	for iter_19_0 = 1, #var_0_0.RELATION_DRAG_NAME_LIST do
		local var_19_4 = var_0_0.RELATION_DRAG_NAME_LIST[iter_19_0]
		local var_19_5 = var_19_3 .. var_19_4

		var_0_6(var_19_5, arg_19_3[var_19_4])
	end
end

function var_0_0.GetRelationData(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = var_0_0.GetRelationName()
	local var_20_1 = string.gsub(var_20_0, "%$1", arg_20_0)
	local var_20_2 = string.gsub(var_20_1, "%$2", arg_20_1)
	local var_20_3 = string.gsub(var_20_2, "%$3", arg_20_2)
	local var_20_4 = {}

	for iter_20_0 = 1, #var_0_0.RELATION_DRAG_NAME_LIST do
		local var_20_5 = var_0_0.RELATION_DRAG_NAME_LIST[iter_20_0]
		local var_20_6 = var_20_3 .. var_20_5

		var_20_4[var_20_5] = var_0_4(var_20_6)
	end

	return var_20_4
end

function var_0_0.GetRelationName(arg_21_0, arg_21_1, arg_21_2)
	return "l2d_relation_$1_$2_$3_"
end

function var_0_0.ClearLive2dSave(arg_22_0, arg_22_1)
	if not arg_22_0 or not arg_22_1 then
		warning("skinId 或 shipId 不能为空")

		return
	end

	if not pg.ship_skin_template[arg_22_0] then
		warning("找不到skinId" .. tostring(arg_22_0) .. " 清理失败")

		return
	end

	if ChangeSkinLink.L2D_PARAMETER_DIC[arg_22_1] then
		ChangeSkinLink.L2D_PARAMETER_DIC[arg_22_1] = {}
	end

	local var_22_0 = pg.ship_skin_template[arg_22_0].ship_l2d_id

	if var_22_0 and #var_22_0 > 0 then
		Live2dConst.SaveL2dIdle(arg_22_0, arg_22_1, 0)
		Live2dConst.SaveL2dAction(arg_22_0, arg_22_1, 0)

		for iter_22_0, iter_22_1 in ipairs(var_22_0) do
			local var_22_1 = pg.ship_l2d[iter_22_1]

			if var_22_1 then
				local var_22_2 = var_22_1.start_value or 0

				Live2dConst.SaveDragData(iter_22_1, arg_22_0, arg_22_1, var_22_2)
				Live2dConst.SetDragActionIndex(iter_22_1, arg_22_0, arg_22_1, 1)

				if var_22_1.relation_parameter and var_22_1.relation_parameter.list then
					local var_22_3 = var_0_0.GetRelationName()
					local var_22_4 = string.gsub(var_22_3, "%$1", iter_22_1)
					local var_22_5 = string.gsub(var_22_4, "%$2", arg_22_0)
					local var_22_6 = string.gsub(var_22_5, "%$3", arg_22_1)

					for iter_22_2 = 1, #var_0_0.RELATION_DRAG_NAME_LIST do
						local var_22_7 = var_0_0.RELATION_DRAG_NAME_LIST[iter_22_2]
						local var_22_8 = var_22_6 .. var_22_7

						var_0_6(var_22_8, 0)
					end
				end
			else
				warning(tostring(iter_22_1) .. "不存在，不清理该dragid")
			end
		end
	end

	pg.TipsMgr.GetInstance():ShowTips(i18n("live2d_reset_desc"))
end

function var_0_0.GetLive2DArm32MatchAble()
	if var_0_0.l2d_arm_32 then
		return true
	end

	if PermissionHelper.IsAndroid() then
		local var_23_0 = Application.dataPath:gsub("/base%.apk/assets$", ""):gsub("/assets$", ""):gsub("/[^/]+$", "/lib/") .. "arm"

		if System.IO.Directory.Exists(var_23_0) then
			return true
		else
			return false
		end
	else
		return false
	end
end

function var_0_0.ShowLive2DArm32Tips()
	pg.TipsMgr.GetInstance():ShowTips(i18n("l2d_32xbanned_warning"))
end

var_0_0.l2d_dirty_data = {}

function var_0_0.SetLive2dDirty(arg_25_0, arg_25_1)
	var_0_0.l2d_dirty_data[arg_25_0 .. "_" .. arg_25_1] = true
end

function var_0_0.GetLive2dDirty(arg_26_0, arg_26_1, arg_26_2)
	if var_0_0.l2d_dirty_data[arg_26_0 .. "_" .. arg_26_1] then
		if arg_26_2 then
			var_0_0.l2d_dirty_data[arg_26_0 .. "_" .. arg_26_1] = false
		end

		return true
	end

	return false
end

function var_0_0.SaveL2dBgmVolume(arg_27_0, arg_27_1)
	if arg_27_0 and arg_27_1 then
		arg_27_1 = arg_27_1 > 1 and 1 or arg_27_1 < 0 and 0 or arg_27_1

		local var_27_0 = ShipSkin.IsChangeSkin(arg_27_0) and ShipSkin.GetChangeSkinNextId(arg_27_0) or nil

		if var_27_0 then
			var_0_6(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. var_27_0, arg_27_1)
		end

		var_0_6(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. arg_27_0, arg_27_1)
	end
end

function var_0_0.GetPaintingBgmVolume(arg_28_0)
	local var_28_0 = 1
	local var_28_1 = var_0_4(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. arg_28_0)

	if var_28_1 ~= nil then
		var_28_0 = var_28_1
	end

	var_28_0 = var_28_0 > 1 and 1 or var_28_0 < 0 and 0 or var_28_0

	return var_28_0
end

return var_0_0
