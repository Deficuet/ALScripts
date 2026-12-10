pg = pg or {}
pg.ClickEffectMgr = singletonClass("ClickEffectMgr")

local var_0_0 = pg.ClickEffectMgr

var_0_0.CONFIG = {
	NORMAL = {
		"ui",
		"clickeffect"
	},
	DORM3D = {
		"ui",
		"clickeffectdorm"
	}
}

function var_0_0.Init(arg_1_0, arg_1_1)
	print("initializing click effect manager...")

	arg_1_0.OverlayCamera = tf(GameObject.Find("OverlayCamera"))
	arg_1_0.OverlayEffect = arg_1_0.OverlayCamera:Find("Overlay/UIEffect")
	arg_1_0.OverlayEffectClickCom = arg_1_0.OverlayEffect:GetComponent("ClickEffectBehaviour")

	arg_1_0.OverlayEffectClickCom:Init(arg_1_0.OverlayCamera:GetComponent("Camera"), arg_1_0.OverlayEffect)

	arg_1_0.effectClick = nil
	arg_1_0.effectDic = {}

	arg_1_0:UpdateTouchEffect()
	arg_1_0:SetClickEffect("NORMAL", nil, nil, arg_1_1)
end

function var_0_0.UpdateTouchEffect(arg_2_0)
	local var_2_0 = SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowTouchEffect)

	SetActive(arg_2_0.OverlayEffect, var_2_0)
end

function var_0_0.ClearClickEffect(arg_3_0)
	if arg_3_0.clickEffect then
		arg_3_0.OverlayEffectClickCom:UnRegisterEffect()
		SetActive(arg_3_0.clickEffect, false)

		arg_3_0.clickEffect = nil
	end
end

function var_0_0.SetClickEffect(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	if not arg_4_0.CONFIG[arg_4_1] then
		return
	end

	local var_4_0 = arg_4_0.CONFIG[arg_4_1][1]
	local var_4_1 = arg_4_0.CONFIG[arg_4_1][2]

	arg_4_0:ClearClickEffect()

	arg_4_0.clickEffect = arg_4_0.effectDic[var_4_1]

	local function var_4_2()
		arg_4_0.OverlayEffectClickCom:RegisterEffect(arg_4_0.clickEffect, arg_4_2, arg_4_3)

		if arg_4_4 then
			arg_4_4()
		end
	end

	if arg_4_0.clickEffect then
		var_4_2()
	else
		LoadAnyAsync(var_4_0 .. "/" .. var_4_1, "", typeof(GameObject), function(arg_6_0)
			arg_4_0.effectDic[var_4_1] = go(arg_6_0)

			setParent(arg_4_0.effectDic[var_4_1], arg_4_0.OverlayEffect)

			arg_4_0.clickEffect = arg_4_0.effectDic[var_4_1]

			var_4_2()
		end)
	end
end
