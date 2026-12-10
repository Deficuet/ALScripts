local var_0_0 = class("MainBaseView", import("view.base.BaseEventLogic"))

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	var_0_0.super.Ctor(arg_2_0, arg_2_2)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0._tf = arg_2_1
	arg_2_0._go = arg_2_1.gameObject
	arg_2_0.foldableHelper = MainFoldableHelper.New(arg_2_1, arg_2_0:GetDirection())
	arg_2_0._canvasGroup = GetOrAddComponent(arg_2_0._tf, typeof(CanvasGroup))
end

function var_0_0.Init(arg_3_0)
	return
end

function var_0_0.Fold(arg_4_0, arg_4_1, arg_4_2)
	arg_4_0.foldableHelper:Fold(arg_4_1, arg_4_2)
end

function var_0_0.Refresh(arg_5_0)
	return
end

function var_0_0.Disable(arg_6_0)
	return
end

function var_0_0.GetDirection(arg_7_0)
	return Vector2.zero
end

function var_0_0.SetVisible(arg_8_0, arg_8_1)
	setActive(arg_8_0._tf, arg_8_1)
end

function var_0_0.SetEffectVisible(arg_9_0, arg_9_1)
	return
end

function var_0_0.SetAlpha(arg_10_0, arg_10_1)
	arg_10_0._canvasGroup.alpha = arg_10_1
end

function var_0_0.SetInteractable(arg_11_0, arg_11_1)
	arg_11_0._canvasGroup.interactable = arg_11_1 and arg_11_1 or false
end

function var_0_0.SetBlocksRaycasts(arg_12_0, arg_12_1)
	arg_12_0._canvasGroup.blocksRaycasts = arg_12_1 and arg_12_1 or false
end

function var_0_0.IgnoreParentGroups(arg_13_0, arg_13_1)
	arg_13_0._canvasGroup.ignoreParentGroups = arg_13_1
end

function var_0_0.Dispose(arg_14_0)
	arg_14_0.exited = true

	arg_14_0:disposeEvent()

	if arg_14_0.foldableHelper then
		pg.DelegateInfo.Dispose(arg_14_0)
		arg_14_0.foldableHelper:Dispose()

		arg_14_0.foldableHelper = nil
	end
end

return var_0_0
