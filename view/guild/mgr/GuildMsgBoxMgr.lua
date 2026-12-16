pg = pg or {}
pg.GuildMsgBoxMgr = singletonClass("GuildMsgBoxMgr")

local var_0_0 = pg.GuildMsgBoxMgr

var_0_0.UI_PATH = "ui/GuildMsgBoxUI"

function var_0_0.Init(arg_1_0, arg_1_1)
	pg.UIMgr.GetInstance():LoadingOn()
	seriesAsync({
		function(arg_2_0)
			SplitPackConst.DownloadByLuaArr({
				var_0_0.UI_PATH
			}, arg_2_0)
		end,
		function()
			LoadAnyAsync("ui/GuildMsgBoxUI", "", typeof(GameObject), function(arg_4_0)
				if IsNil(arg_4_0) then
					warning("GuildMsgBoxMgr: load " .. var_0_0.UI_PATH .. " failed")
					pg.UIMgr.GetInstance():LoadingOff()

					return
				end

				pg.DelegateInfo.New(arg_1_0)

				arg_1_0._go = arg_4_0

				arg_1_0._go:SetActive(false)

				arg_1_0._tf = arg_1_0._go.transform
				arg_1_0.UIOverlay = GameObject.Find("Overlay/UIOverlay")

				arg_1_0._go.transform:SetParent(arg_1_0.UIOverlay.transform, false)

				arg_1_0.confirmBtn = findTF(arg_1_0._go, "frame/confirm_btn")
				arg_1_0.cancelBtn = findTF(arg_1_0._go, "frame/cancel_btn")

				setText(arg_1_0.cancelBtn:Find("Text"), i18n("text_iknow"))
				setText(arg_1_0.confirmBtn:Find("Text"), i18n("text_forward"))

				arg_1_0.contextTxt = findTF(arg_1_0._go, "frame/content/Text"):GetComponent(typeof(Text))

				pg.UIMgr.GetInstance():LoadingOff()

				arg_1_0.isInited = true

				if arg_1_1 then
					arg_1_1()
				end
			end)
		end
	})
end

function var_0_0.Notification(arg_5_0, arg_5_1)
	assert(arg_5_1.condition)

	if arg_5_1.condition() then
		if not arg_5_0.isInited then
			arg_5_0:Init(function()
				arg_5_0:RefreshView(arg_5_1)
			end)
		else
			arg_5_0:RefreshView(arg_5_1)
		end
	elseif arg_5_1.OnNo then
		arg_5_1.OnNo()
	end
end

function var_0_0.RefreshView(arg_7_0, arg_7_1)
	arg_7_0.settings = arg_7_1

	setActive(arg_7_0._tf, true)

	arg_7_0.contextTxt.text = arg_7_1.content or ""

	onButton(arg_7_0, arg_7_0.confirmBtn, function()
		if arg_7_1.OnYes then
			arg_7_1.OnYes()
		end

		arg_7_0:Close()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.cancelBtn, function()
		if arg_7_1.OnNo then
			arg_7_1.OnNo()
		end

		arg_7_0:Hide()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0._tf, function()
		if arg_7_1.OnNo then
			arg_7_1.OnNo()
		end

		arg_7_0:Hide()
	end, SFX_PANEL)
	onButton(arg_7_0, findTF(arg_7_0._go, "frame/close"), function()
		if arg_7_1.OnNo then
			arg_7_1.OnNo()
		end

		arg_7_0:Hide()
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():BlurPanel(arg_7_0._tf, {
		blurCamList = arg_7_1.blurCamList
	})
	arg_7_0._tf:SetAsLastSibling()
end

function var_0_0.Close(arg_12_0)
	if arg_12_0._tf and isActive(arg_12_0._tf) then
		arg_12_0.settings = nil

		pg.UIMgr.GetInstance():UnOverlayPanel(arg_12_0._tf, arg_12_0.UIOverlay)
		setActive(arg_12_0._tf, false)
	end
end

function var_0_0.Hide(arg_13_0)
	if arg_13_0._tf and isActive(arg_13_0._tf) and arg_13_0.settings.OnHide then
		arg_13_0.settings.OnHide()
	end

	arg_13_0:Close()
end

function var_0_0.Destroy(arg_14_0)
	if arg_14_0.isInited then
		pg.DelegateInfo.Dispose(arg_14_0)

		arg_14_0.isInited = nil

		Destroy(arg_14_0._go)
	end
end

function var_0_0.NotificationForGuildEvent(arg_15_0, arg_15_1)
	local var_15_0 = getProxy(GuildProxy):getRawData()

	if var_15_0 then
		local var_15_1 = var_15_0:GetActiveWeeklyTask()

		if var_15_1 and arg_15_1.id == var_15_1:GetPresonTaskId() then
			arg_15_0:Notification({
				condition = function()
					return var_15_1:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_EVENT) and var_15_1:PrivateBeFinished()
				end,
				content = i18n("guild_mission_complate", var_15_1:GetPrivateTaskName()),
				OnYes = function()
					pg.m02:sendNotification(GuildMainMediator.SWITCH_TO_OFFICE)
				end
			})
		end
	end
end

function var_0_0.OnBeginBattle(arg_18_0)
	if not getProxy(GuildProxy) then
		return
	end

	local var_18_0 = getProxy(GuildProxy):getRawData()

	if var_18_0 then
		local var_18_1 = var_18_0:GetActiveWeeklyTask()

		arg_18_0.taskFinished = var_18_1 and var_18_1:PrivateBeFinished() and var_18_1:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_BATTLE)

		print("taskFinished : ", arg_18_0.taskFinished)
	end
end

function var_0_0.OnFinishBattle(arg_19_0, arg_19_1)
	if not getProxy(GuildProxy) then
		return
	end

	local var_19_0 = getProxy(GuildProxy):getRawData()

	if var_19_0 and arg_19_1 and arg_19_1.system >= SYSTEM_SCENARIO and arg_19_1.system <= SYSTEM_WORLD then
		local var_19_1 = var_19_0:GetActiveWeeklyTask()
		local var_19_2 = var_19_1 and var_19_1:PrivateBeFinished() and var_19_1:SamePrivateTaskType(GuildTask.PRIVATE_TASK_TYPE_BATTLE)

		if not arg_19_0.taskFinished and var_19_2 then
			arg_19_0.shouldShowBattleTip = true
		end
	end

	arg_19_0.taskFinished = nil
end

function var_0_0.NotificationForBattle(arg_20_0, arg_20_1)
	if arg_20_0.shouldShowBattleTip then
		local var_20_0 = getProxy(GuildProxy):getRawData()
		local var_20_1 = var_20_0 and var_20_0:GetActiveWeeklyTask()

		if var_20_1 then
			local var_20_2 = false

			seriesAsync({
				function(arg_21_0)
					arg_20_0:SubmitTask(function(arg_22_0, arg_22_1, arg_22_2)
						var_20_2 = arg_22_0

						arg_21_0()
					end)
				end,
				function(arg_23_0)
					local var_23_0 = var_20_2 and "\n" .. i18n("guild_task_autoaccept_2", var_20_1:GetPrivateTaskName()) or ""
					local var_23_1 = getProxy(ChapterProxy):getActiveChapter()
					local var_23_2 = {
						pg.UIMgr.CameraLevel
					}

					if var_23_1 and var_23_1:CheckChapterWin() then
						var_23_2 = nil
					end

					arg_20_0:Notification({
						condition = function()
							return true
						end,
						content = i18n("guild_mission_complate", var_20_1:GetPrivateTaskName()) .. var_23_0,
						OnYes = function()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end,
						blurCamList = var_23_2,
						OnHide = arg_20_1
					})
				end
			})
		elseif arg_20_1 then
			arg_20_1()
		end
	elseif arg_20_1 then
		arg_20_1()
	end

	arg_20_0.shouldShowBattleTip = nil
end

function var_0_0.NotificationForDailyBattle(arg_26_0)
	if arg_26_0.shouldShowBattleTip then
		local var_26_0 = getProxy(GuildProxy):getRawData()
		local var_26_1 = var_26_0 and var_26_0:GetActiveWeeklyTask()

		if var_26_1 then
			local var_26_2 = false

			seriesAsync({
				function(arg_27_0)
					arg_26_0:SubmitTask(function(arg_28_0, arg_28_1, arg_28_2)
						var_26_2 = arg_28_0

						arg_27_0()
					end)
				end,
				function()
					local var_29_0 = var_26_2 and "\n" .. i18n("guild_task_autoaccept_2", var_26_1:GetPrivateTaskName()) or ""

					arg_26_0:Notification({
						condition = function()
							return true
						end,
						content = i18n("guild_mission_complate", var_26_1:GetPrivateTaskName()) .. var_29_0,
						OnYes = function()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end
					})
				end
			})
		end
	end

	arg_26_0.shouldShowBattleTip = nil
end

function var_0_0.NotificationForWorld(arg_32_0, arg_32_1)
	if arg_32_0.shouldShowBattleTip then
		local var_32_0 = getProxy(GuildProxy):getRawData()
		local var_32_1 = var_32_0 and var_32_0:GetActiveWeeklyTask()

		if var_32_1 then
			local var_32_2 = false

			seriesAsync({
				function(arg_33_0)
					arg_32_0:SubmitTask(function(arg_34_0, arg_34_1, arg_34_2)
						var_32_2 = arg_34_0

						arg_33_0()
					end)
				end,
				function()
					local var_35_0 = var_32_2 and "\n" .. i18n("guild_task_autoaccept_2", var_32_1:GetPrivateTaskName()) or ""

					arg_32_0:Notification({
						condition = function()
							return true
						end,
						content = i18n("guild_mission_complate", var_32_1:GetPrivateTaskName()) .. var_35_0,
						OnYes = function()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD, {
								page = "office"
							})
						end,
						OnHide = arg_32_1
					})
				end
			})
		elseif arg_32_1 then
			arg_32_1()
		end
	elseif arg_32_1 then
		arg_32_1()
	end

	arg_32_0.shouldShowBattleTip = nil
end

function var_0_0.GetShouldShowBattleTip(arg_38_0)
	return arg_38_0.shouldShowBattleTip
end

function var_0_0.CancelShouldShowBattleTip(arg_39_0)
	arg_39_0.shouldShowBattleTip = nil
end

function var_0_0.SubmitTask(arg_40_0, arg_40_1)
	arg_40_1 = arg_40_1 or function()
		return
	end

	local var_40_0 = getProxy(GuildProxy):getRawData()

	if not var_40_0 then
		arg_40_1()

		return
	end

	local var_40_1 = var_40_0 and var_40_0:GetActiveWeeklyTask()

	if not var_40_1 then
		arg_40_1()

		return
	end

	if var_40_1 and var_40_1:isFinished() then
		arg_40_1()

		return
	end

	local var_40_2 = var_40_1:GetPresonTaskId()
	local var_40_3 = getProxy(TaskProxy)
	local var_40_4 = var_40_3:getTaskById(var_40_2) or var_40_3:getFinishTaskById(var_40_2)

	if var_40_4 and not var_40_4:isFinish() then
		arg_40_1()

		return
	end

	if not var_40_0:hasWeeklyTaskFlag() then
		arg_40_1(false, false, var_40_2)

		return
	end

	local var_40_5 = false
	local var_40_6 = {}

	if var_40_4 and var_40_4:isFinish() and not var_40_4:isReceive() then
		table.insert(var_40_6, function(arg_42_0)
			pg.m02:sendNotification(GAME.SUBMIT_TASK, var_40_2, function(arg_43_0)
				var_40_5 = arg_43_0

				arg_42_0()
			end)
		end)
	end

	table.insert(var_40_6, function(arg_44_0)
		local var_44_0 = var_40_3:getTaskById(var_40_2) or var_40_3:getFinishTaskById(var_40_2)

		if var_40_1 and not var_40_1:isFinished() and (not var_44_0 or var_44_0 and var_44_0:isFinish() and var_44_0:isReceive()) then
			pg.m02:sendNotification(GAME.TRIGGER_TASK, var_40_2, arg_44_0)
		else
			arg_44_0()
		end
	end)
	seriesAsync(var_40_6, function()
		local var_45_0 = var_40_3:getTaskById(var_40_2)

		arg_40_1(var_45_0 ~= nil, var_40_5, var_40_2)
	end)
end
