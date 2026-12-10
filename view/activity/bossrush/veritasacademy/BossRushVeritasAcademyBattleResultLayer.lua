local var_0_0 = class("BossRushVeritasAcademyBattleResultLayer", import("view.activity.BossRush.EscapeManor.BossRushEscapeManorBattleResultLayer"))

function var_0_0.getUIName(arg_1_0)
	return "BattleResultBossRushVeritasAcademyEXUI"
end

function var_0_0.didEnter(arg_2_0)
	pg.UIMgr.GetInstance():BlurPanel(arg_2_0._tf)

	local var_2_0 = arg_2_0.contextData.seriesData

	onButton(arg_2_0, arg_2_0._tf:Find("Confirm"), function()
		arg_2_0:emit(BossRushBattleResultMediator.ON_SETTLE)
	end, SFX_PANEL)
	setText(arg_2_0._tf:Find("Confirm/Text"), i18n("battle_result_confirm"))

	local var_2_1 = var_2_0 and var_2_0:GetFinalResults() or {}
	local var_2_2 = var_2_0 and var_2_0:GetEXScores()
	local var_2_3 = 0

	arg_2_0.retPaintings = {}

	_.each(_.range(#var_2_2), function(arg_4_0)
		local var_4_0 = arg_2_0._tf:Find("Paintings"):GetChild(arg_4_0 - 1)
		local var_4_1 = var_4_0:Find("content/text")
		local var_4_2 = var_4_0:Find("content/desc")
		local var_4_3 = var_4_0:Find("mask/painting")

		setActive(var_4_0, arg_4_0 <= #var_2_2)

		if arg_4_0 > #var_2_2 then
			return
		end

		setText(var_4_1, var_2_2[arg_4_0])
		setText(var_4_2, i18n("series_enemy_score") .. " ")

		var_2_3 = var_2_3 + var_2_2[arg_4_0]

		local var_4_4, var_4_5 = (function()
			local var_5_0 = var_2_1[arg_4_0]

			if not var_5_0 then
				return
			end

			local var_5_1 = (function()
				if var_5_0.mvp ~= 0 then
					return var_5_0.mvp
				end

				return var_5_0.newShips[1] and var_5_0.newShips[1].id or nil
			end)()

			if not var_5_1 then
				return
			end

			local var_5_2 = getProxy(BayProxy):RawGetShipById(var_5_1)

			if not var_5_2 then
				return
			end

			return var_5_2:getPainting(), var_5_2
		end)()

		var_4_4 = var_4_4 or "changdao"

		arg_2_0:setPainting(var_4_3, var_4_4, var_4_5)
		table.insert(arg_2_0.retPaintings, {
			var_4_3,
			var_4_4
		})
	end)
	setText(arg_2_0._tf:Find("TotalScore/Text"), var_2_3)
	arg_2_0:loadUI()
end

function var_0_0.setPainting(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	arg_7_0._loader:GetPaintingPrefab({
		arg_7_1,
		arg_7_2,
		"biandui",
		[6] = arg_7_3 and {
			skinID = arg_7_3:getSkinId()
		}
	}, true, arg_7_4)
end

return var_0_0
