local var_0_0 = class("BaseUI", import("view.base.BaseEventLogic"))

var_0_0.LOADED = "BaseUI:LOADED"
var_0_0.DID_ENTER = "BaseUI:DID_ENTER"
var_0_0.AVALIBLE = "BaseUI:AVALIBLE"
var_0_0.DID_EXIT = "BaseUI:DID_EXIT"
var_0_0.ON_BACK = "BaseUI:ON_BACK"
var_0_0.ON_RETURN = "BaseUI:ON_RETURN"
var_0_0.ON_HOME = "BaseUI:ON_HOME"
var_0_0.ON_CLOSE = "BaseUI:ON_CLOSE"
var_0_0.ON_DROP = "BaseUI.ON_DROP"
var_0_0.ON_DROP_LIST = "BaseUI.ON_DROP_LIST"
var_0_0.ON_DROP_LIST_OWN = "BaseUI.ON_DROP_LIST_OWN"
var_0_0.ON_NEW_DROP = "BaseUI.ON_NEW_DROP"
var_0_0.ON_NEW_STYLE_DROP = "BaseUI.ON_NEW_STYLE_DROP"
var_0_0.ON_NEW_STYLE_ITEMS = "BaseUI.ON_NEW_STYLE_ITEMS"
var_0_0.ON_ITEM = "BaseUI:ON_ITEM"
var_0_0.ON_ITEM_EXTRA = "BaseUI.ON_ITEM_EXTRA"
var_0_0.ON_SHIP = "BaseUI:ON_SHIP"
var_0_0.ON_AWARD = "BaseUI:ON_AWARD"
var_0_0.ON_ACHIEVE = "BaseUI:ON_ACHIEVE"
var_0_0.ON_ACHIEVE_AUTO = "BaseUI:ON_ACHIEVE_AUTO"
var_0_0.ON_WORLD_ACHIEVE = "BaseUI:ON_WORLD_ACHIEVE"
var_0_0.ON_EQUIPMENT = "BaseUI:ON_EQUIPMENT"
var_0_0.ON_SPWEAPON = "BaseUI:ON_SPWEAPON"
var_0_0.ON_SHIP_EXP = "BaseUI.ON_SHIP_EXP"
var_0_0.ON_BACK_PRESSED = "BaseUI:ON_BACK_PRESS"
var_0_0.ON_ADD_SUBLAYER = "BaseUI:ON_ADD_SUBLAYER"
var_0_0.ON_GO_SCENE = "BaseUI:ON_GO_SCENE"

function var_0_0.Ctor(arg_1_0)
	var_0_0.super.Ctor(arg_1_0)

	arg_1_0._isLoaded = false
	arg_1_0._go = nil
	arg_1_0._tf = nil
	arg_1_0._isCachedView = false
end

function var_0_0.setContextData(arg_2_0, arg_2_1)
	arg_2_0.contextData = arg_2_1
end

function var_0_0.getUIName(arg_3_0)
	return nil
end

function var_0_0.loaderInfo(arg_4_0)
	return nil, AutoLoader
end

function var_0_0.getGroupName(arg_5_0)
	return arg_5_0.contextData.groupName or arg_5_0.__cname
end

function var_0_0.getDefaultUI(arg_6_0)
	return arg_6_0._tf
end

function var_0_0.preloadUIList(arg_7_0)
	return {
		arg_7_0:getUIName()
	}
end

function var_0_0.getResource(arg_8_0)
	local var_8_0 = {}

	_.each({
		arg_8_0:getBGM()
	}, function(arg_9_0)
		if noEmptyStr(arg_9_0) then
			local var_9_0 = ResPathSupport.GetSoundResList(arg_9_0)

			_.each(var_9_0, function(arg_10_0)
				table.insert(var_8_0, arg_10_0)
			end)
		end
	end)
	_.each(arg_8_0:preloadUIList(), function(arg_11_0)
		if noEmptyStr(arg_11_0) then
			local var_11_0 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Base, arg_11_0)

			table.insert(var_8_0, var_11_0)
		end
	end)

	return var_8_0
end

function var_0_0.needCache(arg_12_0)
	return false
end

function var_0_0.tempCache(arg_13_0)
	return false
end

function var_0_0.forceGC(arg_14_0)
	return false
end

function var_0_0.DontGC(arg_15_0)
	return false
end

function var_0_0.forceRatio(arg_16_0)
	return nil
end

function var_0_0.loadingQueue(arg_17_0)
	return false
end

function var_0_0.setLayerMgrRegister(arg_18_0, arg_18_1)
	if not arg_18_0.contextData then
		return
	end

	local var_18_0 = arg_18_0:getGroupName()

	if arg_18_1 then
		pg.LayerWeightMgr.GetInstance():RegisterGroupWeight(var_18_0)
	else
		pg.LayerWeightMgr.GetInstance():RemoveGroupWeight(var_18_0)
	end
end

function var_0_0.setAutoLoaderRegister(arg_19_0, arg_19_1)
	local var_19_0, var_19_1 = arg_19_0:loaderInfo()

	if arg_19_1 then
		arg_19_0._loader = arg_19_0._loader or pg.AutoLoaderMgr.GetInstance():GetAutoLoader(var_19_0, var_19_1)
	else
		var_19_0 = var_19_0 or tostring(arg_19_0._loader)

		pg.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(var_19_0)
	end
end

function var_0_0.preload(arg_20_0, arg_20_1)
	arg_20_1()
end

function var_0_0.GCWhenAwake(arg_21_0)
	return tobool(arg_21_0:loadingQueue())
end

function var_0_0.load(arg_22_0)
	arg_22_0:setLayerMgrRegister(true)
	arg_22_0:setAutoLoaderRegister(true)

	local var_22_0
	local var_22_1 = Time.realtimeSinceStartup
	local var_22_2 = arg_22_0:getUIName()

	seriesAsync({
		function(arg_23_0)
			if arg_22_0:GCWhenAwake() then
				gcAll(true)
			end

			arg_22_0:preload(arg_23_0)
		end,
		function(arg_24_0)
			arg_22_0:LoadUIFromPool(var_22_2, function(arg_25_0)
				print("Loaded " .. var_22_2)

				var_22_0 = arg_25_0

				arg_24_0()
			end)
		end
	}, function()
		originalPrint("load " .. var_22_0.name .. " time cost: " .. Time.realtimeSinceStartup - var_22_1)
		arg_22_0:SetUIParent(var_22_0)

		if arg_22_0:CheckTempCache() then
			pg.PoolMgr.GetInstance():KeepAssetCache(string.lower("ui/" .. var_22_2), "", true)
		end

		arg_22_0:onUILoaded(var_22_0)
	end)
end

function var_0_0.SetUIParent(arg_27_0, arg_27_1)
	local var_27_0 = pg.UIMgr.GetInstance().UIMain

	arg_27_1.transform:SetParent(var_27_0.transform, false)
end

function var_0_0.LoadUIFromPool(arg_28_0, arg_28_1, arg_28_2)
	arg_28_0._loader:GetPrefab("ui/" .. arg_28_1, "", true, arg_28_2)
end

function var_0_0.getBGM(arg_29_0, arg_29_1)
	return getBgm(arg_29_1 or arg_29_0.__cname)
end

function var_0_0.PlayBGM(arg_30_0)
	local var_30_0 = arg_30_0:getBGM()

	if var_30_0 then
		pg.BgmMgr.GetInstance():Push(arg_30_0.__cname, var_30_0)
	end
end

function var_0_0.StopBgm(arg_31_0)
	if not arg_31_0.contextData then
		return
	end

	if arg_31_0.contextData.isLayer then
		pg.BgmMgr.GetInstance():Pop(arg_31_0.__cname)
	else
		pg.BgmMgr.GetInstance():Clear()
	end
end

function var_0_0.isLoaded(arg_32_0)
	return arg_32_0._isLoaded
end

function var_0_0.CheckTempCache(arg_33_0)
	return arg_33_0:tempCache() and arg_33_0:isLayer()
end

function var_0_0.isLayer(arg_34_0)
	return arg_34_0.contextData ~= nil and arg_34_0.contextData.isLayer
end

function var_0_0.Add2Overlay(arg_35_0, arg_35_1, arg_35_2)
	if not arg_35_0.contextData then
		return
	end

	arg_35_2 = arg_35_2 or {}
	arg_35_2.groupName = arg_35_0:getGroupName()

	pg.LayerWeightMgr.GetInstance():Add2Overlay(arg_35_1, arg_35_2)
end

function var_0_0.DelFromOverlay(arg_36_0, arg_36_1, ...)
	if not arg_36_0.contextData then
		return
	end

	pg.LayerWeightMgr.GetInstance():DelFromOverlay(arg_36_1, ...)
end

function var_0_0.OverlayPanel(arg_37_0, arg_37_1, arg_37_2)
	arg_37_2 = arg_37_2 or {}
	arg_37_2.type = LayerWeightConst.UI_TYPE_SUB

	arg_37_0:Add2Overlay(arg_37_1, arg_37_2)
end

function var_0_0.BlurPanel(arg_38_0, arg_38_1, arg_38_2)
	arg_38_2 = arg_38_2 or {}
	arg_38_2.type = LayerWeightConst.UI_TYPE_SUB
	arg_38_2.globalBlur = true

	arg_38_0:Add2Overlay(arg_38_1, arg_38_2)
end

function var_0_0.UnOverlayPanel(arg_39_0, arg_39_1, arg_39_2)
	arg_39_0:DelFromOverlay(arg_39_1, arg_39_2 or arg_39_0.UIMain)
end

function var_0_0.TempOverlayPanelPB(arg_40_0, arg_40_1, arg_40_2)
	if not arg_40_0.contextData then
		return
	end

	arg_40_2 = arg_40_2 or {}
	arg_40_2.groupName = arg_40_0:getGroupName()

	pg.UIMgr.GetInstance():TempOverlayPanelPB(arg_40_1, arg_40_2)
end

function var_0_0.TempUnOverlayPanelPB(arg_41_0, arg_41_1, arg_41_2)
	if not arg_41_0.contextData then
		return
	end

	pg.UIMgr.GetInstance():TempUnOverlayPanelPB(arg_41_1, arg_41_2)
end

var_0_0.optionsPath = {
	"option",
	"top/option",
	"top/left_top/option",
	"blur_container/top/title/option",
	"blur_container/top/option",
	"top/top/option",
	"common/top/option",
	"blur_panel/top/option",
	"blurPanel/top/option",
	"blur_container/top/option",
	"top/title/option",
	"blur_panel/adapt/top/option",
	"mainPanel/top/option",
	"bg/top/option",
	"blur_container/adapt/top/title/option",
	"blur_container/adapt/top/option",
	"ForNorth/top/option",
	"top/top_chapter/option",
	"Main/blur_panel/adapt/top/option",
	"adapt/blur_panel/adapt/top/option"
}

function var_0_0.onUILoaded(arg_42_0, arg_42_1)
	arg_42_0._go = arg_42_1
	arg_42_0._tf = arg_42_1 and arg_42_1.transform

	arg_42_0:Add2Overlay(arg_42_0:getDefaultUI(), {
		type = LayerWeightConst.UI_TYPE_SYSTEM
	})
	pg.SeriesGuideMgr.GetInstance():dispatch({
		view = arg_42_0.__cname
	})
	pg.NewStoryMgr.GetInstance():OnSceneEnter({
		view = arg_42_0.__cname
	})

	arg_42_0._isLoaded = true

	pg.DelegateInfo.New(arg_42_0)

	arg_42_0.optionBtns = {}

	for iter_42_0, iter_42_1 in ipairs(arg_42_0.optionsPath) do
		table.insert(arg_42_0.optionBtns, arg_42_0._tf:Find(iter_42_1))
	end

	setActiveViaLayer(arg_42_0._tf, true)
	bindComponent(arg_42_0, arg_42_0._go)
	arg_42_0:init()
	arg_42_0:emit(var_0_0.LOADED)
end

function var_0_0.ResUISettings(arg_43_0)
	return nil
end

function var_0_0.ShowOrHideResUI(arg_44_0, arg_44_1)
	local var_44_0 = arg_44_0:ResUISettings()

	if not var_44_0 then
		return
	end

	if var_44_0 == true then
		var_44_0 = {
			anim = true,
			showType = PlayerResUI.TYPE_ALL
		}
	end

	local var_44_1 = arg_44_0:getGroupName()

	if arg_44_1 then
		pg.playerResUI:SetSettings(var_44_1, setmetatable({
			groupName = var_44_1
		}, {
			__index = var_44_0
		}))
	else
		pg.playerResUI:RemoveSettings(var_44_1)
	end
end

function var_0_0.onUIAnimEnd(arg_45_0, arg_45_1)
	arg_45_1()
end

function var_0_0.init(arg_46_0)
	return
end

function var_0_0.quickExitFunc(arg_47_0)
	arg_47_0:emit(var_0_0.ON_HOME)
end

function var_0_0.quickExit(arg_48_0)
	for iter_48_0, iter_48_1 in ipairs(arg_48_0.optionBtns) do
		onButton(arg_48_0, iter_48_1, function()
			arg_48_0:quickExitFunc()
		end, SFX_PANEL)
	end
end

function var_0_0.enter(arg_50_0)
	arg_50_0:quickExit()
	arg_50_0:PlayBGM()
	arg_50_0:emit(var_0_0.DID_ENTER)

	if arg_50_0:forceRatio() then
		pg.CameraFixMgr.GetInstance():SetForceRatio(arg_50_0:forceRatio())
	end

	if not arg_50_0._isCachedView then
		arg_50_0:didEnter()
		arg_50_0:ShowOrHideResUI(true)
	end

	if tobool(arg_50_0:loadingQueue()) and arg_50_0.contextData.resumeCallback then
		local var_50_0 = arg_50_0.contextData.resumeCallback

		arg_50_0.contextData.resumeCallback = nil

		var_50_0()
	end

	arg_50_0:emit(var_0_0.AVALIBLE)
	arg_50_0:onUIAnimEnd(function()
		pg.SeriesGuideMgr.GetInstance():start({
			view = arg_50_0.__cname,
			code = {
				pg.SeriesGuideMgr.CODES.MAINUI
			}
		})
		pg.NewGuideMgr.GetInstance():OnSceneEnter({
			view = arg_50_0.__cname
		})
	end)
end

function var_0_0.closeView(arg_52_0)
	if arg_52_0.contextData.isLayer then
		arg_52_0:emit(var_0_0.ON_CLOSE)
	else
		arg_52_0:emit(var_0_0.ON_BACK)
	end
end

function var_0_0.didEnter(arg_53_0)
	return
end

function var_0_0.willExit(arg_54_0)
	return
end

function var_0_0.exit(arg_55_0)
	arg_55_0.exited = true

	arg_55_0:StopBgm()
	pg.DelegateInfo.Dispose(arg_55_0)
	arg_55_0:willExit()
	bindComponent(arg_55_0, arg_55_0._go, true)
	arg_55_0:ShowOrHideResUI(false)
	arg_55_0:DelFromOverlay(arg_55_0:getDefaultUI())
	arg_55_0:setLayerMgrRegister(false)
	arg_55_0:detach()
	arg_55_0:setAutoLoaderRegister(false)

	if arg_55_0:forceRatio() then
		pg.CameraFixMgr.GetInstance():SetForceRatio(nil)
	end

	pg.NewGuideMgr.GetInstance():OnSceneExit({
		view = arg_55_0.__cname
	})
	pg.NewStoryMgr.GetInstance():OnSceneExit({
		view = arg_55_0.__cname
	})
	arg_55_0:emit(var_0_0.DID_EXIT)
end

function var_0_0.PlayUIAnimation(arg_56_0, arg_56_1, arg_56_2, arg_56_3)
	local var_56_0 = arg_56_1:GetComponent(typeof(Animation))
	local var_56_1 = arg_56_1:GetComponent(typeof(UIEventTrigger))

	var_56_1.didExit:RemoveAllListeners()
	var_56_1.didExit:AddListener(function()
		var_56_1.didExit:RemoveAllListeners()
		arg_56_3()
	end)
	var_56_0:Play(arg_56_2)
end

function var_0_0.attach(arg_58_0, arg_58_1)
	return
end

function var_0_0.ClearTweens(arg_59_0, arg_59_1)
	arg_59_0:cleanManagedTween(arg_59_1)
end

function var_0_0.detach(arg_60_0, arg_60_1)
	arg_60_0._isLoaded = false

	pg.DynamicBgMgr.GetInstance():ClearBg(arg_60_0:getUIName())
	arg_60_0:disposeEvent()
	arg_60_0:ClearTweens(false)

	arg_60_0._tf = nil
end

function var_0_0.getTpl(arg_61_0, arg_61_1, arg_61_2)
	local var_61_0 = (arg_61_2 or arg_61_0._tf):Find(arg_61_1)

	var_61_0:SetParent(arg_61_0._tf, false)
	SetActive(var_61_0, false)

	return var_61_0
end

function var_0_0.setSpriteTo(arg_62_0, arg_62_1, arg_62_2, arg_62_3)
	local var_62_0 = arg_62_2:GetComponent(typeof(Image))

	var_62_0.sprite = arg_62_0._tf:Find(arg_62_1):GetComponent(typeof(Image)).sprite

	if arg_62_3 then
		var_62_0:SetNativeSize()
	end
end

function var_0_0.setImageAmount(arg_63_0, arg_63_1, arg_63_2)
	arg_63_1:GetComponent(typeof(Image)).fillAmount = arg_63_2
end

function var_0_0.setVisible(arg_64_0, arg_64_1)
	arg_64_0:ShowOrHideResUI(arg_64_1)

	if arg_64_1 then
		arg_64_0:OnVisible()
	else
		arg_64_0:OnDisVisible()
	end

	setActiveViaLayer(arg_64_0._tf, arg_64_1)
end

function var_0_0.OnVisible(arg_65_0)
	return
end

function var_0_0.OnDisVisible(arg_66_0)
	return
end

function var_0_0.onBackPressed(arg_67_0)
	arg_67_0:emit(var_0_0.ON_BACK_PRESSED)
end

return var_0_0
