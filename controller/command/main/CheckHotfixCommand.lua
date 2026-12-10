local var_0_0 = class("CheckHotfixCommand", pm.SimpleCommand)

local function var_0_1()
	local var_1_0 = getProxy(SettingsProxy)

	local function var_1_1()
		var_1_0.newVersionKickFlag = nil

		Application.Quit()
	end

	local var_1_2 = nowWorld()

	if var_1_2 then
		var_1_2.forceLock = true
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		modal = true,
		locked = true,
		hideNo = true,
		content = i18n("new_version_tip"),
		onYes = var_1_1,
		onClose = var_1_1
	})
end

function var_0_0.execute(arg_3_0, arg_3_1)
	local var_3_0 = arg_3_1:getBody().mediatorName

	if var_3_0 and (string.find(var_3_0, "Combat") or string.find(var_3_0, "Battle")) then
		return
	end

	local var_3_1 = getProxy(SettingsProxy)

	if var_3_1.newVersionKickFlag then
		originalPrint("new version kick on scene switch: " .. tostring(var_3_0))
		var_0_1()

		return
	end

	if PLATFORM_CODE == PLATFORM_US and VersionMgr.Inst:OnProxyUsing() then
		return
	end

	local var_3_2 = BundleWizard.Inst:GetGroupMgr("DEFAULT_RES")

	if var_3_2.CurrentVersion.Major > 0 and (not var_3_1.lastRequestVersionTime or Time.realtimeSinceStartup - var_3_1.lastRequestVersionTime > 1800) then
		var_3_1.lastRequestVersionTime = Time.realtimeSinceStartup

		pg.UIMgr.GetInstance():LoadingOn()

		local var_3_3 = true

		VersionMgr.Inst:FetchVersion(function(arg_4_0)
			pg.UIMgr.GetInstance():LoadingOff()

			var_3_3 = false

			if arg_4_0.Major > var_3_2.CurrentVersion.Major or arg_4_0.Major == var_3_2.CurrentVersion.Major and arg_4_0.Minor > var_3_2.CurrentVersion.Minor or arg_4_0.Major == var_3_2.CurrentVersion.Major and arg_4_0.Minor == var_3_2.CurrentVersion.Minor and arg_4_0.Build > var_3_2.CurrentVersion.Build then
				var_0_1()
			end
		end)
		LeanTween.delayedCall(3, System.Action(function()
			if var_3_3 then
				pg.UIMgr.GetInstance():LoadingOff()
			end
		end))
	end

	if var_3_0 and string.find(var_3_0, "LoginMediator") then
		var_3_1.lastRequestVersionTime = nil
	end
end

return var_0_0
