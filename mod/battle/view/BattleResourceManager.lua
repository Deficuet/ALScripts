ys = ys or {}

local var_0_0 = ys
local var_0_1 = var_0_0.Battle.BattleDataFunction
local var_0_2 = var_0_0.Battle.BattleConst
local var_0_3 = var_0_0.Battle.BattleConfig
local var_0_4 = singletonClass("BattleResourceManager")

var_0_0.Battle.BattleResourceManager = var_0_4
var_0_4.__name = "BattleResourceManager"

function var_0_4.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_4.Ctor(arg_2_0)
	arg_2_0.rotateScriptMap = setmetatable({}, {
		__mode = "kv"
	})
end

function var_0_4.Init(arg_3_0)
	arg_3_0._preloadList = {}
	arg_3_0._resCacheList = {}
	arg_3_0._allPool = {}
	arg_3_0._ob2Pool = {}

	local var_3_0 = GameObject()

	var_3_0:SetActive(false)

	var_3_0.name = "PoolRoot"
	var_3_0.transform.position = Vector3(-10000, -10000, 0)
	arg_3_0._poolRoot = var_3_0
	arg_3_0._bulletContainer = GameObject("BulletContainer")
	arg_3_0._battleCVList = {}
end

function var_0_4.Clear(arg_4_0)
	for iter_4_0, iter_4_1 in pairs(arg_4_0._allPool) do
		iter_4_1:Dispose()
	end

	for iter_4_2, iter_4_3 in pairs(arg_4_0._resCacheList) do
		if string.find(iter_4_2, "Char/") then
			var_0_4.ClearCharRes(iter_4_2, iter_4_3)
		elseif string.find(iter_4_2, "painting/") then
			var_0_4.ClearPaintingRes(iter_4_2, iter_4_3)
		else
			PoolUtil.Destroy(iter_4_3)
		end
	end

	arg_4_0._resCacheList = {}
	arg_4_0._ob2Pool = {}
	arg_4_0._allPool = {}

	Object.Destroy(arg_4_0._poolRoot)

	arg_4_0._poolRoot = nil

	Object.Destroy(arg_4_0._bulletContainer)

	arg_4_0._bulletContainer = nil
	arg_4_0.rotateScriptMap = setmetatable({}, {
		__mode = "kv"
	})

	for iter_4_4, iter_4_5 in pairs(arg_4_0._battleCVList) do
		pg.CriMgr.UnloadCVBank(iter_4_5)
	end

	arg_4_0._battleCVList = {}

	var_0_0.Battle.BattleDataFunction.ClearConvertedBarrage()
end

function var_0_4.GetBulletPath(arg_5_0)
	return "Item/" .. arg_5_0
end

function var_0_4.GetOrbitPath(arg_6_0)
	return "orbit/" .. arg_6_0
end

function var_0_4.GetCharacterPath(arg_7_0)
	return "Char/" .. arg_7_0
end

function var_0_4.GetCharacterGoPath(arg_8_0)
	return "chargo/" .. arg_8_0
end

function var_0_4.GetAircraftIconPath(arg_9_0)
	return "AircraftIcon/" .. arg_9_0
end

function var_0_4.GetFXPath(arg_10_0)
	return "Effect/" .. arg_10_0
end

function var_0_4.GetPaintingPath(arg_11_0)
	return "painting/" .. arg_11_0
end

function var_0_4.GetHrzIcon(arg_12_0)
	return "herohrzicon/" .. arg_12_0
end

function var_0_4.GetSquareIcon(arg_13_0)
	return "squareicon/" .. arg_13_0
end

function var_0_4.GetQIcon(arg_14_0)
	return "qicon/" .. arg_14_0
end

function var_0_4.GetCommanderHrzIconPath(arg_15_0)
	return "commanderhrz/" .. arg_15_0
end

function var_0_4.GetCommanderIconPath(arg_16_0)
	return "commandericon/" .. arg_16_0
end

function var_0_4.GetShipTypeIconPath(arg_17_0)
	return "shiptype/" .. arg_17_0
end

function var_0_4.GetMapPath(arg_18_0)
	return "Map/" .. arg_18_0
end

function var_0_4.GetUIPath(arg_19_0)
	return "UI/" .. arg_19_0
end

function var_0_4.GetResName(arg_20_0)
	local var_20_0 = arg_20_0
	local var_20_1 = string.find(var_20_0, "%/")

	while var_20_1 do
		var_20_0 = string.sub(var_20_0, var_20_1 + 1)
		var_20_1 = string.find(var_20_0, "%/")
	end

	return var_20_0
end

function var_0_4.ClearCharRes(arg_21_0, arg_21_1)
	local var_21_0 = var_0_4.GetResName(arg_21_0)
	local var_21_1 = arg_21_1:GetComponent("SkeletonRenderer").skeletonDataAsset

	PoolUtil.Destroy(arg_21_1)
end

function var_0_4.ClearPaintingRes(arg_22_0, arg_22_1)
	local var_22_0 = var_0_4.GetResName(arg_22_0)

	var_0_4.GetLoader(nil):RemoveInst(arg_22_1)
end

function var_0_4.DestroyOb(arg_23_0, arg_23_1)
	if arg_23_1 == nil or IsNil(arg_23_1) then
		return
	end

	local var_23_0 = arg_23_0._ob2Pool[arg_23_1]

	arg_23_0._ob2Pool[arg_23_1] = nil

	if var_23_0 then
		var_23_0:Recycle(arg_23_1)
	else
		PoolUtil.Destroy(arg_23_1)
	end
end

function var_0_4.popPool(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = arg_24_1:GetObject()

	if not arg_24_2 then
		var_24_0.transform.parent = nil
	end

	arg_24_0._ob2Pool[var_24_0] = arg_24_1

	return var_24_0
end

function var_0_4.InstCharacter(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0 = arg_25_0.GetCharacterPath(arg_25_1)
	local var_25_1 = arg_25_0._allPool[var_25_0]

	if var_25_1 then
		local var_25_2 = arg_25_0:popPool(var_25_1)

		arg_25_2(var_25_2)
	elseif arg_25_0._resCacheList[var_25_0] ~= nil then
		arg_25_0:InitPool(var_25_0, arg_25_0._resCacheList[var_25_0])

		var_25_1 = arg_25_0._allPool[var_25_0]

		local var_25_3 = arg_25_0:popPool(var_25_1)

		arg_25_2(var_25_3)
	else
		arg_25_0:LoadSpineAsset(arg_25_1, function(arg_26_0)
			if not arg_25_0._poolRoot then
				var_0_4.ClearCharRes(var_25_0, arg_26_0)

				return
			end

			assert(arg_26_0, "角色资源加载失败：" .. arg_25_1)

			local var_26_0 = SpineAnim.AnimChar(arg_25_1, arg_26_0)

			var_26_0:SetActive(false)
			arg_25_0:InitPool(var_25_0, var_26_0)

			var_25_1 = arg_25_0._allPool[var_25_0]

			local var_26_1 = arg_25_0:popPool(var_25_1)

			arg_25_2(var_26_1)
		end)
	end
end

function var_0_4.LoadSpineAsset(arg_27_0, arg_27_1, arg_27_2)
	local var_27_0 = arg_27_0.GetCharacterPath(arg_27_1)

	LoadAnyAsync(var_27_0, "", nil, arg_27_2)
end

function var_0_4.InstAirCharacter(arg_28_0, arg_28_1, arg_28_2)
	local var_28_0 = arg_28_0.GetCharacterGoPath(arg_28_1)
	local var_28_1 = arg_28_0._allPool[var_28_0]

	if var_28_1 then
		local var_28_2 = arg_28_0:popPool(var_28_1)

		arg_28_2(var_28_2)
	elseif arg_28_0._resCacheList[var_28_0] ~= nil then
		arg_28_0:InitPool(var_28_0, arg_28_0._resCacheList[var_28_0])

		var_28_1 = arg_28_0._allPool[var_28_0]

		local var_28_3 = arg_28_0:popPool(var_28_1)

		arg_28_2(var_28_3)
	else
		LoadAnyAsync(var_28_0, "", nil, function(arg_29_0)
			if not arg_28_0._poolRoot then
				PoolUtil.Destroy(arg_29_0)

				return
			else
				assert(arg_29_0, "飞机资源加载失败：" .. arg_28_1)
				arg_28_0:InitPool(var_28_0, arg_29_0)

				var_28_1 = arg_28_0._allPool[var_28_0]

				local var_29_0 = arg_28_0:popPool(var_28_1)

				arg_28_2(var_29_0)
			end
		end)
	end
end

function var_0_4.InstBullet(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = arg_30_0.GetBulletPath(arg_30_1)
	local var_30_1 = arg_30_0._allPool[var_30_0]

	if var_30_1 then
		local var_30_2 = arg_30_0:popPool(var_30_1, true)

		if string.find(arg_30_1, "_trail") then
			local var_30_3 = var_30_2:GetComponentInChildren(typeof(UnityEngine.TrailRenderer))

			if var_30_3 then
				var_30_3:Clear()
			end
		end

		arg_30_2(var_30_2)

		return true
	elseif arg_30_0._resCacheList[var_30_0] ~= nil then
		arg_30_0:InitPool(var_30_0, arg_30_0._resCacheList[var_30_0])

		var_30_1 = arg_30_0._allPool[var_30_0]

		local var_30_4 = arg_30_0:popPool(var_30_1, true)

		if string.find(arg_30_1, "_trail") then
			local var_30_5 = var_30_4:GetComponentInChildren(typeof(UnityEngine.TrailRenderer))

			if var_30_5 then
				var_30_5:Clear()
			end
		end

		arg_30_2(var_30_4)

		return true
	else
		LoadAnyAsync(var_30_0, "", nil, function(arg_31_0)
			if not arg_30_0._poolRoot then
				PoolUtil.Destroy(arg_31_0)

				return
			else
				assert(arg_31_0, "子弹资源加载失败：" .. arg_30_1)
				arg_30_0:InitPool(var_30_0, arg_31_0)

				var_30_1 = arg_30_0._allPool[var_30_0]

				local var_31_0 = arg_30_0:popPool(var_30_1, true)

				arg_30_2(var_31_0)
			end
		end)

		return false
	end
end

function var_0_4.InstFX(arg_32_0, arg_32_1, arg_32_2)
	local var_32_0 = arg_32_0.GetFXPath(arg_32_1)
	local var_32_1
	local var_32_2 = arg_32_0._allPool[var_32_0]

	if var_32_2 then
		var_32_1 = arg_32_0:popPool(var_32_2, arg_32_2)
	elseif arg_32_0._resCacheList[var_32_0] ~= nil then
		arg_32_0:InitPool(var_32_0, arg_32_0._resCacheList[var_32_0])

		local var_32_3 = arg_32_0._allPool[var_32_0]

		var_32_1 = arg_32_0:popPool(var_32_3, arg_32_2)
	else
		LoadAnyAsync(var_32_0, "", nil, function(arg_33_0)
			if not arg_32_0._poolRoot then
				PoolUtil.Destroy(arg_33_0)

				return
			else
				assert(arg_33_0, "特效资源加载失败：" .. arg_32_1)
				arg_32_0:InitPool(var_32_0, arg_33_0)
			end
		end)

		var_32_1 = GameObject(arg_32_1 .. "临时假obj")

		var_32_1:SetActive(false)

		arg_32_0._resCacheList[var_32_0] = var_32_1
	end

	local var_32_4 = tf(var_32_1):Find("bullet")

	if var_32_4 and var_32_4:GetComponent(typeof(SpineAnim)) then
		local var_32_5 = var_32_4:GetComponent(typeof(SpineAnim))
		local var_32_6 = var_32_4:GetComponent("SkeletonRenderer")
		local var_32_7 = "normal"

		if var_32_6 then
			var_32_7 = SpineAnimUtil.GetCharAnimDirect(var_32_6, math.sign(var_32_4.localScale.x), "normal")
		end

		var_32_5:SetAction(var_32_7, 0, false)
	end

	return var_32_1
end

function var_0_4.InstOrbit(arg_34_0, arg_34_1)
	local var_34_0 = arg_34_0.GetOrbitPath(arg_34_1)
	local var_34_1
	local var_34_2 = arg_34_0._allPool[var_34_0]

	if var_34_2 then
		var_34_1 = arg_34_0:popPool(var_34_2)
	elseif arg_34_0._resCacheList[var_34_0] ~= nil then
		arg_34_0:InitPool(var_34_0, arg_34_0._resCacheList[var_34_0])

		local var_34_3 = arg_34_0._allPool[var_34_0]

		var_34_1 = arg_34_0:popPool(var_34_3)
	else
		LoadAnyAsync(var_34_0, "", nil, function(arg_35_0)
			if not arg_34_0._poolRoot then
				PoolUtil.Destroy(arg_35_0)

				return
			else
				assert(arg_35_0, "特效资源加载失败：" .. arg_34_1)
				arg_34_0:InitPool(var_34_0, arg_35_0)
			end
		end)

		var_34_1 = GameObject(arg_34_1 .. "临时假obj")

		var_34_1:SetActive(false)

		arg_34_0._resCacheList[var_34_0] = var_34_1
	end

	return var_34_1
end

function var_0_4.InstSkillPaintingUI(arg_36_0)
	local var_36_0 = arg_36_0._allPool["UI/SkillPainting"]
	local var_36_1 = var_36_0:GetObject()

	arg_36_0._ob2Pool[var_36_1] = var_36_0

	return var_36_1
end

function var_0_4.InstSkillPaintingDALUI(arg_37_0)
	local var_37_0 = arg_37_0._allPool["UI/SkillPaintingDAL"]
	local var_37_1 = var_37_0:GetObject()

	arg_37_0._ob2Pool[var_37_1] = var_37_0

	return var_37_1
end

function var_0_4.InstBossWarningUI(arg_38_0)
	local var_38_0 = arg_38_0._allPool["UI/MonsterAppearUI"]
	local var_38_1 = var_38_0:GetObject()

	arg_38_0._ob2Pool[var_38_1] = var_38_0

	return var_38_1
end

function var_0_4.InstGridmanSkillUI(arg_39_0)
	local var_39_0 = arg_39_0._allPool["UI/combatgridmanskillfloat"]
	local var_39_1 = var_39_0:GetObject()

	arg_39_0._ob2Pool[var_39_1] = var_39_0

	return var_39_1
end

function var_0_4.InstSkillFloatSpecialUI(arg_40_0, arg_40_1)
	local var_40_0 = var_0_4.GetUIPath(arg_40_1)
	local var_40_1 = arg_40_0._allPool[var_40_0]

	if not var_40_1 then
		local var_40_2 = arg_40_0._resCacheList[var_40_0]

		assert(var_40_2, "特殊技能弹条资源未预加载：" .. var_40_0)

		var_40_1 = pg.Pool.New(arg_40_0._poolRoot.transform, var_40_2, 1, 20, false, false):InitSize()
		arg_40_0._allPool[var_40_0] = var_40_1
	end

	local var_40_3 = var_40_1:GetObject()

	arg_40_0._ob2Pool[var_40_3] = var_40_1

	return var_40_3
end

function var_0_4.InstReisalinAPUI(arg_41_0)
	local var_41_0 = arg_41_0._allPool["UI/combatreisalinapui"]
	local var_41_1 = var_41_0:GetObject()

	arg_41_0._ob2Pool[var_41_1] = var_41_0

	return var_41_1
end

function var_0_4.InstYumiaManaUI(arg_42_0)
	local var_42_0 = arg_42_0._allPool["UI/combatyumiamanaui"]
	local var_42_1 = var_42_0:GetObject()

	arg_42_0._ob2Pool[var_42_1] = var_42_0

	return var_42_1
end

function var_0_4.InstPainting(arg_43_0, arg_43_1)
	local var_43_0 = arg_43_0.GetPaintingPath(arg_43_1)
	local var_43_1
	local var_43_2 = arg_43_0._allPool[var_43_0]

	if var_43_2 then
		var_43_1 = var_43_2:GetObject()
		arg_43_0._ob2Pool[var_43_1] = var_43_2
	elseif arg_43_0._resCacheList[var_43_0] ~= nil then
		var_43_1 = Object.Instantiate(arg_43_0._resCacheList[var_43_0])

		var_43_1:SetActive(true)
	end

	return var_43_1
end

function var_0_4.InstMap(arg_44_0, arg_44_1)
	local var_44_0 = arg_44_0.GetMapPath(arg_44_1)
	local var_44_1
	local var_44_2 = arg_44_0._allPool[var_44_0]

	if var_44_2 then
		var_44_1 = var_44_2:GetObject()
		arg_44_0._ob2Pool[var_44_1] = var_44_2
	elseif arg_44_0._resCacheList[var_44_0] ~= nil then
		var_44_1 = Object.Instantiate(arg_44_0._resCacheList[var_44_0])
	else
		assert(false, "地图资源没有预加载：" .. arg_44_1)
	end

	var_44_1:SetActive(true)

	return var_44_1
end

function var_0_4.InstCardPuzzleCard(arg_45_0)
	local var_45_0 = arg_45_0._allPool["UI/CardTowerCardCombat"]
	local var_45_1 = var_45_0:GetObject()

	arg_45_0._ob2Pool[var_45_1] = var_45_0

	return var_45_1
end

function var_0_4.GetCharacterIcon(arg_46_0, arg_46_1)
	return arg_46_0._resCacheList[var_0_4.GetHrzIcon(arg_46_1)]
end

function var_0_4.GetCharacterSquareIcon(arg_47_0, arg_47_1)
	return arg_47_0._resCacheList[var_0_4.GetSquareIcon(arg_47_1)]
end

function var_0_4.GetCharacterQIcon(arg_48_0, arg_48_1)
	return arg_48_0._resCacheList[var_0_4.GetQIcon(arg_48_1)]
end

function var_0_4.GetAircraftIcon(arg_49_0, arg_49_1)
	return arg_49_0._resCacheList[var_0_4.GetAircraftIconPath(arg_49_1)]
end

function var_0_4.GetShipTypeIcon(arg_50_0, arg_50_1)
	return arg_50_0._resCacheList[var_0_4.GetShipTypeIconPath(arg_50_1)]
end

function var_0_4.GetCommanderHrzIcon(arg_51_0, arg_51_1)
	return arg_51_0._resCacheList[var_0_4.GetCommanderHrzIconPath(arg_51_1)]
end

function var_0_4.GetCommanderIcon(arg_52_0, arg_52_1)
	return arg_52_0._resCacheList[var_0_4.GetCommanderIconPath(arg_52_1)]
end

function var_0_4.GetShader(arg_53_0, arg_53_1)
	return (pg.ShaderMgr.GetInstance():GetShader(var_0_3.BATTLE_SHADER[arg_53_1]))
end

function var_0_4.AddPreloadResource(arg_54_0, arg_54_1)
	if type(arg_54_1) == "string" then
		arg_54_0._preloadList[arg_54_1] = false
	elseif type(arg_54_1) == "table" then
		for iter_54_0, iter_54_1 in ipairs(arg_54_1) do
			arg_54_0._preloadList[iter_54_1] = false
		end
	end
end

function var_0_4.AddPreloadCV(arg_55_0, arg_55_1)
	local var_55_0 = ShipWordHelper.RawGetCVKey(arg_55_1)

	if var_55_0 > 0 then
		arg_55_0._battleCVList[var_55_0] = pg.CriMgr.GetBattleCVBankName(var_55_0)
	end
end

function var_0_4.StartPreload(arg_56_0, arg_56_1, arg_56_2)
	local var_56_0 = 0
	local var_56_1 = 0

	for iter_56_0, iter_56_1 in pairs(arg_56_0._preloadList) do
		var_56_1 = var_56_1 + 1
	end

	for iter_56_2, iter_56_3 in pairs(arg_56_0._battleCVList) do
		var_56_1 = var_56_1 + 1
	end

	local function var_56_2()
		if not arg_56_0._poolRoot then
			return
		end

		var_56_0 = var_56_0 + 1

		if var_56_0 > var_56_1 then
			return
		end

		if arg_56_2 then
			arg_56_2(var_56_0)
		end

		if var_56_0 == var_56_1 then
			arg_56_0._preloadList = nil

			arg_56_1()
		end
	end

	for iter_56_4, iter_56_5 in pairs(arg_56_0._battleCVList) do
		pg.CriMgr.GetInstance():LoadBattleCV(iter_56_4, var_56_2)
	end

	for iter_56_6, iter_56_7 in pairs(arg_56_0._preloadList) do
		local var_56_3 = arg_56_0.GetResName(iter_56_6)

		if var_56_3 == "" or arg_56_0._resCacheList[iter_56_6] ~= nil then
			var_56_2()
		elseif string.find(iter_56_6, "herohrzicon/") or string.find(iter_56_6, "qicon/") or string.find(iter_56_6, "squareicon/") or string.find(iter_56_6, "commanderhrz/") or string.find(iter_56_6, "commandericon/") or string.find(iter_56_6, "AircraftIcon/") then
			local var_56_4, var_56_5 = HXSet.autoHxShiftPath(iter_56_6, var_56_3)

			LoadAnyAsync(iter_56_6, "", typeof(Sprite), function(arg_58_0)
				if arg_58_0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. iter_56_6 .. "<<")
				else
					if not arg_56_0._poolRoot then
						PoolUtil.Destroy(arg_58_0)

						return
					end

					if arg_56_0._resCacheList then
						arg_56_0._resCacheList[iter_56_6] = arg_58_0
					end
				end

				var_56_2()
			end)
		elseif string.find(iter_56_6, "shiptype/") then
			local var_56_6 = string.split(iter_56_6, "/")[2]

			LoadSpriteAsync("shiptype", var_56_6, function(arg_59_0)
				if arg_59_0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. iter_56_6 .. "<<")
				else
					if not arg_56_0._poolRoot then
						PoolUtil.Destroy(arg_59_0)

						return
					end

					if arg_56_0._resCacheList then
						arg_56_0._resCacheList[iter_56_6] = arg_59_0
					end
				end

				var_56_2()
			end)
		elseif string.find(iter_56_6, "painting/") then
			local var_56_7

			var_56_7 = arg_56_0:GetLoader():GetPainting(var_0_4.GetPaintingName(var_56_3), true, function(arg_60_0)
				if not arg_56_0._poolRoot then
					arg_56_0:GetLoader():CancelRequest(var_56_7)

					return
				end

				ShipExpressionHelper.SetExpression(arg_60_0, var_56_3)
				arg_60_0:SetActive(false)

				if arg_56_0._resCacheList then
					arg_56_0._resCacheList[iter_56_6] = arg_60_0
				end

				arg_56_0:GetLoader():RegisterInst(arg_60_0, var_56_7)
				var_56_2()
			end)
		elseif string.find(iter_56_6, "Char/") then
			arg_56_0:LoadSpineAsset(var_56_3, function(arg_61_0)
				if arg_61_0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. iter_56_6 .. "<<")
				else
					arg_61_0 = SpineAnim.AnimChar(var_56_3, arg_61_0)

					if not arg_56_0._poolRoot then
						var_0_4.ClearCharRes(iter_56_6, arg_61_0)

						return
					end

					arg_61_0:SetActive(false)

					if arg_56_0._resCacheList then
						arg_56_0._resCacheList[iter_56_6] = arg_61_0
					end
				end

				arg_56_0:InitPool(iter_56_6, arg_61_0)
				var_56_2()
			end)
		elseif string.find(iter_56_6, "UI/") then
			LoadAnyAsync("ui/" .. var_56_3, "", typeof(GameObject), function(arg_62_0)
				if arg_62_0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. iter_56_6 .. "<<")
				else
					if not arg_56_0._poolRoot then
						PoolUtil.Destroy(arg_62_0)

						return
					end

					arg_62_0:SetActive(false)

					if arg_56_0._resCacheList then
						arg_56_0._resCacheList[iter_56_6] = arg_62_0
					end
				end

				arg_56_0:InitPool(iter_56_6, arg_62_0)
				var_56_2()
			end, true, true)
		else
			LoadAnyAsync(iter_56_6, "", nil, function(arg_63_0)
				if arg_63_0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. iter_56_6 .. "<<")
				else
					if not arg_56_0._poolRoot then
						PoolUtil.Destroy(arg_63_0)

						return
					end

					if arg_56_0._resCacheList then
						arg_56_0._resCacheList[iter_56_6] = arg_63_0
					end
				end

				arg_56_0:InitPool(iter_56_6, arg_63_0)
				var_56_2()
			end)
		end
	end

	return var_56_1
end

function var_0_4.GetPaintingName(arg_64_0)
	local var_64_0 = false

	if SettingsConst.GetConfigSettingsActivate(SettingsConst.HidePaintingBgInBattle) then
		var_64_0 = checkABExist("painting/" .. arg_64_0 .. "_n")
	else
		var_64_0 = PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_64_0, 0) ~= 0 and checkABExist("painting/" .. arg_64_0 .. "_n")
	end

	return arg_64_0 .. (var_64_0 and "_n" or "")
end

local var_0_5 = Vector3(0, 10000, 0)

function var_0_4.HideBullet(arg_65_0)
	arg_65_0.transform.position = var_0_5
end

function var_0_4.InitParticleSystemCB(arg_66_0)
	pg.EffectMgr.GetInstance():CommonEffectEvent(arg_66_0)
end

function var_0_4.InitPool(arg_67_0, arg_67_1, arg_67_2)
	local var_67_0 = arg_67_2.name

	if string.find(var_67_0, "(Clone)") then
		arg_67_2.name = string.gsub(var_67_0, "%(Clone%)", "")
	end

	setActive(arg_67_2, false)

	local var_67_1 = arg_67_0._poolRoot.transform

	if string.find(arg_67_1, "Item/") then
		if arg_67_2:GetComponentInChildren(typeof(UnityEngine.TrailRenderer)) ~= nil or arg_67_2:GetComponentInChildren(typeof(ParticleSystem)) ~= nil then
			arg_67_0._allPool[arg_67_1] = pg.Pool.New(arg_67_0._bulletContainer.transform, arg_67_2, 15, 20, true, false):InitSize()
		else
			local var_67_2 = pg.Pool.New(arg_67_0._bulletContainer.transform, arg_67_2, 20, 20, true, true)

			var_67_2:SetRecycleFuncs(var_0_4.HideBullet)
			var_67_2:InitSize()

			arg_67_0._allPool[arg_67_1] = var_67_2
		end
	elseif string.find(arg_67_1, "Effect/") then
		if arg_67_2:GetComponent(typeof(UnityEngine.ParticleSystem)) then
			local var_67_3 = 5

			if string.find(arg_67_1, "smoke") and not string.find(arg_67_1, "smokeboom") then
				var_67_3 = 30
			elseif string.find(arg_67_1, "feijiyingzi") then
				var_67_3 = 1
			end

			local var_67_4 = pg.Pool.New(var_67_1, arg_67_2, var_67_3, 20, false, false)

			var_67_4:SetInitFuncs(var_0_4.InitParticleSystemCB)
			var_67_4:InitSize()

			arg_67_0._allPool[arg_67_1] = var_67_4
		else
			local var_67_5 = 8

			if string.find(arg_67_1, "AntiAirArea") or string.find(arg_67_1, "AntiSubArea") then
				var_67_5 = 1
			end

			GetOrAddComponent(arg_67_2, typeof(ParticleSystemEvent))

			local var_67_6 = pg.Pool.New(var_67_1, arg_67_2, var_67_5, 20, false, false)

			var_67_6:InitSize()

			arg_67_0._allPool[arg_67_1] = var_67_6
		end
	elseif string.find(arg_67_1, "Char/") then
		local var_67_7 = 1

		if string.find(arg_67_1, "danchuan") then
			var_67_7 = 3
		end

		local var_67_8 = pg.Pool.New(var_67_1, arg_67_2, var_67_7, 20, false, false):InitSize()

		var_67_8:SetRecycleFuncs(var_0_4.ResetSpineAction)

		arg_67_0._allPool[arg_67_1] = var_67_8
	elseif string.find(arg_67_1, "chargo/") then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 3, 20, false, false):InitSize()
	elseif string.find(arg_67_1, "orbit/") then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 2, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/SkillPainting" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/SkillPaintingDAL" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/MonsterAppearUI" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/CardTowerCardCombat" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 7, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/combatgridmanskillfloat" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/CombatSkillFloatSpecial" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/combatreisalinapui" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/combatyumiamanaui" then
		arg_67_0._allPool[arg_67_1] = pg.Pool.New(var_67_1, arg_67_2, 1, 20, false, false):InitSize()
	elseif arg_67_1 == "UI/CombatHPBar" .. var_0_0.Battle.BattleState.GetCombatSkinKey() then
		var_0_0.Battle.BattleHPBarManager.GetInstance():Init(arg_67_2, var_67_1)
	elseif string.find(arg_67_1, "UI/CombatHPPop") then
		var_0_0.Battle.BattlePopNumManager.GetInstance():Init(arg_67_2, var_67_1)
	end
end

function var_0_4.GetRotateScript(arg_68_0, arg_68_1, arg_68_2)
	local var_68_0 = arg_68_0.rotateScriptMap

	if var_68_0[arg_68_1] then
		return var_68_0[arg_68_1]
	end

	local var_68_1 = GetOrAddComponent(arg_68_1, "BulletRotation")

	var_68_0[arg_68_1] = var_68_1

	return var_68_1
end

function var_0_4.GetCommonResource()
	return {
		var_0_4.GetMapPath("visionLine"),
		var_0_4.GetMapPath("exposeLine"),
		var_0_4.GetFXPath(var_0_0.Battle.BattleCharacterFactory.MOVE_WAVE_FX_NAME),
		var_0_4.GetFXPath(var_0_0.Battle.BattleCharacterFactory.BOMB_FX_NAME),
		var_0_4.GetFXPath(var_0_0.Battle.BattleBossCharacterFactory.BOMB_FX_NAME),
		var_0_4.GetFXPath(var_0_0.Battle.BattleAircraftCharacterFactory.BOMB_FX_NAME),
		var_0_4.GetFXPath("AlertArea"),
		var_0_4.GetFXPath("TorAlert"),
		var_0_4.GetFXPath("SquareAlert"),
		var_0_4.GetFXPath("AntiAirArea"),
		var_0_4.GetFXPath("AntiSubArea"),
		var_0_4.GetFXPath("AimBiasArea"),
		var_0_4.GetFXPath("shock"),
		var_0_4.GetFXPath("qianting_chushui"),
		var_0_4.GetFXPath(var_0_3.PLAYER_SUB_BUBBLE_FX),
		var_0_4.GetFXPath("weaponrange"),
		var_0_4.GetUIPath("SkillPainting"),
		var_0_4.GetUIPath("MonsterAppearUI"),
		var_0_4.GetUIPath("combatreisalinapui"),
		var_0_4.GetUIPath("combatyumiamanaui"),
		var_0_4.GetUIPath("CombatHPBar" .. var_0_0.Battle.BattleState.GetCombatSkinKey()),
		var_0_4.GetUIPath("CombatHPPop" .. var_0_0.Battle.BattleState.GetCombatSkinKey())
	}
end

function var_0_4.GetDisplayCommonResource()
	return {
		var_0_4.GetFXPath(var_0_0.Battle.BattleCharacterFactory.MOVE_WAVE_FX_NAME),
		var_0_4.GetFXPath(var_0_0.Battle.BattleCharacterFactory.BOMB_FX_NAME),
		var_0_4.GetFXPath(var_0_0.Battle.BattleCharacterFactory.DANCHUAN_MOVE_WAVE_FX_NAME)
	}
end

function var_0_4.GetMapResource(arg_71_0)
	local var_71_0 = {}
	local var_71_1 = var_0_0.Battle.BattleMap

	for iter_71_0, iter_71_1 in ipairs(var_71_1.LAYERS) do
		local var_71_2 = var_71_1.GetMapResNames(arg_71_0, iter_71_1)

		for iter_71_2, iter_71_3 in ipairs(var_71_2) do
			var_71_0[#var_71_0 + 1] = var_0_4.GetMapPath(iter_71_3)
		end
	end

	return var_71_0
end

function var_0_4.GetBuffResource()
	local var_72_0 = {}
	local var_72_1 = require("buffFXPreloadList")

	for iter_72_0, iter_72_1 in ipairs(var_72_1) do
		var_72_0[#var_72_0 + 1] = var_0_4.GetFXPath(iter_72_1)
	end

	return var_72_0
end

function var_0_4.GetShipResource(arg_73_0, arg_73_1, arg_73_2)
	local var_73_0 = {}
	local var_73_1 = var_0_1.GetPlayerShipTmpDataFromID(arg_73_0)

	if arg_73_1 == nil or arg_73_1 == 0 then
		arg_73_1 = var_73_1.skin_id
	end

	local var_73_2 = var_0_1.GetPlayerShipSkinDataFromID(arg_73_1)

	var_73_0[#var_73_0 + 1] = var_0_4.GetCharacterPath(var_73_2.prefab)
	var_73_0[#var_73_0 + 1] = var_0_4.GetHrzIcon(var_73_2.painting)
	var_73_0[#var_73_0 + 1] = var_0_4.GetQIcon(var_73_2.painting)

	if table.contains(var_0_3.MIRROR_QICON_SHIP_GROUP, var_73_2.ship_group) then
		var_73_0[#var_73_0 + 1] = var_0_4.GetQIcon(var_73_2.painting .. var_0_3.MIRROR_QICON_KEY)
	end

	var_73_0[#var_73_0 + 1] = var_0_4.GetSquareIcon(var_73_2.painting)

	if arg_73_2 and var_0_1.GetShipTypeTmp(var_73_1.type).team_type == TeamType.Main then
		var_73_0[#var_73_0 + 1] = var_0_4.GetPaintingPath(var_73_2.painting)
	end

	return var_73_0
end

function var_0_4.GetPlayerShipResource(arg_74_0, arg_74_1)
	local var_74_0 = {}
	local var_74_1 = {}
	local var_74_2

	for iter_74_0, iter_74_1 in ipairs(arg_74_0) do
		local var_74_3 = iter_74_1.configId

		table.insert(var_74_1, iter_74_1.skinId)

		local var_74_4 = var_0_4.GetShipResource(var_74_3, iter_74_1.skinId, true)

		for iter_74_2, iter_74_3 in pairs(var_74_4) do
			table.insert(var_74_0, iter_74_3)
		end

		local var_74_5 = var_0_1.GetPlayerShipTmpDataFromID(var_74_3)

		for iter_74_4, iter_74_5 in ipairs(iter_74_1:getActiveEquipments()) do
			local var_74_6
			local var_74_7
			local var_74_8 = 0

			if not iter_74_5 then
				var_74_6 = var_74_5.default_equip_list[iter_74_4]
			else
				var_74_6 = iter_74_5.configId
				var_74_8 = iter_74_5.skinId
			end

			if var_74_6 then
				local var_74_9 = var_0_1.GetWeaponDataFromID(var_74_6).weapon_id

				if #var_74_9 > 0 then
					for iter_74_6, iter_74_7 in ipairs(var_74_9) do
						local var_74_10 = var_0_4.GetWeaponResource(iter_74_7, var_74_8)

						for iter_74_8, iter_74_9 in pairs(var_74_10) do
							table.insert(var_74_0, iter_74_9)
						end
					end
				else
					local var_74_11 = var_0_4.GetEquipResource(var_74_6, var_74_8, arg_74_1)

					for iter_74_10, iter_74_11 in pairs(var_74_11) do
						table.insert(var_74_0, iter_74_11)
					end
				end
			end
		end

		local var_74_12 = {}

		for iter_74_12, iter_74_13 in ipairs(var_74_5.depth_charge_list) do
			local var_74_13 = var_0_1.GetWeaponDataFromID(iter_74_13).weapon_id

			for iter_74_14, iter_74_15 in ipairs(var_74_13) do
				table.insert(var_74_12, iter_74_15)
			end
		end

		for iter_74_16, iter_74_17 in ipairs(var_74_5.fix_equip_list) do
			local var_74_14 = var_0_1.GetWeaponDataFromID(iter_74_17).weapon_id

			for iter_74_18, iter_74_19 in ipairs(var_74_14) do
				table.insert(var_74_12, iter_74_19)
			end
		end

		for iter_74_20, iter_74_21 in ipairs(var_74_12) do
			local var_74_15 = var_0_4.GetWeaponResource(iter_74_21)

			for iter_74_22, iter_74_23 in pairs(var_74_15) do
				table.insert(var_74_0, iter_74_23)
			end
		end

		local var_74_16 = iter_74_1.GetSpWeapon and iter_74_1:GetSpWeapon()

		if var_74_16 then
			local var_74_17 = var_0_4.GetSpWeaponResource(var_74_16:GetConfigID(), arg_74_1)

			for iter_74_24, iter_74_25 in pairs(var_74_17) do
				table.insert(var_74_0, iter_74_25)
			end
		end

		local var_74_18 = var_0_1.GetBuffBulletRes(var_74_3, iter_74_1.skills, arg_74_1, iter_74_1.skinId, var_74_16)

		for iter_74_26, iter_74_27 in pairs(var_74_18) do
			table.insert(var_74_0, iter_74_27)
		end

		if iter_74_1.buffs then
			local var_74_19 = var_0_1.GetBuffListRes(iter_74_1.buffs, arg_74_1, iter_74_1.skinId)

			for iter_74_28, iter_74_29 in pairs(var_74_19) do
				table.insert(var_74_0, iter_74_29)
			end
		end
	end

	return var_74_0, var_74_1
end

function var_0_4.GetEnemyResource(arg_75_0)
	local var_75_0 = {}
	local var_75_1 = arg_75_0.monsterTemplateID
	local var_75_2 = arg_75_0.bossData ~= nil
	local var_75_3 = arg_75_0.buffList or {}
	local var_75_4 = arg_75_0.phase or {}
	local var_75_5 = var_0_1.GetMonsterTmpDataFromID(var_75_1)

	var_75_0[#var_75_0 + 1] = var_0_4.GetCharacterPath(var_75_5.prefab)
	var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(var_75_5.wave_fx)

	if var_75_5.fog_fx then
		var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(var_75_5.fog_fx)
	end

	for iter_75_0, iter_75_1 in ipairs(var_75_5.appear_fx) do
		var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(iter_75_1)
	end

	for iter_75_2, iter_75_3 in ipairs(var_75_5.smoke) do
		local var_75_6 = iter_75_3[2]

		for iter_75_4, iter_75_5 in ipairs(var_75_6) do
			var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(iter_75_5[1])
		end
	end

	if arg_75_0.deadFX then
		var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(arg_75_0.deadFX)
	end

	if type(var_75_5.bubble_fx) == "table" then
		var_75_0[#var_75_0 + 1] = var_0_4.GetFXPath(var_75_5.bubble_fx[1])
	end

	local function var_75_7(arg_76_0)
		local var_76_0 = var_0_0.Battle.BattleDataFunction.GetBuffTemplate(arg_76_0, 1)

		for iter_76_0, iter_76_1 in pairs(var_76_0.effect_list) do
			local var_76_1 = iter_76_1.arg_list.skill_id

			if var_76_1 then
				local var_76_2 = var_0_0.Battle.BattleDataFunction.GetSkillTemplate(var_76_1).painting

				if var_76_2 == 1 then
					var_75_0[#var_75_0 + 1] = var_0_4.GetHrzIcon(var_75_5.icon)
					var_75_0[#var_75_0 + 1] = var_0_4.GetSquareIcon(var_75_5.icon)
				elseif type(var_76_2) == "string" then
					var_75_0[#var_75_0 + 1] = var_0_4.GetHrzIcon(var_76_2)
					var_75_0[#var_75_0 + 1] = var_0_4.GetSquareIcon(var_76_2)
				end
			end

			local var_76_3 = iter_76_1.arg_list.buff_id

			if var_76_3 then
				var_75_7(var_76_3)
			end
		end
	end

	for iter_75_6, iter_75_7 in ipairs(var_75_3) do
		var_75_7(iter_75_7)
	end

	for iter_75_8, iter_75_9 in ipairs(var_75_4) do
		if iter_75_9.addBuff then
			for iter_75_10, iter_75_11 in ipairs(iter_75_9.addBuff) do
				var_75_7(iter_75_11)
			end
		end
	end

	if var_75_2 then
		var_75_0[#var_75_0 + 1] = var_0_4.GetSquareIcon(var_75_5.icon)
	end

	return var_75_0
end

function var_0_4.GetWeaponResource(arg_77_0, arg_77_1)
	local var_77_0 = {}

	if arg_77_0 == -1 then
		return var_77_0
	end

	local var_77_1 = var_0_1.GetWeaponPropertyDataFromID(arg_77_0)

	if var_77_1.type == var_0_2.EquipmentType.MAIN_CANNON or var_77_1.type == var_0_2.EquipmentType.SUB_CANNON or var_77_1.type == var_0_2.EquipmentType.TORPEDO or var_77_1.type == var_0_2.EquipmentType.ANTI_AIR or var_77_1.type == var_0_2.EquipmentType.ANTI_SEA or var_77_1.type == var_0_2.EquipmentType.POINT_HIT_AND_LOCK or var_77_1.type == var_0_2.EquipmentType.MANUAL_METEOR or var_77_1.type == var_0_2.EquipmentType.BOMBER_PRE_CAST_ALERT or var_77_1.type == var_0_2.EquipmentType.DEPTH_CHARGE or var_77_1.type == var_0_2.EquipmentType.MANUAL_TORPEDO or var_77_1.type == var_0_2.EquipmentType.DISPOSABLE_TORPEDO or var_77_1.type == var_0_2.EquipmentType.MANUAL_AAMISSILE or var_77_1.type == var_0_2.EquipmentType.BEAM or var_77_1.type == var_0_2.EquipmentType.SPACE_LASER or var_77_1.type == var_0_2.EquipmentType.FLEET_RANGE_ANTI_AIR or var_77_1.type == var_0_2.EquipmentType.MANUAL_MISSILE or var_77_1.type == var_0_2.EquipmentType.AUTO_MISSILE or var_77_1.type == var_0_2.EquipmentType.MISSILE then
		for iter_77_0, iter_77_1 in ipairs(var_77_1.bullet_ID) do
			local var_77_2 = var_0_4.GetBulletResource(iter_77_1, arg_77_1)

			for iter_77_2, iter_77_3 in ipairs(var_77_2) do
				var_77_0[#var_77_0 + 1] = iter_77_3
			end
		end
	elseif var_77_1.type == var_0_2.EquipmentType.INTERCEPT_AIRCRAFT or var_77_1.type == var_0_2.EquipmentType.STRIKE_AIRCRAFT then
		var_77_0 = var_0_4.GetAircraftResource(arg_77_0, nil, arg_77_1)
	elseif var_77_1.type == var_0_2.EquipmentType.PREVIEW_ARICRAFT then
		for iter_77_4, iter_77_5 in ipairs(var_77_1.bullet_ID) do
			var_77_0 = var_0_4.GetAircraftResource(iter_77_5, nil, arg_77_1)
		end
	end

	if var_77_1.type == var_0_2.EquipmentType.FLEET_RANGE_ANTI_AIR then
		local var_77_3 = var_0_4.GetBulletResource(var_0_3.AntiAirConfig.RangeBulletID)

		for iter_77_6, iter_77_7 in ipairs(var_77_3) do
			var_77_0[#var_77_0 + 1] = iter_77_7
		end
	end

	local var_77_4

	if arg_77_1 and arg_77_1 ~= 0 then
		var_77_4 = var_0_0.Battle.BattleDataFunction.GetEquipSkinDataFromID(arg_77_1)
	end

	if var_77_4 and var_77_4.fire_fx_name ~= "" then
		var_77_0[#var_77_0 + 1] = var_0_4.GetFXPath(var_77_4.fire_fx_name)
	else
		var_77_0[#var_77_0 + 1] = var_0_4.GetFXPath(var_77_1.fire_fx)
	end

	if var_77_1.precast_param.fx then
		var_77_0[#var_77_0 + 1] = var_0_4.GetFXPath(var_77_1.precast_param.fx)
	end

	if var_77_4 then
		local var_77_5 = var_77_4.orbit_combat

		if var_77_5 ~= "" then
			var_77_0[#var_77_0 + 1] = var_0_4.GetOrbitPath(var_77_5)
		end
	end

	return var_77_0
end

function var_0_4.GetEquipResource(arg_78_0, arg_78_1, arg_78_2)
	local var_78_0 = {}

	if arg_78_1 ~= 0 then
		local var_78_1 = var_0_0.Battle.BattleDataFunction.GetEquipSkinDataFromID(arg_78_1)
		local var_78_2 = var_78_1.ship_skin_id

		if var_78_2 ~= 0 then
			local var_78_3 = var_0_0.Battle.BattleDataFunction.GetPlayerShipSkinDataFromID(var_78_2)

			var_78_0[#var_78_0 + 1] = var_0_4.GetCharacterPath(var_78_3.prefab)
		end

		local var_78_4 = var_78_1.orbit_combat

		if var_78_4 ~= "" then
			var_78_0[#var_78_0 + 1] = var_0_4.GetOrbitPath(var_78_4)
		end
	end

	local var_78_5 = var_0_0.Battle.BattleDataFunction.GetWeaponDataFromID(arg_78_0)
	local var_78_6 = var_78_5.weapon_id

	for iter_78_0, iter_78_1 in ipairs(var_78_6) do
		local var_78_7 = var_0_4.GetWeaponResource(iter_78_1)

		for iter_78_2, iter_78_3 in ipairs(var_78_7) do
			var_78_0[#var_78_0 + 1] = iter_78_3
		end
	end

	local var_78_8 = var_78_5.skill_id

	for iter_78_4, iter_78_5 in ipairs(var_78_8) do
		local var_78_9 = arg_78_2 and var_0_0.Battle.BattleDataFunction.SkillTranform(arg_78_2, iter_78_5[1]) or iter_78_5[1]
		local var_78_10 = iter_78_5[2] or 1
		local var_78_11 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(var_78_9, var_78_10, {})

		for iter_78_6, iter_78_7 in ipairs(var_78_11) do
			var_78_0[#var_78_0 + 1] = iter_78_7
		end
	end

	return var_78_0
end

function var_0_4.GetBulletResource(arg_79_0, arg_79_1)
	local var_79_0 = {}
	local var_79_1

	if arg_79_1 ~= nil and arg_79_1 ~= 0 then
		var_79_1 = var_0_1.GetEquipSkinDataFromID(arg_79_1)
	end

	local var_79_2 = var_0_1.GetBulletTmpDataFromID(arg_79_0)
	local var_79_3

	if var_79_1 then
		var_79_3 = var_79_1.bullet_name

		if var_79_1.mirror == 1 then
			var_79_0[#var_79_0 + 1] = var_0_4.GetBulletPath(var_79_3 .. var_0_0.Battle.BattleBulletUnit.MIRROR_RES)
		end
	else
		var_79_3 = var_79_2.modle_ID
	end

	if var_79_2.type == var_0_2.BulletType.BEAM or var_79_2.type == var_0_2.BulletType.SPACE_LASER or var_79_2.type == var_0_2.BulletType.MISSILE or var_79_2.type == var_0_2.BulletType.ELECTRIC_ARC then
		var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(var_79_2.modle_ID)
	else
		var_79_0[#var_79_0 + 1] = var_0_4.GetBulletPath(var_79_3)
	end

	if var_79_2.extra_param.mirror then
		var_79_0[#var_79_0 + 1] = var_0_4.GetBulletPath(var_79_3 .. var_0_0.Battle.BattleBulletUnit.MIRROR_RES)
	end

	local var_79_4

	if var_79_1 and var_79_1.hit_fx_name ~= "" then
		var_79_4 = var_79_1.hit_fx_name
	else
		var_79_4 = var_79_2.hit_fx
	end

	var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(var_79_4)
	var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(var_79_2.miss_fx)
	var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(var_79_2.alert_fx)

	if var_79_2.extra_param.area_FX then
		var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(var_79_2.extra_param.area_FX)
	end

	if var_79_2.extra_param.shrapnel then
		for iter_79_0, iter_79_1 in ipairs(var_79_2.extra_param.shrapnel) do
			local var_79_5 = var_0_4.GetBulletResource(iter_79_1.bullet_ID)

			for iter_79_2, iter_79_3 in ipairs(var_79_5) do
				var_79_0[#var_79_0 + 1] = iter_79_3
			end
		end
	end

	for iter_79_4, iter_79_5 in ipairs(var_79_2.attach_buff) do
		if iter_79_5.effect_id then
			var_79_0[#var_79_0 + 1] = var_0_4.GetFXPath(iter_79_5.effect_id)
		end

		if iter_79_5.buff_id then
			local var_79_6 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_79_5.buff_id, 1, {})

			for iter_79_6, iter_79_7 in ipairs(var_79_6) do
				var_79_0[#var_79_0 + 1] = iter_79_7
			end
		end
	end

	return var_79_0
end

function var_0_4.GetAircraftResource(arg_80_0, arg_80_1, arg_80_2, arg_80_3)
	local var_80_0 = {}

	arg_80_2 = arg_80_2 or 0

	local var_80_1 = var_0_1.GetAircraftTmpDataFromID(arg_80_0)

	if arg_80_2 ~= 0 then
		for iter_80_0, iter_80_1 in ipairs(var_0_1.GetEquipSkinGroupList(arg_80_2)) do
			local var_80_2 = var_0_1.GetEquipSkinDataFromID(iter_80_1)
			local var_80_3, var_80_4, var_80_5, var_80_6 = var_0_1.GetEquipSkin(iter_80_1)

			if var_80_4 ~= "" then
				var_80_0[#var_80_0 + 1] = var_0_4.GetBulletPath(var_80_4)
			end

			if var_80_5 ~= "" then
				var_80_0[#var_80_0 + 1] = var_0_4.GetBulletPath(var_80_5)
			end

			if var_80_6 ~= "" then
				var_80_0[#var_80_0 + 1] = var_0_4.GetBulletPath(var_80_6)
			end

			if var_80_2.fire_fx_name ~= "" then
				var_80_0[#var_80_0 + 1] = var_0_4.GetFXPath(var_80_2.fire_fx_name)
			end

			if var_80_2.hit_fx_name ~= "" then
				var_80_0[#var_80_0 + 1] = var_0_4.GetFXPath(var_80_2.hit_fx_name)
			end

			var_80_0[#var_80_0 + 1] = var_0_4.GetCharacterGoPath(var_80_3)
		end
	else
		var_80_0[#var_80_0 + 1] = var_0_4.GetCharacterGoPath(var_80_1.model_ID)
	end

	if arg_80_3 then
		var_80_0[#var_80_0 + 1] = var_0_4.GetAircraftIconPath(var_80_1.model_ID)
	end

	local var_80_7 = arg_80_1 or var_80_1.weapon_ID

	if type(var_80_7) == "table" then
		for iter_80_2, iter_80_3 in ipairs(var_80_7) do
			local var_80_8 = var_0_4.GetWeaponResource(iter_80_3)

			for iter_80_4, iter_80_5 in ipairs(var_80_8) do
				var_80_0[#var_80_0 + 1] = iter_80_5
			end
		end
	else
		local var_80_9 = var_0_4.GetWeaponResource(var_80_7)

		for iter_80_6, iter_80_7 in ipairs(var_80_9) do
			var_80_0[#var_80_0 + 1] = iter_80_7
		end
	end

	return var_80_0
end

function var_0_4.GetCommanderBuffRes(arg_81_0)
	local var_81_0 = {}

	for iter_81_0, iter_81_1 in ipairs(arg_81_0) do
		local var_81_1 = var_0_4.GetCommanderResource(iter_81_1)

		for iter_81_2, iter_81_3 in ipairs(var_81_1) do
			table.insert(var_81_0, iter_81_3)
		end
	end

	return var_81_0
end

function var_0_4.GetCommanderResource(arg_82_0)
	local var_82_0 = {}
	local var_82_1 = arg_82_0[1]

	var_82_0[#var_82_0 + 1] = var_0_4.GetCommanderHrzIconPath(var_82_1:getPainting())
	var_82_0[#var_82_0 + 1] = var_0_4.GetCommanderIconPath(var_82_1:getPainting())

	local var_82_2 = var_82_1:getSkills()[1]:getLevel()

	for iter_82_0, iter_82_1 in ipairs(arg_82_0[2]) do
		local var_82_3 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_82_1, var_82_2, {})

		for iter_82_2, iter_82_3 in ipairs(var_82_3) do
			var_82_0[#var_82_0 + 1] = iter_82_3
		end
	end

	return var_82_0
end

function var_0_4.GetResFromBuffIDList(arg_83_0)
	local var_83_0 = {}

	for iter_83_0, iter_83_1 in ipairs(arg_83_0) do
		local var_83_1 = var_0_1.GetResFromBuff(iter_83_1, 1, {})

		for iter_83_2, iter_83_3 in ipairs(var_83_1) do
			table.insert(var_83_0, iter_83_3)
		end
	end

	return var_83_0
end

function var_0_4.GetResFromBuffList(arg_84_0)
	local var_84_0 = {}

	for iter_84_0, iter_84_1 in ipairs(arg_84_0) do
		local var_84_1 = var_0_1.GetResFromBuff(iter_84_1.id, iter_84_1.level, {})

		for iter_84_2, iter_84_3 in ipairs(var_84_1) do
			table.insert(var_84_0, iter_84_3)
		end
	end

	return var_84_0
end

function var_0_4.GetStageResource(arg_85_0)
	local var_85_0 = var_0_0.Battle.BattleDataFunction.GetDungeonTmpDataByID(arg_85_0)
	local var_85_1 = {}
	local var_85_2 = {}

	for iter_85_0, iter_85_1 in ipairs(var_85_0.stages) do
		if iter_85_1.stageBuff then
			for iter_85_2, iter_85_3 in ipairs(iter_85_1.stageBuff) do
				local var_85_3 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_85_3.id, iter_85_3.level, {})

				for iter_85_4, iter_85_5 in ipairs(var_85_3) do
					var_85_1[#var_85_1 + 1] = iter_85_5
				end
			end
		end

		for iter_85_6, iter_85_7 in ipairs(iter_85_1.waves) do
			if iter_85_7.triggerType == var_0_0.Battle.BattleConst.WaveTriggerType.NORMAL then
				for iter_85_8, iter_85_9 in ipairs(iter_85_7.spawn) do
					local var_85_4 = var_0_4.GetMonsterRes(iter_85_9)

					for iter_85_10, iter_85_11 in ipairs(var_85_4) do
						table.insert(var_85_1, iter_85_11)
					end
				end

				if iter_85_7.reinforcement then
					for iter_85_12, iter_85_13 in ipairs(iter_85_7.reinforcement) do
						local var_85_5 = var_0_4.GetMonsterRes(iter_85_13)

						for iter_85_14, iter_85_15 in ipairs(var_85_5) do
							table.insert(var_85_1, iter_85_15)
						end
					end
				end
			elseif iter_85_7.triggerType == var_0_0.Battle.BattleConst.WaveTriggerType.AID then
				local var_85_6 = iter_85_7.triggerParams.vanguard_unitList
				local var_85_7 = iter_85_7.triggerParams.main_unitList
				local var_85_8 = iter_85_7.triggerParams.sub_unitList

				local function var_85_9(arg_86_0)
					local var_86_0 = var_0_4.GetAidUnitsRes(arg_86_0)

					for iter_86_0, iter_86_1 in ipairs(var_86_0) do
						table.insert(var_85_1, iter_86_1)
					end

					for iter_86_2, iter_86_3 in ipairs(arg_86_0) do
						var_85_2[#var_85_2 + 1] = iter_86_3.skinId
					end
				end

				if var_85_6 then
					var_85_9(var_85_6)
				end

				if var_85_7 then
					var_85_9(var_85_7)
				end

				if var_85_8 then
					var_85_9(var_85_8)
				end
			elseif iter_85_7.triggerType == var_0_0.Battle.BattleConst.WaveTriggerType.ENVIRONMENT then
				for iter_85_16, iter_85_17 in ipairs(iter_85_7.spawn) do
					var_0_4.GetEnvironmentRes(var_85_1, iter_85_17)
				end
			elseif iter_85_7.triggerType == var_0_0.Battle.BattleConst.WaveTriggerType.CARD_PUZZLE then
				local var_85_10 = var_0_0.Battle.BattleDataFunction.GetCardRes(iter_85_7.triggerParams.card_id)

				for iter_85_18, iter_85_19 in ipairs(var_85_10) do
					table.insert(var_85_1, iter_85_19)
				end
			end

			if iter_85_7.airFighter ~= nil then
				for iter_85_20, iter_85_21 in pairs(iter_85_7.airFighter) do
					local var_85_11 = var_0_4.GetAircraftResource(iter_85_21.templateID, iter_85_21.weaponID, nil, true)

					for iter_85_22, iter_85_23 in ipairs(var_85_11) do
						var_85_1[#var_85_1 + 1] = iter_85_23
					end
				end
			end
		end
	end

	return var_85_1, var_85_2
end

function var_0_4.GetStageBGM(arg_87_0)
	local var_87_0 = var_0_0.Battle.BattleDataFunction.GetDungeonTmpDataByID(arg_87_0)
	local var_87_1 = {}

	for iter_87_0, iter_87_1 in ipairs(var_87_0.stages) do
		for iter_87_2, iter_87_3 in ipairs(iter_87_1.waves) do
			if iter_87_3.triggerType == var_0_0.Battle.BattleConst.WaveTriggerType.BGM then
				local var_87_2 = iter_87_3.triggerParams.bgm

				if var_87_2 then
					table.insert(var_87_1, "cue/bgm-" .. var_87_2 .. ".b")
				end
			end
		end
	end

	return var_87_1
end

function var_0_4.GetEnvironmentRes(arg_88_0, arg_88_1)
	table.insert(arg_88_0, arg_88_1.prefab and var_0_4.GetFXPath(arg_88_1.prefab))

	local var_88_0 = arg_88_1.behaviours
	local var_88_1 = var_0_0.Battle.BattleDataFunction.GetEnvironmentBehaviour(var_88_0).behaviour_list

	for iter_88_0, iter_88_1 in ipairs(var_88_1) do
		local var_88_2 = iter_88_1.type

		if var_88_2 == var_0_0.Battle.BattleConst.EnviroumentBehaviour.BUFF then
			local var_88_3 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_88_1.buff_id, 1, {})

			for iter_88_2, iter_88_3 in ipairs(var_88_3) do
				arg_88_0[#arg_88_0 + 1] = iter_88_3
			end
		elseif var_88_2 == var_0_0.Battle.BattleConst.EnviroumentBehaviour.SPAWN then
			local var_88_4 = iter_88_1.content and iter_88_1.content.alert and iter_88_1.content.alert.alert_fx

			table.insert(arg_88_0, var_88_4 and var_0_4.GetFXPath(var_88_4))

			local var_88_5 = iter_88_1.content and iter_88_1.content.child_prefab

			if var_88_5 then
				var_0_4.GetEnvironmentRes(arg_88_0, var_88_5)
			end
		elseif var_88_2 == var_0_0.Battle.BattleConst.EnviroumentBehaviour.PLAY_FX then
			arg_88_0[#arg_88_0 + 1] = var_0_4.GetFXPath(iter_88_1.FX_ID)
		end
	end
end

function var_0_4.GetMonsterRes(arg_89_0)
	local var_89_0 = {}
	local var_89_1 = var_0_4.GetEnemyResource(arg_89_0)

	for iter_89_0, iter_89_1 in ipairs(var_89_1) do
		var_89_0[#var_89_0 + 1] = iter_89_1
	end

	local var_89_2 = var_0_0.Battle.BattleDataFunction.GetMonsterTmpDataFromID(arg_89_0.monsterTemplateID)
	local var_89_3 = Clone(var_89_2.equipment_list)
	local var_89_4 = var_89_2.buff_list
	local var_89_5 = Clone(arg_89_0.buffList) or {}

	if arg_89_0.phase then
		for iter_89_2, iter_89_3 in ipairs(arg_89_0.phase) do
			if iter_89_3.addWeapon then
				for iter_89_4, iter_89_5 in ipairs(iter_89_3.addWeapon) do
					var_89_3[#var_89_3 + 1] = iter_89_5
				end
			end

			if iter_89_3.addRandomWeapon then
				for iter_89_6, iter_89_7 in ipairs(iter_89_3.addRandomWeapon) do
					for iter_89_8, iter_89_9 in ipairs(iter_89_7) do
						var_89_3[#var_89_3 + 1] = iter_89_9
					end
				end
			end

			if iter_89_3.addBuff then
				for iter_89_10, iter_89_11 in ipairs(iter_89_3.addBuff) do
					var_89_5[#var_89_5 + 1] = iter_89_11
				end
			end
		end
	end

	for iter_89_12, iter_89_13 in ipairs(var_89_4) do
		local var_89_6 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_89_13.ID, iter_89_13.LV, {})

		for iter_89_14, iter_89_15 in ipairs(var_89_6) do
			var_89_0[#var_89_0 + 1] = iter_89_15
		end
	end

	for iter_89_16, iter_89_17 in ipairs(var_89_5) do
		local var_89_7 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(iter_89_17, 1, {})

		for iter_89_18, iter_89_19 in ipairs(var_89_7) do
			var_89_0[#var_89_0 + 1] = iter_89_19
		end

		local var_89_8 = var_0_0.Battle.BattleDataFunction.GetBuffTemplate(iter_89_17, 1)

		for iter_89_20, iter_89_21 in pairs(var_89_8.effect_list) do
			local var_89_9 = iter_89_21.arg_list.skill_id

			if var_89_9 and var_0_0.Battle.BattleDataFunction.NeedSkillPainting(var_89_9) then
				var_89_0[#var_89_0 + 1] = var_0_4.GetPaintingPath(var_0_1.GetMonsterTmpDataFromID(arg_89_0.monsterTemplateID).icon)

				break
			end
		end
	end

	for iter_89_22, iter_89_23 in ipairs(var_89_3) do
		local var_89_10 = var_0_4.GetWeaponResource(iter_89_23)

		for iter_89_24, iter_89_25 in ipairs(var_89_10) do
			var_89_0[#var_89_0 + 1] = iter_89_25
		end
	end

	return var_89_0
end

function var_0_4.GetEquipSkinPreviewRes(arg_90_0)
	local var_90_0 = {}
	local var_90_1 = var_0_1.GetEquipSkinDataFromID(arg_90_0)

	for iter_90_0, iter_90_1 in ipairs(var_90_1.weapon_ids) do
		local var_90_2 = var_0_4.GetWeaponResource(iter_90_1)

		for iter_90_2, iter_90_3 in ipairs(var_90_2) do
			var_90_0[#var_90_0 + 1] = iter_90_3
		end
	end

	local function var_90_3(arg_91_0)
		if arg_91_0 ~= "" then
			var_90_0[#var_90_0 + 1] = var_0_4.GetBulletPath(arg_91_0)
		end
	end

	local var_90_4, var_90_5, var_90_6, var_90_7, var_90_8, var_90_9 = var_0_1.GetEquipSkin(arg_90_0)

	if _.any(EquipType.AirProtoEquipTypes, function(arg_92_0)
		return table.contains(var_90_1.equip_type, arg_92_0)
	end) then
		var_90_0[#var_90_0 + 1] = var_0_4.GetCharacterGoPath(var_90_4)
	else
		var_90_0[#var_90_0 + 1] = var_0_4.GetBulletPath(var_90_4)
	end

	var_90_3(var_90_5)
	var_90_3(var_90_6)
	var_90_3(var_90_7)

	if var_90_8 and var_90_8 ~= "" then
		var_90_0[#var_90_0 + 1] = var_0_4.GetFXPath(var_90_8)
	end

	if var_90_9 and var_90_9 ~= "" then
		var_90_0[#var_90_0 + 1] = var_0_4.GetFXPath(var_90_9)
	end

	return var_90_0
end

function var_0_4.GetEquipSkinBulletRes(arg_93_0)
	local var_93_0 = {}

	local function var_93_1(arg_94_0)
		if arg_94_0 ~= "" then
			var_93_0[#var_93_0 + 1] = var_0_4.GetBulletPath(arg_94_0)
		end
	end

	for iter_93_0, iter_93_1 in ipairs(var_0_1.GetEquipSkinGroupList(arg_93_0)) do
		local var_93_2, var_93_3, var_93_4, var_93_5 = var_0_1.GetEquipSkin(iter_93_1)
		local var_93_6 = var_0_1.GetEquipSkinDataFromID(iter_93_1)
		local var_93_7 = false

		for iter_93_2, iter_93_3 in ipairs(var_93_6.equip_type) do
			if table.contains(EquipType.AircraftSkinType, iter_93_3) then
				var_93_7 = true
			end
		end

		if var_93_7 then
			if var_93_2 ~= "" then
				var_93_0[#var_93_0 + 1] = var_0_4.GetCharacterGoPath(var_93_2)
			end
		else
			var_93_1(var_93_2)

			if var_93_6.mirror == 1 then
				var_93_0[#var_93_0 + 1] = var_0_4.GetBulletPath(var_93_2 .. var_0_0.Battle.BattleBulletUnit.MIRROR_RES)
			end
		end

		var_93_1(var_93_3)
		var_93_1(var_93_4)
		var_93_1(var_93_5)
	end

	return var_93_0
end

function var_0_4.GetAidUnitsRes(arg_95_0)
	local var_95_0 = {}

	for iter_95_0, iter_95_1 in ipairs(arg_95_0) do
		local var_95_1 = var_0_4.GetShipResource(iter_95_1.tmpID, nil, true)

		for iter_95_2, iter_95_3 in ipairs(iter_95_1.equipment) do
			if iter_95_3 ~= 0 then
				if iter_95_2 <= Ship.WEAPON_COUNT then
					local var_95_2 = var_0_1.GetWeaponDataFromID(iter_95_3).weapon_id

					for iter_95_4, iter_95_5 in ipairs(var_95_2) do
						local var_95_3 = var_0_4.GetWeaponResource(iter_95_5)

						for iter_95_6, iter_95_7 in ipairs(var_95_3) do
							table.insert(var_95_1, iter_95_7)
						end
					end
				else
					local var_95_4 = var_0_4.GetEquipResource(iter_95_3)

					for iter_95_8, iter_95_9 in ipairs(var_95_4) do
						table.insert(var_95_1, iter_95_9)
					end
				end
			end
		end

		for iter_95_10, iter_95_11 in ipairs(var_95_1) do
			table.insert(var_95_0, iter_95_11)
		end
	end

	return var_95_0
end

function var_0_4.GetSpWeaponResource(arg_96_0, arg_96_1)
	local var_96_0 = {}
	local var_96_1 = var_0_0.Battle.BattleDataFunction.GetSpWeaponDataFromID(arg_96_0).effect_id

	if var_96_1 ~= 0 then
		var_96_1 = arg_96_1 and var_0_0.Battle.BattleDataFunction.SkillTranform(arg_96_1, var_96_1) or var_96_1

		local var_96_2 = var_0_0.Battle.BattleDataFunction.GetResFromBuff(var_96_1, 1, {})

		for iter_96_0, iter_96_1 in ipairs(var_96_2) do
			var_96_0[#var_96_0 + 1] = iter_96_1
		end
	end

	return var_96_0
end
