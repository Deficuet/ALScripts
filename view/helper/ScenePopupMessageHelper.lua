local var_0_0 = class("ScenePopupMessageHelper")
local var_0_1 = "popup_message:%s:%s:%s:%s"
local var_0_2
local var_0_3
local var_0_4

local function var_0_5(arg_1_0)
	local var_1_0, var_1_1 = unpack(arg_1_0)

	return table.concat(var_1_0, "-") .. "_" .. table.concat(var_1_1, "-")
end

local function var_0_6(arg_2_0, arg_2_1)
	return string.format(var_0_1, PLATFORM_CODE, arg_2_0, arg_2_1.id, arg_2_1.startKey)
end

local function var_0_7(arg_3_0, arg_3_1)
	local var_3_0 = {}
	local var_3_1 = math.huge

	for iter_3_0, iter_3_1 in ipairs(pg.popup_message.get_id_list_by_trigger[1] or {}) do
		local var_3_2 = pg.popup_message[iter_3_1]

		if table.contains(var_3_2.effective_platform, PLATFORM) then
			local var_3_3 = arg_3_0:parseTimeFromConfig(var_3_2.time[1])
			local var_3_4 = arg_3_0:parseTimeFromConfig(var_3_2.time[2])

			if arg_3_1 < var_3_3 then
				var_3_1 = math.min(var_3_1, var_3_3)
			elseif arg_3_1 <= var_3_4 then
				var_3_1 = math.min(var_3_1, var_3_4 + 1)

				local var_3_5 = {
					id = iter_3_1,
					startKey = var_0_5(var_3_2.time[1]),
					frequency = var_3_2.tip_frequency,
					text = var_3_2.text
				}
				local var_3_6 = {}

				for iter_3_2, iter_3_3 in ipairs(var_3_2.effective_scene) do
					if not var_3_6[iter_3_3] then
						var_3_6[iter_3_3] = true
						var_3_0[iter_3_3] = var_3_0[iter_3_3] or {}

						table.insert(var_3_0[iter_3_3], var_3_5)
					end
				end
			end
		end
	end

	for iter_3_4, iter_3_5 in pairs(var_3_0) do
		table.sort(iter_3_5, CompareFuncs({
			function(arg_4_0)
				return arg_4_0.id
			end
		}))
	end

	return var_3_0, var_3_1
end

local function var_0_8(arg_5_0, arg_5_1, arg_5_2)
	if not var_0_2 or arg_5_2 < var_0_3 or arg_5_2 >= var_0_4 then
		var_0_2, var_0_4 = var_0_7(arg_5_1, arg_5_2)
		var_0_3 = arg_5_2
	end

	return var_0_2[arg_5_0]
end

function var_0_0.OnSceneLoaded(arg_6_0)
	if not arg_6_0 then
		return
	end

	local var_6_0 = getProxy(ContextProxy)

	if not var_6_0 or var_6_0:getCurrentContext() ~= arg_6_0 then
		return
	end

	local var_6_1 = getProxy(UserProxy)
	local var_6_2 = var_6_1 and var_6_1:GetLoginedFlag() and var_6_1:getRawData()

	if not var_6_2 or not var_6_2.uid or var_6_2.uid == 0 then
		return
	end

	local var_6_3 = pg.TimeMgr.GetInstance()
	local var_6_4 = var_6_3:GetServerTime()
	local var_6_5 = var_0_8(arg_6_0.scene, var_6_3, var_6_4)

	if not var_6_5 then
		return
	end

	local var_6_6 = pg.MsgboxMgr.GetInstance()
	local var_6_7 = pg.NewStyleMsgboxMgr.GetInstance().showList

	if var_6_6.enable or var_6_6.locked or var_6_7 and #var_6_7 > 0 then
		return
	end

	for iter_6_0, iter_6_1 in ipairs(var_6_5) do
		local var_6_8 = var_0_6(var_6_2.uid, iter_6_1)
		local var_6_9 = tonumber(PlayerPrefs.GetString(var_6_8, ""))

		if not var_6_9 or iter_6_1.frequency == 2 and not var_6_3:IsSameDay(var_6_9, var_6_4) then
			var_6_6:ShowMsgBox({
				modal = false,
				hideNo = true,
				hideYes = false,
				hideClose = false,
				type = MSGBOX_TYPE_HELP,
				helps = {
					{
						info = iter_6_1.text
					},
					helpSize = {
						y = 350
					},
					helpPos = {
						y = 20
					}
				}
			})
			PlayerPrefs.SetString(var_6_8, tostring(var_6_4))
			PlayerPrefs.Save()

			return
		end
	end
end

return var_0_0
