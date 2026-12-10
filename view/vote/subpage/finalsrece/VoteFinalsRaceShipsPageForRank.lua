local var_0_0 = class("VoteFinalsRaceShipsPageForRank", import(".VoteFinalsRaceShipsPage"))

function var_0_0.getUIName(arg_1_0)
	return "FinalsRaceShipsRank"
end

function var_0_0.UpdateTop3(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	var_0_0.super.UpdateTop3(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	setText(arg_2_0.num1TF:Find("Text"), i18n("vote_lable_ship_votes", arg_2_1 and arg_2_0.voteGroup:GetVotes(arg_2_1) or 0))
end

function var_0_0.LoadPainting(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0._loader:GetPaintingPrefab({
		arg_3_1,
		arg_3_2,
		"pifu"
	}, true, function()
		table.insert(arg_3_0.loadedPaintings, {
			tr = arg_3_1,
			painting = arg_3_2
		})
	end)
end

return var_0_0
