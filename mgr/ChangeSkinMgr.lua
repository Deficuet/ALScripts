pg = pg or {}
pg.ChangeSkinMgr = singletonClass("ChangeSkinMgr")

local var_0_0 = pg.ChangeSkinMgr
local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3
local var_0_4 = 4

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Init(arg_2_0, arg_2_1)
	arg_2_0._go = nil
	arg_2_0._spineContent = nil
	arg_2_0._mvContent = nil
	arg_2_0._live2dContent = nil
	arg_2_0._spineUI = nil
	arg_2_0._loadObject = nil
	arg_2_0._loadObjectName = nil

	arg_2_0:initUI(arg_2_1)
end

function var_0_0.initUI(arg_3_0, arg_3_1)
	if arg_3_0._go == nil then
		LoadAnyAsync("ui/ChangeSkinUI", "", typeof(GameObject), function(arg_4_0)
			arg_3_0._go = arg_4_0

			arg_3_0._go:SetActive(false)

			local var_4_0 = GameObject.Find("OverlayCamera/Overlay/UITop")

			arg_3_0._go.transform:SetParent(var_4_0.transform, false)

			arg_3_0._spineContent = findTF(arg_3_0._go, "ad/spine")
			arg_3_0._mvContent = findTF(arg_3_0._go, "ad/mv")
			arg_3_0._live2dContent = findTF(arg_3_0._go, "ad/live2d")
			arg_3_0._animatorContent = findTF(arg_3_0._go, "ad/animator")

			arg_3_1()
		end)
	end
end

function var_0_0.preloadChangeAction(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = ShipSkin.GetChangeSkinAction(arg_5_1)

	if var_5_0 and var_5_0 ~= "" then
		arg_5_0._isloading = true

		local var_5_1 = "changeskin/" .. var_5_0

		pg.PoolMgr.GetInstance():PreloadAsset(var_5_1, "", nil, true, function()
			if arg_5_2 then
				arg_5_2()
			end

			arg_5_0._isloading = false
		end)
	elseif arg_5_2 then
		arg_5_2()
	end
end

function var_0_0.isAble(arg_7_0)
	return not arg_7_0._isloading and not arg_7_0._inPlaying
end

function var_0_0.play(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	if arg_8_0._inPlaying then
		return
	end

	arg_8_0._inPlaying = true
	arg_8_0.changeIndex = ShipSkin.GetChangeSkinIndex(arg_8_1)
	arg_8_0.changeState = ShipSkin.GetChangeSkinState(arg_8_1)
	arg_8_0.changAction = ShipSkin.GetChangeSkinAction(arg_8_1)
	arg_8_0.delayIn = ShipSkin.GetChangeSkinCustomDataId(arg_8_1, "delay_in")
	arg_8_0.finishDelay = ShipSkin.GetChangeSkinCustomDataId(arg_8_1, "finish_delay")

	if not arg_8_0.finishDelay or arg_8_0.finishDelay == "" or arg_8_0.finishDelay <= 0 then
		arg_8_0.finishDelay = 0.5
	end

	if arg_8_0.changeState == var_0_1 then
		arg_8_0._loadObjectName = "changeskin/" .. arg_8_0.changAction

		arg_8_0:GetLoader():RemoveInst(arg_8_0._spineContent)
		arg_8_0:GetLoader():RegisterInst(arg_8_0._spineContent, arg_8_0:GetLoader():GetPrefab(arg_8_0._loadObjectName, "", true, function(arg_9_0)
			arg_8_0._go:SetActive(true)

			arg_8_0._loadObject = arg_9_0
			arg_8_0._spineUI = tf(arg_9_0)

			arg_8_0._spineUI:SetParent(arg_8_0._spineContent, false)
			setActive(arg_8_0._spineUI, true)

			arg_8_0._spineAnimUI = GetComponent(findTF(arg_8_0._spineUI, "ad/spine"), typeof(SpineAnimUI))

			local var_9_0 = "change_" .. arg_8_0.changeIndex

			arg_8_0._spineAnimUI:SetAction(var_9_0, 0)
			arg_8_0._spineAnimUI:SetActionCallBack(function(arg_10_0)
				if arg_10_0 == "action" then
					if arg_8_2 then
						arg_8_2()
					end
				elseif arg_10_0 == "finish" then
					if arg_8_3 then
						arg_8_3()
					end

					arg_8_0:finish(arg_8_4)
				else
					print("触发音效" .. arg_10_0)
					pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. arg_10_0)
				end
			end)
		end))
	elseif arg_8_0.changeState == var_0_2 then
		-- block empty
	elseif arg_8_0.changeState == var_0_3 then
		-- block empty
	elseif arg_8_0.changeState == var_0_4 then
		if arg_8_0.changAction and #arg_8_0.changAction > 0 then
			arg_8_0._loadObjectName = "changeskin/" .. arg_8_0.changAction
		else
			arg_8_0._loadObjectName = "changeskin/changeempty"
		end

		arg_8_0:GetLoader():RemoveInst(arg_8_0._spineContent)
		arg_8_0:GetLoader():RegisterInst(arg_8_0._spineContent, arg_8_0:GetLoader():GetPrefab(arg_8_0._loadObjectName, "", true, function(arg_11_0)
			arg_8_0._go:SetActive(true)

			arg_8_0._loadObject = arg_11_0
			arg_8_0._aniamtorTf = tf(arg_11_0)

			arg_8_0._aniamtorTf:SetParent(arg_8_0._spineContent, false)
			setActive(arg_8_0._aniamtorTf, true)

			arg_8_0._animatorCom = GetComponent(findTF(arg_8_0._aniamtorTf, "ad/animator"), typeof(Animator))
			arg_8_0._dftEventCom = GetComponent(findTF(arg_8_0._aniamtorTf, "ad/animator"), typeof(DftAniEvent))

			local var_11_0 = "change_" .. arg_8_0.changeIndex

			arg_8_0._animatorCom:SetTrigger(var_11_0)
			arg_8_0._dftEventCom:SetTriggerEvent(function(arg_12_0)
				if arg_8_2 then
					arg_8_2()
				end
			end)
			arg_8_0._dftEventCom:SetEndEvent(function(arg_13_0)
				if arg_8_3 then
					arg_8_3()
				end

				if arg_8_0.delayIn then
					arg_8_0:finish(nil)
					onDelayTick(function()
						if arg_8_4 then
							arg_8_4()
						end
					end, arg_8_0.delayIn)
				else
					arg_8_0:finish(arg_8_4)
				end
			end)
			arg_8_0:localizationUI(arg_8_0._aniamtorTf, arg_8_0.changAction, arg_8_0.changeIndex)
		end))
	end
end

function var_0_0.localizationUI(arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	if arg_15_2 == "changeAsmr" then
		setText(findTF(arg_15_1, "ad/animator/desc"), i18n("change_skin_asmr_desc_" .. arg_15_3))
	end
end

function var_0_0.finish(arg_16_0, arg_16_1)
	if LeanTween.isTweening(arg_16_0._go) then
		LeanTween.cancel(arg_16_0._go)
	end

	LeanTween.delayedCall(arg_16_0.finishDelay, System.Action(function()
		if arg_16_0._spineAnimUI then
			arg_16_0._spineAnimUI:SetActionCallBack(nil)

			arg_16_0._spineAnimUI = nil
		end

		arg_16_0:GetLoader():RemoveInst(arg_16_0._spineContent)

		arg_16_0._inPlaying = false

		if arg_16_0._go then
			arg_16_0._go:SetActive(false)
		end

		if arg_16_1 then
			arg_16_1()
		end
	end))
end
