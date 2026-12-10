local var_0_0 = import(".LevelGrid")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

local var_0_1 = Vector2(-60, 84.8)
local var_0_2 = Vector2(-50, 20)

function var_0_0.PlaySubAnimation(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	if not arg_2_1 then
		arg_2_3()

		return
	end

	local var_2_0 = arg_2_1:GetSpineRole()

	if not var_2_0 then
		arg_2_3()

		return
	end

	local var_2_1 = arg_2_0.contextData.chapterVO

	var_2_0:SetAction(arg_2_2 and ChapterConst.ShipSwimAction or ChapterConst.ShipIdleAction)
	arg_2_1:PlayShuiHua()

	local var_2_2 = var_2_1:GetQuickPlayFlag() and 0.1 or 0.3
	local var_2_3 = arg_2_2 and 1 or 0
	local var_2_4 = arg_2_2 and 0 or 1

	arg_2_0:frozen()
	var_2_0:TweenShining(var_2_2, nil, var_2_3, var_2_4, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, function(arg_3_0)
		if not IsNil(arg_2_1.tfAmmo) then
			arg_2_1.tfAmmo.anchoredPosition = Vector2.Lerp(var_0_2, var_0_1, arg_3_0)
		end
	end, function()
		if arg_2_0.exited then
			return
		end

		arg_2_0:unfrozen()
		arg_2_1:SetActiveModel(not arg_2_2)

		if arg_2_3 then
			arg_2_3()
		end
	end)
end

function var_0_0.TeleportCellByPortalWithCameraMove(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4)
	local var_5_0

	local function var_5_1(arg_6_0)
		var_5_0 = arg_6_0
	end

	local function var_5_2(arg_7_0)
		arg_5_0:TeleportFleetByPortal(arg_5_2, arg_5_3, function()
			arg_5_0:focusOnCell(arg_5_1.line, var_5_0)
		end, arg_7_0)
	end

	parallelAsync({
		var_5_1,
		var_5_2
	}, arg_5_4)
end

function var_0_0.TeleportFleetByPortal(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4)
	local var_9_0 = arg_9_0.contextData.chapterVO
	local var_9_1 = arg_9_2[1]
	local var_9_2 = arg_9_2[2]

	if not var_9_1 or not var_9_2 then
		arg_9_4()

		return
	end

	local var_9_3 = arg_9_1:GetSpineRole()

	if not var_9_3 then
		arg_9_4()

		return
	end

	arg_9_0:frozen()

	local var_9_4 = var_9_0:GetQuickPlayFlag() and 0.1 or 0.3

	var_9_3:TweenShining(var_9_4, nil, 1, 0, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, nil, function()
		if arg_9_0.exited then
			return
		end

		if arg_9_3 then
			arg_9_3()
		end

		arg_9_0:updateFleet(table.indexof(arg_9_0.cellFleets, arg_9_1))
		var_9_3:TweenShining(var_9_4, nil, 0, 1, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, nil, function()
			if arg_9_0.exited then
				return
			end

			arg_9_0:unfrozen()
			existCall(arg_9_4)
		end)
	end)
end

function var_0_0.adjustCameraFocus(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_0.contextData.chapterVO
	local var_12_1 = var_12_0.fleets[var_12_0.findex].id
	local var_12_2 = arg_12_0.cellFleets[var_12_1]

	if var_12_2 then
		arg_12_0:cameraFocus(var_12_2.tf.position, arg_12_1)
	else
		existCall(arg_12_1)
	end
end

function var_0_0.focusOnCell(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = ChapterCell.Line2Name(arg_13_1.row, arg_13_1.column)
	local var_13_1 = arg_13_0.cellRoot:Find(var_13_0)

	arg_13_0:cameraFocus(var_13_1.position, arg_13_2)
end

function var_0_0.cameraFocus(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = arg_14_0.contextData.chapterVO.theme
	local var_14_1 = arg_14_0._tf:Find(ChapterConst.PlaneName)

	assert(var_14_1, "plane not exist.")
	LeanTween.cancel(arg_14_0._tf.gameObject, true)

	local var_14_2 = arg_14_0._tf.parent:InverseTransformVector(arg_14_1 - var_14_1.position)

	var_14_2.x = var_14_2.x + var_14_1.localPosition.x
	var_14_2.y = var_14_2.y + var_14_1.localPosition.y - var_14_1.localPosition.z * math.tan(math.pi / 180 * var_14_0.angle)
	var_14_2.x = math.clamp(-var_14_2.x, arg_14_0.leftBound, arg_14_0.rightBound)
	var_14_2.y = math.clamp(-var_14_2.y, arg_14_0.bottomBound, arg_14_0.topBound)
	var_14_2.z = 0
	arg_14_0.dragTrigger.enabled = false

	LeanTween.moveLocal(arg_14_0._tf.gameObject, var_14_2, 0.4):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(function()
		if arg_14_0.exited then
			return
		end

		arg_14_0.dragTrigger.enabled = true

		existCall(arg_14_2)
	end))
end

function var_0_0.PlayChampionSubmarineAnimation(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	local var_16_0 = arg_16_0.contextData.chapterVO:getChampionIndex(arg_16_1.row, arg_16_1.column)

	if not var_16_0 or var_16_0 <= 0 then
		if arg_16_3 then
			arg_16_3()
		end

		return
	end

	local var_16_1 = arg_16_0.cellChampions[var_16_0]

	if not var_16_1 then
		if arg_16_3 then
			arg_16_3()
		end

		return
	end

	arg_16_0:PlaySubAnimation(var_16_1, arg_16_2, arg_16_3)
end

function var_0_0.shakeCell(arg_17_0, arg_17_1, arg_17_2)
	local var_17_0 = arg_17_0.contextData.chapterVO
	local var_17_1
	local var_17_2 = var_17_0:getChampion(arg_17_1.row, arg_17_1.column)
	local var_17_3 = var_17_0:getChapterCell(arg_17_1.row, arg_17_1.column)

	if var_17_2 and var_17_2.flag == ChapterConst.CellFlagActive then
		local var_17_4 = var_17_0:getChampionIndex(arg_17_1.row, arg_17_1.column)

		var_17_1 = arg_17_0.cellChampions[var_17_4].tf
	elseif ChapterConst.IsEnemyAttach(var_17_3.attachment) then
		local var_17_5 = ChapterCell.Line2Name(arg_17_1.row, arg_17_1.column)

		var_17_1 = arg_17_0.attachmentCells[var_17_5].tf
	else
		existCall(arg_17_2)

		return
	end

	local var_17_6 = var_17_1.localPosition.x
	local var_17_7 = var_17_1.localPosition

	var_17_7.x = var_17_6 + 10
	var_17_1.localPosition = var_17_7

	LeanTween.moveX(var_17_1, var_17_6 - 10, 0.05):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(3):setOnComplete(System.Action(function()
		local var_18_0 = var_17_1.localPosition

		var_18_0.x = var_17_6
		var_17_1.localPosition = var_18_0

		if arg_17_2 then
			arg_17_2()
		end
	end))
	arg_17_0:PlayAttachmentEffect(arg_17_1.row, arg_17_1.column, "huoqiubaozha", Vector2.zero)

	return var_17_1
end

function var_0_0.PlayShellFx(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = ChapterCell.Line2Name(arg_19_1.row, arg_19_1.column)
	local var_19_1 = arg_19_0.cellRoot:Find(var_19_0):Find(ChapterConst.ChildAttachment)
	local var_19_2 = arg_19_1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityUpperEffect
	local var_19_3
	local var_19_4

	seriesAsync({
		function(arg_20_0)
			var_19_4 = arg_19_0:GetLoader():GetPrefab("effect/ATdun_full_SLG", "ATdun_full_SLG", true, function(arg_21_0)
				setParent(arg_21_0, var_19_1)
				pg.ViewUtils.SetSortingOrder(arg_21_0, var_19_2)

				var_19_3 = arg_21_0

				arg_20_0()
			end)
		end,
		function(arg_22_0)
			Timer.New(arg_22_0, 1, nil, true):Start()
		end,
		function(arg_23_0)
			if arg_19_0.exited then
				return
			end

			if var_19_4 then
				arg_19_0:GetLoader():CancelRequest(var_19_4)

				var_19_4 = nil
			end

			existCall(arg_19_2)
		end
	})
end

function var_0_0.PlayMissileExplodAnim(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = ChapterCell.Line2Name(arg_24_1.row, arg_24_1.column)
	local var_24_1 = arg_24_0.cellRoot:Find(var_24_0):Find(ChapterConst.ChildAttachment)
	local var_24_2 = arg_24_1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityAttachment
	local var_24_3
	local var_24_4
	local var_24_5

	parallelAsync({
		function(arg_25_0)
			arg_24_0.requestEffectMissile = arg_24_0:GetLoader():GetPrefab("effect/dexiv4_SLG_missile", "dexiv4_SLG_missile", true, function(arg_26_0)
				setParent(arg_26_0, var_24_1)
				setActive(arg_26_0, false)
				pg.ViewUtils.SetSortingOrder(arg_26_0, var_24_2)

				var_24_3 = arg_26_0

				arg_25_0()
			end)
		end,
		function(arg_27_0)
			arg_24_0.requestEffectHitFx = arg_24_0:GetLoader():GetPrefab("effect/ShellHitBlue", "ShellHitBlue", true, function(arg_28_0)
				setParent(arg_28_0, var_24_1)
				setActive(arg_28_0, false)
				pg.ViewUtils.SetSortingOrder(arg_28_0, var_24_2)

				var_24_4 = arg_28_0

				arg_27_0()
			end)
		end
	}, function()
		seriesAsync({
			function(arg_30_0)
				local var_30_0 = Vector3(150, 600)

				setLocalPosition(var_24_3, var_30_0)

				tf(var_24_3).localRotation = Quaternion.FromToRotation(Vector3.right, -var_30_0)

				setActive(var_24_3, true)

				var_24_5 = LeanTween.moveLocal(go(var_24_3), Vector3.zero, 0.7):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(arg_30_0)).id
				arg_24_0.tweens[var_24_5] = true
			end,
			function(arg_31_0)
				arg_24_0.tweens[var_24_5] = nil

				if arg_24_0.requestEffectMissile then
					arg_24_0:GetLoader():CancelRequest(arg_24_0.requestEffectMissile)

					arg_24_0.requestEffectMissile = nil
				end

				var_24_3 = nil

				setActive(var_24_4, true)
				setLocalScale(var_24_4, Vector3.one)

				local var_31_0 = go(var_24_4):GetComponent(typeof(ParticleSystemEvent))

				var_31_0:SetEndEvent(function(arg_32_0)
					var_31_0:SetEndEvent(nil)

					if arg_24_0.requestEffectHitFx then
						arg_24_0:GetLoader():CancelRequest(arg_24_0.requestEffectHitFx)

						arg_24_0.requestEffectHitFx = nil
					end

					var_24_4 = nil
				end)
				arg_31_0()
			end,
			arg_24_2
		})
	end)
end

function var_0_0.PlaySonarDetectAnim(arg_33_0, arg_33_1, arg_33_2)
	existCall(arg_33_2)
end

function var_0_0.PlayAttachmentEffect(arg_34_0, arg_34_1, arg_34_2, arg_34_3, arg_34_4, arg_34_5)
	local var_34_0 = ChapterCell.Line2Name(arg_34_1, arg_34_2)
	local var_34_1 = arg_34_0.cellRoot:Find(var_34_0)

	if not var_34_1 then
		existCall(arg_34_5)

		return
	end

	local var_34_2 = var_34_1:Find(ChapterConst.ChildAttachment)

	arg_34_0:PlayParticleSystem(arg_34_3, var_34_2, arg_34_4, arg_34_5)
end

function var_0_0.PlayParticleSystem(arg_35_0, arg_35_1, arg_35_2, arg_35_3, arg_35_4)
	local var_35_0

	var_35_0 = arg_35_0:GetLoader():GetPrefab("effect/" .. arg_35_1, "", true, function(arg_36_0)
		setParent(arg_36_0, arg_35_2)

		if arg_35_3 then
			tf(arg_36_0).localPosition = arg_35_3
		end

		arg_36_0:GetComponent(typeof(ParticleSystem)):Play()

		local var_36_0 = arg_36_0:GetComponent(typeof(ParticleSystemEvent))

		if not IsNil(var_36_0) then
			var_36_0:SetEndEvent(function(arg_37_0)
				if arg_35_0.exited then
					return
				end

				if var_35_0 then
					arg_35_0:GetLoader():CancelRequest(var_35_0)

					var_35_0 = nil
				end

				existCall(arg_35_4)
			end)
		end
	end)
end
