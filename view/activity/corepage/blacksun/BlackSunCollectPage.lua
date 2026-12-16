local var_0_0 = class("BlackSunCollectPage", import("view.activity.CorePage.ShadowCity.ShadowCityCollectPage"))

function var_0_0.OnInit(arg_1_0)
	var_0_0.super.OnInit(arg_1_0)

	arg_1_0.msgBox = BlackSunCollectMsgBox.New(arg_1_0._tf, arg_1_0.event)
end

function var_0_0.GetTogglesDropTypes(arg_2_0)
	return {
		DROP_TYPE_SHIP,
		DROP_TYPE_EQUIPMENT_SKIN,
		{
			DROP_TYPE_FURNITURE,
			DROP_TYPE_VITEM,
			DROP_TYPE_ICON_FRAME
		}
	}
end

function var_0_0.UpdatePage(arg_3_0, arg_3_1)
	var_0_0.super.super.UpdatePage(arg_3_0, arg_3_1)
	setActive(arg_3_0.itemPanel:Find("full_scroll_bar"), false)
end

function var_0_0.OnUpdateItem(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0.showDataList[arg_4_1 + 1]
	local var_4_1 = arg_4_2:Find("icon_mask/icon")
	local var_4_2 = {
		type = var_4_0.config.type,
		id = var_4_0.config.drop_id
	}

	updateDrop(var_4_1, var_4_2)
	onButton(arg_4_0, var_4_1, function()
		arg_4_0:OnClickItem(var_4_0)
	end, SFX_PANEL)
	changeToScrollText(arg_4_2:Find("name_mask/name"), Drop.New({
		type = var_4_0.config.type,
		id = var_4_0.config.drop_id
	}):getName())

	if var_4_2.type == DROP_TYPE_SHIP and var_4_2.id ~= 801101 then
		local var_4_3 = Ship.getGroupIdByConfigId(var_4_0.config.drop_id)

		var_4_0.count = #getProxy(BayProxy):findShipsByGroup(var_4_3)

		setActive(arg_4_2:Find("got"), var_4_0.count >= 1)
	else
		setActive(arg_4_2:Find("got"), var_4_0.config.count > 0 and var_4_0.count >= var_4_0.config.count)
	end

	arg_4_0:RefreshCountText(var_4_0, arg_4_2)

	local var_4_4 = var_4_0.count > 0 and var_4_0.count >= var_4_0.config.count

	GetOrAddComponent(arg_4_2:Find("owner"), typeof(CanvasGroup)).alpha = var_4_4 and 0.5 or 1

	setActive(arg_4_2:Find("new"), var_4_0.config.is_new == "1")
end

function var_0_0.BuildDatas(arg_6_0)
	local var_6_0 = pg.activity_limit_item_guide.get_id_list_by_activity[arg_6_0.activity.id] or {}

	arg_6_0.dataList = {}

	for iter_6_0, iter_6_1 in ipairs(var_6_0) do
		local var_6_1 = {
			id = iter_6_1
		}

		var_6_1.config = arg_6_0.guideConfig[var_6_1.id]
		var_6_1.count = arg_6_0.activity:getKVPList(1, var_6_1.id)

		if var_6_1.config.count_storage == 1 then
			var_6_1.count = Drop.New({
				type = var_6_1.config.type,
				id = var_6_1.config.drop_id
			}):getOwnedCount()
		end

		if var_6_1.config.drop_id == 801101 then
			var_6_1.count = 0

			local var_6_2 = Ship.getGroupIdByConfigId(var_6_1.config.drop_id)
			local var_6_3 = getProxy(BayProxy):findShipsByGroup(var_6_2)

			for iter_6_2, iter_6_3 in ipairs(var_6_3) do
				if not iter_6_3:isActivityNpc() then
					var_6_1.count = var_6_1.count + 1
				end
			end
		end

		table.insert(arg_6_0.dataList, var_6_1)
	end
end

return var_0_0
