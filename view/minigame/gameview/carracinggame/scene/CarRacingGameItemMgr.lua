local var_0_0 = class("CarRacingGameItemMgr")

var_0_0.HIT_ITEM = "CarRacingGameItemMgr:HIT_ITEM"

local var_0_1 = 2

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._data = arg_1_2
	arg_1_0._event = arg_1_3
	arg_1_0.roads = arg_1_2:GetRoadList()
	arg_1_0.items = arg_1_2:GetItemList()
	arg_1_0._grids = {}
	arg_1_0._itemRoads = {}
	arg_1_0._hitTimes = {}
	arg_1_0._reloadTimes = {}
	arg_1_0._nextKinds = {}
	arg_1_0._weights = {}

	for iter_1_0, iter_1_1 in ipairs(CarRacingGameConst.OBSTACLE_CONFIG) do
		table.insert(arg_1_0._weights, {
			iter_1_0,
			iter_1_1.obstacle_weight
		})
	end
end

function var_0_0.Prepare(arg_2_0)
	arg_2_0:Clear()

	local var_2_0 = CarRacingGameConst.ITEM_SIZE

	for iter_2_0, iter_2_1 in ipairs(arg_2_0.roads) do
		arg_2_0._grids[iter_2_0] = {
			count = math.floor(iter_2_1.target / var_2_0),
			occupied = {}
		}

		for iter_2_2, iter_2_3 in ipairs(CarRacingGameConst.CAR_CONFIG[iter_2_0].obstacle_coordinate) do
			if iter_2_3[1] ~= nil then
				arg_2_0:MakeItem(iter_2_0, iter_2_3[1], CarRacingGameHelper.GetGridIndex(iter_2_3[2], var_2_0))
			end
		end

		arg_2_0:ScheduleReload(iter_2_0)
	end
end

function var_0_0.ScheduleReload(arg_3_0, arg_3_1, arg_3_2)
	local var_3_0 = CarRacingGameHelper.WeightRandom(arg_3_0._weights)
	local var_3_1 = CarRacingGameConst.OBSTACLE_CONFIG[var_3_0]

	arg_3_0._nextKinds[arg_3_1] = var_3_0
	arg_3_0._reloadTimes[arg_3_1] = CarRacingGameHelper.RandomRange(arg_3_2 or var_3_1.obstacle_reload)
end

function var_0_0.CanSpawnAt(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0._grids[arg_4_1]

	if arg_4_2 < 1 or arg_4_2 >= var_4_0.count or var_4_0.occupied[arg_4_2] then
		return false
	end

	local var_4_1 = CarRacingGameConst.ITEM_SIZE

	return CarRacingGameHelper.GetGridPosition(arg_4_2, var_4_1) - arg_4_0.roads[arg_4_1]:GetCarItemDistance() >= var_0_1 * var_4_1
end

function var_0_0.GetEmptyGrid(arg_5_0, arg_5_1)
	local var_5_0 = {}
	local var_5_1 = arg_5_0._grids[arg_5_1]

	for iter_5_0 = 1, var_5_1.count - 1 do
		if arg_5_0:CanSpawnAt(arg_5_1, iter_5_0) then
			table.insert(var_5_0, iter_5_0)
		end
	end

	if #var_5_0 == 0 then
		return
	end

	return var_5_0[math.random(1, #var_5_0)]
end

function var_0_0.MakeItem(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	local var_6_0 = arg_6_0.roads[arg_6_1]
	local var_6_1 = CarRacingGameConst.CAR_CONFIG[arg_6_1]

	if var_6_0.car:IsFinished() or #arg_6_0.items[arg_6_1] >= var_6_1.obstacle_num_max then
		return
	end

	if not arg_6_0:CanSpawnAt(arg_6_1, arg_6_3) then
		return
	end

	local var_6_2 = CarRacingGameItem.New(arg_6_2, arg_6_0._data, function(arg_7_0)
		arg_6_0:RecycleItem(arg_7_0)
	end)
	local var_6_3 = CarRacingGameHelper.GetGridPosition(arg_6_3, CarRacingGameConst.ITEM_SIZE)

	var_6_2:SetParent(var_6_0:GetItemTF())
	var_6_2:SetPosition(var_6_3)

	arg_6_0._grids[arg_6_1].occupied[arg_6_3] = var_6_2
	arg_6_0._itemRoads[var_6_2] = arg_6_1

	arg_6_0._data:AddItemList(arg_6_1, var_6_2)

	return var_6_2
end

function var_0_0.RecycleItem(arg_8_0, arg_8_1)
	local var_8_0 = arg_8_0._itemRoads[arg_8_1]

	if not var_8_0 then
		return
	end

	local var_8_1 = CarRacingGameHelper.GetGridIndex(arg_8_1:GetDistance(), CarRacingGameConst.ITEM_SIZE)

	arg_8_0._grids[var_8_0].occupied[var_8_1] = nil
	arg_8_0._itemRoads[arg_8_1] = nil
	arg_8_0._hitTimes[arg_8_1] = nil

	arg_8_0._data:AddClearItemCnt()
	arg_8_0._data:RemoveItem(var_8_0, arg_8_1)
	arg_8_0:ScheduleReload(var_8_0, arg_8_1:getConfig("obstacle_reload"))
	arg_8_1:Dispose()
end

function var_0_0.CheckCollision(arg_9_0, arg_9_1)
	local var_9_0 = arg_9_0.roads[arg_9_1].car
	local var_9_1 = arg_9_0._data:GetCollisionItem(var_9_0)

	if not var_9_1 then
		return
	end

	var_9_1:SetState(CarRacingGameItem.State.hit)

	arg_9_0._hitTimes[var_9_1] = math.max(var_9_1:GetStopTime(), 0)

	arg_9_0._event(var_0_0.HIT_ITEM, {
		car = var_9_0,
		item = var_9_1
	})

	if arg_9_0._hitTimes[var_9_1] == 0 then
		arg_9_0:RecycleItem(var_9_1)
	end
end

function var_0_0.TryReloadItem(arg_10_0, arg_10_1)
	if CarRacingGameConst.CAR_CONFIG[arg_10_1].obstacle_num_max <= #arg_10_0.items[arg_10_1] or arg_10_0._reloadTimes[arg_10_1] > 0 then
		return
	end

	local var_10_0 = arg_10_0:GetEmptyGrid(arg_10_1)

	if not var_10_0 then
		return
	end

	if arg_10_0:MakeItem(arg_10_1, arg_10_0._nextKinds[arg_10_1], var_10_0) then
		arg_10_0:ScheduleReload(arg_10_1)
	end
end

function var_0_0.Step(arg_11_0, arg_11_1)
	if arg_11_1 <= 0 then
		return
	end

	for iter_11_0, iter_11_1 in ipairs(arg_11_0.roads) do
		local var_11_0 = iter_11_1.car:IsFinished()

		if not var_11_0 then
			arg_11_0._reloadTimes[iter_11_0] = math.max(arg_11_0._reloadTimes[iter_11_0] - arg_11_1, 0)
		end

		local var_11_1 = arg_11_0.items[iter_11_0]

		for iter_11_2 = #var_11_1, 1, -1 do
			local var_11_2 = var_11_1[iter_11_2]
			local var_11_3 = arg_11_0._hitTimes[var_11_2]

			if var_11_0 then
				arg_11_0:RecycleItem(var_11_2)
			elseif var_11_3 then
				arg_11_0._hitTimes[var_11_2] = var_11_3 - arg_11_1

				if arg_11_0._hitTimes[var_11_2] <= 0 then
					arg_11_0:RecycleItem(var_11_2)
				end
			end
		end

		if not var_11_0 then
			arg_11_0:CheckCollision(iter_11_0)
			arg_11_0:TryReloadItem(iter_11_0)
		end
	end
end

function var_0_0.Clear(arg_12_0)
	for iter_12_0, iter_12_1 in ipairs(arg_12_0.items) do
		for iter_12_2 = #iter_12_1, 1, -1 do
			local var_12_0 = iter_12_1[iter_12_2]

			arg_12_0._data:RemoveItem(iter_12_0, var_12_0)
			var_12_0:Dispose()
		end
	end

	arg_12_0._grids = {}
	arg_12_0._itemRoads = {}
	arg_12_0._hitTimes = {}
	arg_12_0._reloadTimes = {}
	arg_12_0._nextKinds = {}
end

function var_0_0.Dispose(arg_13_0)
	if arg_13_0._disposed then
		return
	end

	arg_13_0:Clear()

	arg_13_0._disposed = true
	arg_13_0.roads = nil
	arg_13_0.items = nil
	arg_13_0._data = nil
	arg_13_0._event = nil
end

return var_0_0
