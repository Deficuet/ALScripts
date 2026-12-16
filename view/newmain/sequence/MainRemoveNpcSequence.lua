local var_0_0 = class("MainRemoveNpcSequence")

function var_0_0.Execute(arg_1_0, arg_1_1)
	local var_1_0 = getProxy(BayProxy)

	if not var_1_0.isClearNpc then
		local var_1_1 = getProxy(ActivityProxy)

		for iter_1_0, iter_1_1 in pairs(var_1_0:getRawData()) do
			if iter_1_1:isActivityNpc() and not var_1_1:IsActivityNotEnd(iter_1_1.activityNpc) then
				local var_1_2 = iter_1_1:clone()

				arg_1_0:UnloadEquipments(var_1_2)
				arg_1_0:CheckChapters(var_1_2)
				arg_1_0:CheckFormations(var_1_2)
				arg_1_0:CheckNavTactics(var_1_2)
				arg_1_0:CheckFlagShip(var_1_2)
				var_1_0:removeShipById(var_1_2.id)

				var_1_0.isClearNpc = true
			end
		end
	end

	arg_1_1()
end

function var_0_0.CheckFlagShip(arg_2_0, arg_2_1)
	arg_2_0:RemoveNpcFromRandomFlagShips(arg_2_1)
	arg_2_0:RemoveNpcFromFlagShips(arg_2_1)
end

function var_0_0.RemoveNpcFromRandomFlagShips(arg_3_0, arg_3_1)
	local var_3_0 = getProxy(SettingsProxy):GetRandomFlagShipList()
	local var_3_1 = {}

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		local var_3_2, var_3_3 = ShipPhantom.UnpackMark(iter_3_1)

		if var_3_2 ~= arg_3_1.id then
			table.insert(var_3_1, iter_3_1)
		end
	end

	getProxy(SettingsProxy):UpdateRandomFlagShipList(var_3_1)
end

function GetMinIdShip()
	local var_4_0 = getProxy(BayProxy):getRawData()
	local var_4_1 = math.huge

	for iter_4_0, iter_4_1 in pairs(var_4_0) do
		if var_4_1 > iter_4_1.id then
			var_4_1 = iter_4_1.id
		end
	end

	return var_4_1
end

function var_0_0.RemoveNpcFromFlagShips(arg_5_0, arg_5_1)
	local var_5_0 = getProxy(PlayerProxy):getRawData()
	local var_5_1 = var_5_0:GetCharacters()
	local var_5_2 = {}
	local var_5_3 = 0

	for iter_5_0, iter_5_1 in ipairs(var_5_1) do
		if iter_5_1 == arg_5_1.id then
			var_5_3 = iter_5_0
		else
			table.insert(var_5_2, iter_5_1)
		end
	end

	if var_5_3 > 0 and #var_5_2 == 0 then
		local var_5_4 = GetMinIdShip()

		table.insert(var_5_2, var_5_3, var_5_4)
	end

	var_5_0:UpdateCharacters(var_5_2)
end

function var_0_0.UnloadEquipments(arg_6_0, arg_6_1)
	local var_6_0 = getProxy(EquipmentProxy)
	local var_6_1 = arg_6_1.equipments

	for iter_6_0, iter_6_1 in pairs(var_6_1) do
		if iter_6_1 then
			arg_6_1:updateEquip(iter_6_0, nil)
			var_6_0:addEquipmentById(iter_6_1.id, 1)
		end

		if arg_6_1:getEquipSkin(iter_6_0) ~= 0 then
			arg_6_1:updateEquipmentSkin(iter_6_0, 0)
			var_6_0:addEquipmentSkin(iter_6_1.skinId, 1)
		end
	end

	local var_6_2 = arg_6_1:GetSpWeapon()

	if var_6_2 then
		arg_6_1:UpdateSpWeapon(nil)
		var_6_0:AddSpWeapon(var_6_2)
	end
end

function var_0_0.CheckChapters(arg_7_0, arg_7_1)
	local var_7_0 = getProxy(ChapterProxy):getActiveChapter()

	if var_7_0 then
		local var_7_1 = var_7_0.fleets

		for iter_7_0, iter_7_1 in pairs(var_7_1) do
			if iter_7_1:containsShip(arg_7_1.id) then
				pg.m02:sendNotification(GAME.CHAPTER_OP, {
					type = ChapterConst.OpRetreat
				})

				break
			end
		end
	end
end

function var_0_0.CheckFormations(arg_8_0, arg_8_1)
	local var_8_0 = getProxy(FleetProxy)
	local var_8_1 = var_8_0:getData()

	for iter_8_0, iter_8_1 in pairs(var_8_1) do
		if iter_8_1:containShip(arg_8_1) then
			iter_8_1:removeShip(arg_8_1)
			var_8_0:updateFleet(iter_8_1)
		end
	end
end

function var_0_0.CheckNavTactics(arg_9_0, arg_9_1)
	local var_9_0 = getProxy(NavalAcademyProxy)
	local var_9_1 = var_9_0:getStudents()

	for iter_9_0, iter_9_1 in ipairs(var_9_1) do
		if iter_9_1.shipId == arg_9_1.id then
			var_9_0:deleteStudent(iter_9_1.id)

			break
		end
	end
end

return var_0_0
