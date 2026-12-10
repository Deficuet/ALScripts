local var_0_0 = class("CourtyardSpineFurnitureState")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	arg_1_0._tf = arg_1_1.transform
	arg_1_0.rectTF = arg_1_2
	arg_1_0.rootTF = arg_1_0._tf.parent
	arg_1_0.furnitureSpineStateSkeletonGraphic = arg_1_0._tf:GetComponent("Spine.Unity.SkeletonGraphic")
	arg_1_0.furnitureSpineStateSkeletonAnimation = arg_1_0._tf:GetComponent("Spine.Unity.SkeletonAnimation")
	arg_1_0.furnitureSpineStateAnim = arg_1_0._tf:GetComponent(typeof(Animation))
	arg_1_0.selectedMat = arg_1_3
	arg_1_0.canPlaceMat = arg_1_4
	arg_1_0.cantPlaceMat = arg_1_5
end

function var_0_0.Init(arg_2_0, arg_2_1, arg_2_2)
	pg.UIMgr.GetInstance():LoadingOn(false)
	setActive(arg_2_0._tf, false)
	LoadAnyAsync("sfurniture/" .. arg_2_2:GetFirstSlot():GetName(), "", typeof(GameObject), function(arg_3_0)
		onNextTick(function()
			pg.UIMgr.GetInstance():LoadingOff()

			if arg_2_0.exited then
				return
			end

			arg_2_0._tf.pivot = arg_3_0.transform.pivot
			arg_2_0._tf.sizeDelta = arg_3_0.transform.sizeDelta
			arg_2_0._tf.localPosition = arg_2_1:GetSpinePoint()
			arg_2_0.furnitureSpineStateSkeletonGraphic.skeletonDataAsset = arg_3_0.transform:Find("spine"):GetComponent("Spine.Unity.SkeletonGraphic").skeletonDataAsset

			arg_2_0.furnitureSpineStateSkeletonGraphic:Initialize(true)
			setActive(arg_2_0._tf, true)

			arg_2_0.furnitureSpineStateAnimUI = GetOrAddComponent(arg_2_0._tf, typeof(SpineAnimUI))

			arg_2_0:OnUpdateScale(arg_2_1)
			arg_2_0:OnReset(arg_2_1)
		end)
	end)
end

function var_0_0.OnInit(arg_5_0, arg_5_1, arg_5_2)
	arg_5_0:Init(arg_5_1, arg_5_2)
	setParent(arg_5_0._tf, arg_5_0.rectTF)
end

function var_0_0.OnUpdateScale(arg_6_0, arg_6_1)
	local var_6_0 = CourtYardCalcUtil.GetSign(arg_6_1._tf.localScale.x)

	arg_6_0._tf.localScale = Vector3(var_6_0, 1, 1)
end

function var_0_0.OnUpdate(arg_7_0, arg_7_1)
	arg_7_0._tf.localPosition = arg_7_1:GetSpinePoint()
end

function var_0_0.OnCantPlace(arg_8_0)
	if arg_8_0.furnitureSpineStateSkeletonGraphic.material ~= arg_8_0.cantPlaceMat then
		arg_8_0.furnitureSpineStateSkeletonGraphic.material = arg_8_0.cantPlaceMat

		arg_8_0.furnitureSpineStateAnim:Play("anim_courtyard_spinered")
	end
end

function var_0_0.OnCanPlace(arg_9_0)
	if arg_9_0.furnitureSpineStateSkeletonGraphic.material ~= arg_9_0.canPlaceMat then
		arg_9_0.furnitureSpineStateSkeletonGraphic.material = arg_9_0.canPlaceMat

		arg_9_0.furnitureSpineStateAnim:Play("anim_courtyard_spinegreen")
	end
end

function var_0_0.OnReset(arg_10_0, arg_10_1)
	if not arg_10_0.furnitureSpineStateAnimUI then
		return
	end

	if arg_10_0.furnitureSpineStateSkeletonGraphic.material ~= arg_10_0.selectedMat then
		arg_10_0.furnitureSpineStateSkeletonGraphic.material = arg_10_0.selectedMat

		arg_10_0.furnitureSpineStateAnim:Play("anim_courtyard_spinewhite")
	end

	local var_10_0 = arg_10_1.animator:GetNormalAnimationName()

	if var_10_0 then
		arg_10_0.furnitureSpineStateAnimUI:SetAction(var_10_0, 0)
	end
end

function var_0_0.OnClear(arg_11_0)
	if arg_11_0.furnitureSpineStateAnimUI then
		Object.Destroy(arg_11_0.furnitureSpineStateAnimUI)

		arg_11_0.furnitureSpineStateAnimUI = nil
	end

	setParent(arg_11_0._tf, arg_11_0.rootTF)
end

return var_0_0
