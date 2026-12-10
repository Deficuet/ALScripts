pg = pg or {}
pg.DynamicBgMgr = singletonClass("DynamicBgMgr")

local var_0_0 = pg.DynamicBgMgr

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0)
	arg_2_0.cache = {}
end

function var_0_0.LoadBg(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6)
	local var_3_0 = "bg/star_level_bg_" .. arg_3_2
	local var_3_1 = "ui/star_level_bg_" .. arg_3_2
	local var_3_2 = arg_3_1:getUIName()

	arg_3_0:ClearBg(var_3_2)

	if checkABExist(var_3_1) then
		arg_3_0.cache[var_3_2] = arg_3_0:GetLoader():GetPrefab(var_3_1, "", true, function(arg_4_0)
			setActive(arg_3_4, false)
			setParent(arg_4_0, arg_3_3, false)
			setActive(arg_4_0, false)
			setActive(arg_4_0, true)

			local var_4_0 = arg_4_0:GetComponent(typeof(CriManaEffectUI))

			if var_4_0 then
				var_4_0.renderMode = CriWare.CriManaMovieMaterialBase.RenderMode.Always

				var_4_0:Pause(false)
			else
				tf(arg_4_0).anchorMin = Vector2(0, 0)
				tf(arg_4_0).anchorMax = Vector2(1, 1)
				tf(arg_4_0).offsetMin = Vector2(0, 0)
				tf(arg_4_0).offsetMax = Vector2(0, 0)
			end

			existCall(arg_3_5, arg_4_0)
		end)
	else
		arg_3_0.cache[var_3_2] = arg_3_0:GetLoader():GetAsset(var_3_0, "", typeof(Sprite), true, function(arg_5_0)
			setActive(arg_3_4, true)
			setImageSprite(arg_3_4, arg_5_0)

			arg_3_0.cache[var_3_2] = {
				path = var_3_0,
				staticBgTf = arg_3_4,
				sp = arg_5_0
			}

			existCall(arg_3_6, arg_5_0)
		end)
	end
end

function var_0_0.ClearBg(arg_6_0, arg_6_1)
	if not arg_6_0.cache[arg_6_1] then
		return
	end

	if isa(arg_6_0.cache[arg_6_1], GetPrefabRequestPackage) and arg_6_0.cache[arg_6_1].target then
		local var_6_0 = arg_6_0.cache[arg_6_1].target:GetComponent(typeof(CriManaEffectUI))

		if var_6_0 then
			var_6_0:Pause(true)
		end
	end

	arg_6_0:GetLoader():CancelRequest(arg_6_0.cache[arg_6_1])

	arg_6_0.cache[arg_6_1] = nil
end
