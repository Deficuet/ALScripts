local var_0_0 = class("WorldPortLayer", import("..base.BaseUI"))

var_0_0.Listeners = {
	onUpdateGoods = "OnUpdateGoods",
	onUpdateMoneyCount = "OnUpdateMoneyCount",
	onUpdateTasks = "OnUpdateTasks",
	onUpdateNGoods = "OnUpdateNGoods"
}
var_0_0.TitleName = {
	"text_gangkou",
	"text_operation",
	"text_supply"
}
var_0_0.PageMain = 0
var_0_0.PageTask = 1
var_0_0.PageShop = 2
var_0_0.PageDockyard = 3
var_0_0.PageNShop = 4
var_0_0.BlurPages = {
	[var_0_0.PageTask] = true,
	[var_0_0.PageShop] = true,
	[var_0_0.PageNShop] = true
}
var_0_0.optionsPath = {
	"blur_panel/adapt/top/title/option"
}

function var_0_0.getUIName(arg_1_0)
	return "WorldPortUI"
end

function var_0_0.init(arg_2_0)
	for iter_2_0, iter_2_1 in pairs(var_0_0.Listeners) do
		arg_2_0[iter_2_0] = function(...)
			var_0_0[iter_2_1](arg_2_0, ...)
		end
	end

	arg_2_0.rtBg = arg_2_0._tf:Find("bg")
	arg_2_0.rtEnterIcon = arg_2_0.rtBg:Find("enter_icon")
	arg_2_0.rtBgNShop = arg_2_0._tf:Find("bg_2")
	arg_2_0.rtBlurPanel = arg_2_0._tf:Find("blur_panel")
	arg_2_0.rtTasks = arg_2_0.rtBlurPanel:Find("adapt/tasks")
	arg_2_0.rtShop = arg_2_0.rtBlurPanel:Find("adapt/shop")
	arg_2_0.rtPainting = arg_2_0.rtShop:Find("paint")
	arg_2_0.btnPainting = arg_2_0.rtShop:Find("paint_touch")

	setActive(arg_2_0.btnPainting, false)

	arg_2_0.rtChat = arg_2_0.rtShop:Find("chat")

	setActive(arg_2_0.rtChat, false)

	arg_2_0.rtNShop = arg_2_0.rtBlurPanel:Find("adapt/new_shop")
	arg_2_0.containerPort = arg_2_0.rtNShop:Find("frame/content/left")
	arg_2_0.tplPort = arg_2_0.containerPort:Find("port_tpl")
	arg_2_0.poolTplPort = {
		arg_2_0.tplPort
	}
	arg_2_0.rtNGoodsContainer = arg_2_0.rtNShop:Find("frame/content/right/page/view/content")
	arg_2_0.rtNShopRes = arg_2_0.rtNShop:Find("frame/content/right/page/title/res")

	local var_2_0 = Drop.New({
		type = DROP_TYPE_WORLD_ITEM,
		id = WorldItem.PortMoneyId
	})

	GetImageSpriteFromAtlasAsync(var_2_0:getIcon(), "", arg_2_0.rtNShopRes:Find("icon/Image"), false)
	setText(arg_2_0.rtNShopRes:Find("icon/name"), var_2_0:getName())

	arg_2_0.btnPurchase = arg_2_0.rtNShop:Find("frame/content/purchase/btnPurchase")
	arg_2_0.btnCancel = arg_2_0.rtNShop:Find("frame/content/purchase/mode/btnCancel")
	arg_2_0.shopPurchase = WorldShopPurchase.New(arg_2_0, arg_2_0.rtNShop:Find("frame/content/purchase"))
	arg_2_0.rtTop = arg_2_0.rtBlurPanel:Find("adapt/top")
	arg_2_0.btnBack = arg_2_0.rtTop:Find("title/back_button")
	arg_2_0.rtTopTitle = arg_2_0.rtTop:Find("title")
	arg_2_0.rtImageTitle = arg_2_0.rtTopTitle:Find("print/title")
	arg_2_0.rtImageTitleTask = arg_2_0.rtTopTitle:Find("print/title_task")
	arg_2_0.rtImageTitleShop = arg_2_0.rtTopTitle:Find("print/title_shop")
	arg_2_0.rtTopLeft = arg_2_0.rtTop:Find("left_stage")
	arg_2_0.rtTopRight = arg_2_0.rtTop:Find("right_stage")
	arg_2_0.wsWorldInfo = WSWorldInfo.New()
	arg_2_0.wsWorldInfo.transform = arg_2_0.rtTopRight:Find("display_panel/world_info")

	arg_2_0.wsWorldInfo:Setup()
	setText(arg_2_0.rtTopRight:Find("display_panel/title/title"), i18n("world_map_title_tips"))
	setText(arg_2_0.rtTopRight:Find("display_panel/title/title_en"), i18n("world_map_title_tips_en"))
	setText(arg_2_0.wsWorldInfo.transform:Find("power/bg/Word"), i18n("world_total_power"))
	setText(arg_2_0.wsWorldInfo.transform:Find("explore/mileage/Text"), i18n("world_mileage"))
	setText(arg_2_0.wsWorldInfo.transform:Find("explore/pressing/Text"), i18n("world_pressing"))

	arg_2_0.rtTopBottom = arg_2_0.rtTop:Find("bottom_stage")
	arg_2_0.btnOperation = arg_2_0.rtTopBottom:Find("btn/operation")
	arg_2_0.btnSupply = arg_2_0.rtTopBottom:Find("btn/supply")
	arg_2_0.btnDockyard = arg_2_0.rtTopBottom:Find("btn/dockyard")
	arg_2_0.resPanel = WorldResource.New(arg_2_0.rtTop:Find("title/resources"), arg_2_0.event)

	arg_2_0.resPanel:ExecuteAction("Show")

	arg_2_0.rtTaskWindow = arg_2_0._tf:Find("task_window")
	arg_2_0.wsTasks = {}
	arg_2_0.wsGoods = {}
	arg_2_0.page = -1
	arg_2_0.dirtyFlags = {}
	arg_2_0.cdTF = arg_2_0.rtShop:Find("timer_bg")
	arg_2_0.emptyTF = arg_2_0.rtShop:Find("frame/scrollview/empty")
	arg_2_0.refreshBtn = arg_2_0.rtShop:Find("refresh_btn")

	setActive(arg_2_0.refreshBtn, false)

	arg_2_0.glitchArtMaterial = arg_2_0._tf:Find("resource/material1"):GetComponent(typeof(Image)).material
	arg_2_0.singleWindow = OriginShopSingleWindow.New(arg_2_0._tf, arg_2_0.event)
	arg_2_0.multiWindow = OriginShopMultiWindow.New(arg_2_0._tf, arg_2_0.event)
end

function var_0_0.didEnter(arg_4_0)
	arg_4_0:BlurPanel(arg_4_0._tf)
	onButton(arg_4_0, arg_4_0.btnBack, function()
		if arg_4_0.isTweening then
			return
		end

		if arg_4_0.port:IsTempPort() or arg_4_0.page == var_0_0.PageMain then
			arg_4_0:EaseOutUI(function()
				arg_4_0:closeView()
			end)
		else
			arg_4_0:SetPage(var_0_0.PageMain)
		end
	end, SFX_CANCEL)
	onButton(arg_4_0, arg_4_0.btnOperation, function()
		arg_4_0:SetPage(var_0_0.PageTask)
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.btnSupply, function()
		if nowWorld():UsePortNShop() then
			arg_4_0:SetPage(var_0_0.PageNShop)
		else
			arg_4_0:SetPage(var_0_0.PageShop)
		end
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.btnDockyard, function()
		arg_4_0:emit(WorldPortMediator.OnOpenBay)
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.btnPurchase, function()
		arg_4_0.shopPurchase:setShop(arg_4_0.nGoodsPortDic[arg_4_0.nShopPortId])
		arg_4_0.shopPurchase:Switch()
	end)
	arg_4_0:UpdatePainting(arg_4_0:GetPaintingInfo())
	arg_4_0:UpdateTaskTip()
	arg_4_0:UpdateCDTip()
	arg_4_0:UpdateNShopTip()

	if arg_4_0.port:IsTempPort() then
		arg_4_0.contextData.page = WorldPortLayer.PageShop
	elseif arg_4_0.contextData.page == WorldPortLayer.PageDockyard then
		arg_4_0.contextData.page = nil
	end

	arg_4_0:SetPage(arg_4_0.contextData.page or WorldPortLayer.PageMain)
	arg_4_0:EaseInUI()
end

function var_0_0.updateShopGoodList(arg_11_0)
	arg_11_0:UpdateNShopGoods(arg_11_0.nShopPortId or arg_11_0.port.id)
end

function var_0_0.onBackPressed(arg_12_0)
	triggerButton(arg_12_0.btnBack)
end

function var_0_0.willExit(arg_13_0)
	arg_13_0:UnOverlayPanel(arg_13_0._tf)
	arg_13_0:RecyclePainting(arg_13_0.rtPainting)
	arg_13_0.singleWindow:Destroy()
	arg_13_0.multiWindow:Destroy()

	arg_13_0.contextData.isEnter = true

	if var_0_0.BlurPages[arg_13_0.page] then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_13_0.rtBlurPanel, arg_13_0._tf)
	end

	arg_13_0:CancelUITween()
	arg_13_0:DisposeTopUI()
	arg_13_0:DisposeTasks()
	arg_13_0:DisposeGoods()
	arg_13_0.atlas:RemoveListener(WorldAtlas.EventUpdateNGoodsCount, arg_13_0.onUpdateNGoods)

	arg_13_0.atlas = nil

	arg_13_0.port:RemoveListener(WorldMapPort.EventUpdateTaskIds, arg_13_0.onUpdateTasks)
	arg_13_0.port:RemoveListener(WorldMapPort.EventUpdateGoods, arg_13_0.onUpdateGoods)

	arg_13_0.port = nil

	arg_13_0.resPanel:Destroy()

	arg_13_0.resPanel = nil

	arg_13_0.refreshTimer:Stop()

	arg_13_0.refreshTimer = nil

	arg_13_0.inventory:RemoveListener(WorldInventoryProxy.EventUpdateItem, arg_13_0.onUpdateMoneyCount)

	arg_13_0.inventory = nil

	arg_13_0.taskProxy:RemoveListener(WorldTaskProxy.EventUpdateTask, arg_13_0.onUpdateTasks)

	arg_13_0.taskProxy = nil

	arg_13_0.wsWorldInfo:Dispose()

	arg_13_0.wsWorldInfo = nil
end

function var_0_0.GetPaintingInfo(arg_14_0)
	if arg_14_0.port:IsTempPort() then
		return "mingshi", false
	else
		return "tbniang", true
	end
end

function var_0_0.UpdatePainting(arg_15_0, arg_15_1, arg_15_2)
	arg_15_0.paintingName = arg_15_1

	arg_15_0._loader:GetPaintingPrefab({
		arg_15_0.rtPainting,
		arg_15_1,
		"chuanwu"
	}, false, nil)

	if arg_15_2 then
		arg_15_0:AddGlitchArtEffectForPating(arg_15_0.rtPainting)
	end
end

function var_0_0.AddGlitchArtEffectForPating(arg_16_0, arg_16_1)
	local var_16_0 = arg_16_1:GetComponentsInChildren(typeof(Image)):ToTable()

	for iter_16_0, iter_16_1 in ipairs(var_16_0) do
		iter_16_1.material = arg_16_0.glitchArtMaterial
	end
end

function var_0_0.RecyclePainting(arg_17_0, arg_17_1)
	if arg_17_1:Find("fitter").childCount > 0 then
		local var_17_0 = arg_17_1:GetComponentsInChildren(typeof(Image)):ToTable()

		for iter_17_0, iter_17_1 in ipairs(var_17_0) do
			local var_17_1 = Color.white

			if iter_17_1.material ~= iter_17_1.defaultGraphicMaterial then
				iter_17_1.material = iter_17_1.defaultGraphicMaterial

				iter_17_1.material:SetColor("_Color", var_17_1)
			end
		end

		setGray(arg_17_1, false, true)

		local var_17_2 = arg_17_1:Find("fitter"):GetChild(0)

		arg_17_0._loader:RemoveInst(arg_17_1)

		local var_17_3 = var_17_2:Find("temp_mask")

		if var_17_3 then
			Destroy(var_17_3)
		end
	end
end

function var_0_0.DisplayTopUI(arg_18_0, arg_18_1)
	setActive(arg_18_0.rtImageTitle, arg_18_1 == var_0_0.PageMain)
	setActive(arg_18_0.rtImageTitleTask, arg_18_1 == var_0_0.PageTask)
	setActive(arg_18_0.rtImageTitleShop, arg_18_1 == var_0_0.PageShop or arg_18_1 == var_0_0.PageNShop)
	setActive(arg_18_0.rtTopLeft, arg_18_1 ~= var_0_0.PageNShop)
	setActive(arg_18_0.rtTopRight, arg_18_1 == var_0_0.PageMain)
	setActive(arg_18_0.rtTopBottom, arg_18_1 == var_0_0.PageMain)
	setActive(arg_18_0.rtBg, arg_18_1 ~= var_0_0.PageNShop)
	setActive(arg_18_0.rtBgNShop, arg_18_1 == var_0_0.PageNShop)
end

function var_0_0.DisposeTopUI(arg_19_0)
	arg_19_0.wsPortLeft:Dispose()
end

function var_0_0.NewPortLeft(arg_20_0)
	local var_20_0 = WSPortLeft.New()

	var_20_0.transform = arg_20_0.rtTopLeft

	var_20_0:Setup()
	var_20_0:UpdateMap(nowWorld():GetActiveMap())

	return var_20_0
end

function var_0_0.EnterPortAnim(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_0.rtEnterIcon:GetComponent(typeof(DftAniEvent))

	if var_21_0 then
		var_21_0:SetTriggerEvent(function(arg_22_0)
			arg_21_1()
		end)
		var_21_0:SetEndEvent(function(arg_23_0)
			setActive(arg_21_0.rtEnterIcon, false)
		end)
	end

	setActive(arg_21_0.rtEnterIcon, true)
end

function var_0_0.EaseInUI(arg_24_0, arg_24_1)
	arg_24_0.isTweening = true

	local var_24_0 = {}

	arg_24_0:CancelUITween()

	if #arg_24_0.enterIcon > 0 and not arg_24_0.contextData.isEnter then
		table.insert(var_24_0, function(arg_25_0)
			setActive(arg_24_0.rtTop, false)
			arg_24_0:EnterPortAnim(function()
				setActive(arg_24_0.rtTop, true)

				return arg_25_0()
			end)
		end)
	else
		setActive(arg_24_0.rtEnterIcon, false)
	end

	seriesAsync(var_24_0, function()
		setAnchoredPosition(arg_24_0.rtTopLeft, {
			x = -arg_24_0.rtTopLeft.rect.width
		})
		setAnchoredPosition(arg_24_0.rtTopRight, {
			x = arg_24_0.rtTopRight.rect.width
		})
		setAnchoredPosition(arg_24_0.rtTopTitle, {
			y = arg_24_0.rtTopTitle.rect.height
		})
		setAnchoredPosition(arg_24_0.rtTopBottom, {
			y = -arg_24_0.rtTopRight.rect.height
		})
		LeanTween.moveX(arg_24_0.rtTopLeft, 0, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
		LeanTween.moveX(arg_24_0.rtTopRight, 0, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
		LeanTween.moveY(arg_24_0.rtTopTitle, 0, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
		LeanTween.moveY(arg_24_0.rtTopBottom, 0, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(function()
			arg_24_0.isTweening = false

			return existCall(arg_24_1)
		end))
	end)
end

function var_0_0.EaseOutUI(arg_29_0, arg_29_1)
	arg_29_0:CancelUITween()
	LeanTween.moveX(arg_29_0.rtTopLeft, -arg_29_0.rtTopLeft.rect.width, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
	LeanTween.moveX(arg_29_0.rtTopRight, arg_29_0.rtTopRight.rect.width, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
	LeanTween.moveY(arg_29_0.rtTopTitle, arg_29_0.rtTopTitle.rect.height, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine)
	LeanTween.moveY(arg_29_0.rtTopBottom, -arg_29_0.rtTopRight.rect.height, WorldConst.UIEaseDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(function()
		arg_29_0.isTweening = false

		return existCall(arg_29_1)
	end))
end

function var_0_0.CancelUITween(arg_31_0)
	LeanTween.cancel(go(arg_31_0.rtTopTitle))
	LeanTween.cancel(go(arg_31_0.rtTopLeft))
	LeanTween.cancel(go(arg_31_0.rtTopRight))
	LeanTween.cancel(go(arg_31_0.rtTopBottom))
end

function var_0_0.SetPlayer(arg_32_0, arg_32_1)
	arg_32_0.player = arg_32_1

	arg_32_0.resPanel:ActionInvoke("setPlayer", arg_32_1)
end

function var_0_0.SetAtlas(arg_33_0, arg_33_1)
	arg_33_0.atlas = arg_33_1

	arg_33_0.atlas:AddListener(WorldAtlas.EventUpdateNGoodsCount, arg_33_0.onUpdateNGoods)

	arg_33_0.nGoodsDic = {}
	arg_33_0.nGoodsPortDic = {}

	for iter_33_0, iter_33_1 in pairs(arg_33_1.nShopGoodsDic) do
		arg_33_0.nGoodsDic[iter_33_0] = Goods.Create({
			id = iter_33_0,
			count = iter_33_1
		}, Goods.TYPE_WORLD_NSHOP)

		local var_33_0 = arg_33_0.nGoodsDic[iter_33_0]:getConfig("port_id")

		arg_33_0.nGoodsPortDic[var_33_0] = arg_33_0.nGoodsPortDic[var_33_0] or {}

		table.insert(arg_33_0.nGoodsPortDic[var_33_0], arg_33_0.nGoodsDic[iter_33_0])
	end

	for iter_33_2, iter_33_3 in pairs(arg_33_0.nGoodsPortDic) do
		table.sort(iter_33_3, CompareFuncs({
			function(arg_34_0)
				return -arg_34_0:getConfig("priority")
			end,
			function(arg_35_0)
				return arg_35_0.id
			end
		}))
	end
end

function var_0_0.SetPort(arg_36_0, arg_36_1)
	local var_36_0 = nowWorld()

	arg_36_0.port = arg_36_1

	arg_36_0.port:AddListener(WorldMapPort.EventUpdateTaskIds, arg_36_0.onUpdateTasks)
	arg_36_0.port:AddListener(WorldMapPort.EventUpdateGoods, arg_36_0.onUpdateGoods)
	arg_36_0:SetBg(arg_36_0.port.id)

	arg_36_0.refreshTimer = Timer.New(function()
		if arg_36_0.port:IsValid() then
			arg_36_0:UpdateRefreshTime(arg_36_0.port.expiredTime - pg.TimeMgr.GetInstance():GetServerTime())
		else
			arg_36_0:emit(WorldPortMediator.OnReqPort, var_36_0:GetActiveMap().id)
		end
	end, 1, -1)

	arg_36_0.refreshTimer:Start()
	arg_36_0.refreshTimer.func()

	local var_36_1 = var_36_0:GetActiveMap():GetFleet()

	arg_36_0.wsPortLeft = arg_36_0:NewPortLeft()

	local var_36_2 = arg_36_0.port:GetRealm()

	setActive(arg_36_0.btnOperation, var_36_2 == 0 or var_36_2 == var_36_0:GetRealm())
	setActive(arg_36_0.btnDockyard, var_36_2 == 0 or var_36_2 == var_36_0:GetRealm())
	setActive(arg_36_0.btnSupply, arg_36_0.nGoodsPortDic[arg_36_1.id])
	setActive(arg_36_0.resPanel._tf, var_36_0:IsSystemOpen(WorldConst.SystemResource))

	arg_36_0.inventory = var_36_0:GetInventoryProxy()

	arg_36_0.inventory:AddListener(WorldInventoryProxy.EventUpdateItem, arg_36_0.onUpdateMoneyCount)
	arg_36_0:OnUpdateMoneyCount()

	arg_36_0.taskProxy = var_36_0:GetTaskProxy()

	arg_36_0.taskProxy:AddListener(WorldTaskProxy.EventUpdateTask, arg_36_0.onUpdateTasks)
end

function var_0_0.SetBg(arg_38_0, arg_38_1)
	arg_38_0.portBg = pg.world_port_data[arg_38_1].port_bg

	setImageAlpha(arg_38_0.rtBg, #arg_38_0.portBg > 0 and 1 or 0)

	if #arg_38_0.portBg > 0 then
		GetImageSpriteFromAtlasAsync("world/port/" .. arg_38_0.portBg, "", arg_38_0.rtBg)
	end

	arg_38_0.enterIcon = pg.world_port_data[arg_38_1].port_entrance_icon

	setActive(arg_38_0.rtEnterIcon, #arg_38_0.enterIcon > 0)

	if #arg_38_0.enterIcon > 0 then
		GetImageSpriteFromAtlasAsync("world/porttitle/" .. arg_38_0.enterIcon, "", arg_38_0.rtEnterIcon, false)
	end

	GetImageSpriteFromAtlasAsync("world/portword/" .. arg_38_0.portBg, "", arg_38_0.rtImageTitle, true)
	GetImageSpriteFromAtlasAsync("world/portword/" .. arg_38_0.portBg .. "_en", "", arg_38_0.rtImageTitle:Find("Image"), true)
end

function var_0_0.OnUpdateTasks(arg_39_0)
	arg_39_0:UpdateTaskTip()
	arg_39_0:SetPageDirty(var_0_0.PageTask)

	if arg_39_0.page == var_0_0.PageTask then
		arg_39_0:UpdateTasks()
	end
end

function var_0_0.OnUpdateGoods(arg_40_0)
	arg_40_0:UpdateCDTip()
	arg_40_0:SetPageDirty(var_0_0.PageShop)

	if arg_40_0.page == var_0_0.PageShop then
		arg_40_0:UpdateGoods()
	end
end

function var_0_0.OnUpdateNGoods(arg_41_0, arg_41_1, arg_41_2, arg_41_3, arg_41_4)
	if arg_41_0.page == var_0_0.PageNShop then
		local var_41_0 = arg_41_0.nGoodsDic[arg_41_3]

		var_41_0.buyCount = arg_41_4

		local var_41_1 = arg_41_0.rtNGoodsDic[arg_41_3]

		setText(var_41_1:Find("count_contain/count"), var_41_0:GetPurchasableCnt() .. "/" .. var_41_0:GetLimitGoodCount())
		setActive(var_41_1:Find("mask"), not var_41_0:canPurchase())
		setActive(var_41_1:Find("new"), false)

		if arg_41_0.shopPurchase:IsOn() then
			arg_41_0.shopPurchase:Switch()
		end
	else
		arg_41_0:SetPageDirty(var_0_0.PageNShop)
	end
end

function var_0_0.SetPage(arg_42_0, arg_42_1)
	if arg_42_0.page ~= arg_42_1 then
		if var_0_0.BlurPages[arg_42_0.page or 0] ~= var_0_0.BlurPages[arg_42_1] then
			if var_0_0.BlurPages[arg_42_1] then
				pg.UIMgr.GetInstance():BlurPanel(arg_42_0.rtBlurPanel)
			else
				pg.UIMgr.GetInstance():UnOverlayPanel(arg_42_0.rtBlurPanel, arg_42_0._tf)
			end
		end

		if arg_42_1 == var_0_0.PageShop and arg_42_0.paintingName == "buzhihuo_shop" then
			arg_42_0:showRandomShipWord(pg.navalacademy_shoppingstreet_template[1].words_enter, true, "enter")
		end

		arg_42_0.page = arg_42_1

		arg_42_0:UpdatePage()

		arg_42_0.contextData.page = arg_42_1
	end
end

function var_0_0.SetPageDirty(arg_43_0, arg_43_1)
	arg_43_0.dirtyFlags[arg_43_1] = true
end

function var_0_0.IsPageDirty(arg_44_0, arg_44_1)
	return arg_44_0.dirtyFlags[arg_44_1] == true or arg_44_0.dirtyFlags[arg_44_1] == nil
end

function var_0_0.UpdatePage(arg_45_0)
	local var_45_0 = arg_45_0.page

	if arg_45_0.shopPurchase and arg_45_0.shopPurchase:IsOn() and var_45_0 ~= var_0_0.PageNShop then
		arg_45_0.shopPurchase:Switch()
	end

	arg_45_0:DisplayTopUI(var_45_0)
	setActive(arg_45_0.rtTasks, var_45_0 == var_0_0.PageTask)
	setActive(arg_45_0.rtShop, var_45_0 == var_0_0.PageShop)
	setActive(arg_45_0.rtNShop, var_45_0 == var_0_0.PageNShop)

	if arg_45_0:IsPageDirty(var_45_0) then
		if var_45_0 == var_0_0.PageTask then
			arg_45_0:UpdateTasks()
		elseif var_45_0 == var_0_0.PageShop then
			arg_45_0:UpdateGoods()
		elseif var_45_0 == var_0_0.PageNShop then
			arg_45_0:UpdateNShopPorts()
		end
	end
end

function var_0_0.UpdateTasks(arg_46_0)
	arg_46_0.dirtyFlags[var_0_0.PageTask] = false

	local var_46_0 = arg_46_0.rtTasks:Find("frame/viewport/content")
	local var_46_1 = var_46_0:GetChild(0)
	local var_46_2 = _.map(arg_46_0.port.taskIds, function(arg_47_0)
		return WorldTask.New({
			id = arg_47_0
		})
	end)

	table.sort(var_46_2, CompareFuncs(WorldTask.sortDic))
	UIItemList.StaticAlign(var_46_0, var_46_1, #var_46_2, function(arg_48_0, arg_48_1, arg_48_2)
		local var_48_0 = arg_48_1 + 1

		if arg_48_0 == UIItemList.EventUpdate then
			local var_48_1 = var_46_2[var_48_0]

			arg_46_0.wsTasks[var_48_0] = arg_46_0.wsTasks[var_48_0] or WSPortTask.New(arg_48_2)

			local var_48_2 = arg_46_0.wsTasks[var_48_0]

			var_48_2:Setup(var_48_1)
			onButton(arg_46_0, var_48_2.btnInactive, function()
				arg_46_0:emit(WorldPortMediator.OnAccepetTask, var_48_1, arg_46_0.port.id)
			end, SFX_PANEL)
			onButton(arg_46_0, var_48_2.btnOnGoing, function()
				arg_46_0:showTaskWindow(var_48_1)
			end, SFX_PANEL)
			onButton(arg_46_0, var_48_2.btnFinished, function()
				arg_46_0:emit(WorldPortMediator.OnSubmitTask, var_48_1)
			end, SFX_PANEL)

			function var_48_2.onDrop(arg_52_0)
				arg_46_0:emit(var_0_0.ON_DROP, arg_52_0)
			end
		end
	end)

	local var_46_3 = arg_46_0.rtTasks:Find("frame/empty")

	setActive(var_46_3, #var_46_2 == 0)
end

function var_0_0.DisposeTasks(arg_53_0)
	_.each(arg_53_0.wsTasks, function(arg_54_0)
		arg_54_0:Dispose()
	end)

	arg_53_0.wsTasks = {}
end

function var_0_0.UpdateGoods(arg_55_0)
	arg_55_0.dirtyFlags[var_0_0.PageShop] = false

	local var_55_0 = arg_55_0.rtShop:Find("frame/scrollview/view")
	local var_55_1 = var_55_0:GetChild(0)
	local var_55_2 = underscore.to_array(arg_55_0.port.goods)

	table.sort(var_55_2, CompareFuncs({
		function(arg_56_0)
			return -arg_56_0.config.priority
		end,
		function(arg_57_0)
			return arg_57_0.id
		end
	}))
	UIItemList.StaticAlign(var_55_0, var_55_1, #var_55_2, function(arg_58_0, arg_58_1, arg_58_2)
		arg_58_1 = arg_58_1 + 1

		if arg_58_0 == UIItemList.EventUpdate then
			local var_58_0 = var_55_2[arg_58_1]

			arg_55_0.wsGoods[arg_58_1] = arg_55_0.wsGoods[arg_58_1] or WSPortGoods.New(arg_58_2)

			local var_58_1 = arg_55_0.wsGoods[arg_58_1]

			var_58_1:Setup(var_58_0)
			onButton(arg_55_0, var_58_1.transform, function()
				if var_58_0.count > 0 then
					pg.MsgboxMgr.GetInstance():ShowMsgBox({
						yesText = "text_buy",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = var_58_0.item,
						onYes = function()
							arg_55_0:emit(WorldPortMediator.OnBuyGoods, var_58_0)
						end
					})
				end
			end, SFX_PANEL)
		end
	end)
end

function var_0_0.DisposeGoods(arg_61_0)
	_.each(arg_61_0.wsGoods, function(arg_62_0)
		arg_62_0:Dispose()
	end)

	arg_61_0.wsGoods = {}
end

function var_0_0.UpdateNShopPorts(arg_63_0)
	arg_63_0.dirtyFlags[var_0_0.PageNShop] = false

	local var_63_0 = underscore.keys(arg_63_0.nGoodsPortDic)

	table.sort(var_63_0)

	for iter_63_0, iter_63_1 in ipairs(var_63_0) do
		if not arg_63_0.poolTplPort[iter_63_0] then
			table.insert(arg_63_0.poolTplPort, cloneTplTo(arg_63_0.tplPort, arg_63_0.containerPort))
		end

		local var_63_1 = arg_63_0.poolTplPort[iter_63_0]

		setText(var_63_1:Find("Text"), pg.world_port_data[iter_63_1].name)
		setActive(var_63_1:Find("tip"), arg_63_0.atlas.markPortDic.newGoods[iter_63_1])
		onToggle(arg_63_0, var_63_1, function(arg_64_0)
			if arg_64_0 then
				if arg_63_0.nShopPortId == iter_63_1 then
					return
				end

				setActive(var_63_1:Find("tip"), false)
				arg_63_0.atlas:UpdatePortMarkNShop(iter_63_1, false)
				arg_63_0:UpdateNShopTip()
				arg_63_0:UpdateNShopGoods(iter_63_1)
				arg_63_0.shopPurchase:setShop(arg_63_0.nGoodsPortDic[arg_63_0.nShopPortId])
				arg_63_0.shopPurchase:Reset()
			end
		end, SFX_PANEL)
		triggerToggle(var_63_1, iter_63_1 == arg_63_0.port.id)
	end
end

function var_0_0.UpdateNShopGoods(arg_65_0, arg_65_1)
	arg_65_0.nShopPortId = arg_65_1

	local var_65_0 = arg_65_0.atlas:GetPressingUnlockCount()
	local var_65_1 = arg_65_0.atlas:GetPressingUnlockRecordCount(arg_65_1)
	local var_65_2 = {}

	for iter_65_0, iter_65_1 in ipairs(arg_65_0.nGoodsPortDic[arg_65_1]) do
		local var_65_3 = iter_65_1:getConfig("unlock_num")

		var_65_2[var_65_3] = var_65_2[var_65_3] or {}

		table.insert(var_65_2[var_65_3], iter_65_1)
	end

	arg_65_0.rtNGoodsDic = {}

	local var_65_4 = underscore.keys(var_65_2)

	table.sort(var_65_4)
	UIItemList.StaticAlign(arg_65_0.rtNGoodsContainer, arg_65_0.rtNGoodsContainer:Find("group"), #var_65_4, function(arg_66_0, arg_66_1, arg_66_2)
		arg_66_1 = arg_66_1 + 1

		if arg_66_0 == UIItemList.EventUpdate then
			local var_66_0 = var_65_4[arg_66_1]

			setActive(arg_66_2:Find("title"), arg_66_1 > 1)
			setText(arg_66_2:Find("title/other/Text"), i18n("world_instruction_port_goods_locked"))
			setText(arg_66_2:Find("title/other/progress"), math.min(var_65_0, var_66_0) .. "/" .. var_66_0)

			local var_66_1 = arg_66_2:Find("container")

			UIItemList.StaticAlign(var_66_1, var_66_1:Find("item_tpl"), #var_65_2[var_66_0], function(arg_67_0, arg_67_1, arg_67_2)
				arg_67_1 = arg_67_1 + 1

				if arg_67_0 == UIItemList.EventUpdate then
					local var_67_0 = var_65_2[var_66_0][arg_67_1]

					arg_65_0.rtNGoodsDic[var_67_0.id] = arg_67_2

					local var_67_1 = var_67_0:getDropInfo()

					updateDrop(arg_67_2:Find("IconTpl"), var_67_1)
					setText(arg_67_2:Find("name_mask/name"), shortenString(var_67_1:getConfig("name"), 6))

					local var_67_2 = var_67_0:GetPriceInfo()

					GetImageSpriteFromAtlasAsync(var_67_2:getIcon(), "", arg_67_2:Find("consume/contain/icon"), false)
					setText(arg_67_2:Find("consume/contain/Text"), var_67_2.count)
					setText(arg_67_2:Find("count_contain/count"), var_67_0:GetPurchasableCnt() .. "/" .. var_67_0:GetLimitGoodCount())
					setText(arg_67_2:Find("count_contain/label"), i18n("activity_shop_exchange_count"))
					setText(arg_67_2:Find("mask/tag/sellout_tag"), i18n("word_sell_out"))
					setActive(arg_67_2:Find("mask"), not var_67_0:canPurchase())
					setText(arg_67_2:Find("lock/Image/Text"), i18n("word_sell_lock"))
					setActive(arg_67_2:Find("lock"), var_65_0 < var_66_0)
					setActive(arg_67_2:Find("new"), var_67_0.buyCount == 0 and var_65_1 < var_66_0 and var_66_0 <= var_65_0)

					local var_67_3 = arg_65_0.shopPurchase:isInShoppingCart(var_67_0.id)

					setActive(arg_67_2:Find("select"), var_65_0 >= var_66_0 and arg_65_0.shopPurchase:IsOn())
					setActive(arg_67_2:Find("select/on"), var_67_3)
					onButton(arg_65_0, arg_67_2, function()
						if arg_65_0.shopPurchase:IsOn() then
							arg_65_0.shopPurchase:updateShoppingCart(var_67_0, function()
								local var_69_0 = arg_65_0.shopPurchase:isInShoppingCart(var_67_0.id)

								setActive(arg_67_2:Find("select/on"), var_69_0)

								if var_69_0 then
									setText(arg_67_2:Find("count_contain/count"), string.format("%d/%d", arg_65_0.shopPurchase:getGoodBuyCount(var_67_0.id), var_67_0:GetPurchasableCnt()))
									setText(arg_67_2:Find("count_contain/label"), i18n("world_shop_purchase_count"))
								else
									setText(arg_67_2:Find("count_contain/count"), var_67_0:GetPurchasableCnt() .. "/" .. var_67_0:GetLimitGoodCount())
									setText(arg_67_2:Find("count_contain/label"), i18n("activity_shop_exchange_count"))
								end
							end)

							return
						end

						;(var_67_0:GetLimitGoodCount() > 1 and arg_65_0.multiWindow or arg_65_0.singleWindow):ExecuteAction("Open", var_67_0, function(arg_70_0, arg_70_1)
							arg_65_0:emit(WorldPortMediator.OnBuyNShopGoods, {
								[arg_70_0.id] = {
									vo = arg_70_0,
									buyCount = arg_70_1
								}
							})
						end)
					end, SFX_PANEL)
				end
			end)
		end
	end)
	arg_65_0.atlas:SetPressingUnlockRecordCount(arg_65_1, var_65_0)
end

function var_0_0.OnUpdateMoneyCount(arg_71_0, arg_71_1, arg_71_2, arg_71_3)
	if not arg_71_1 or arg_71_3.id == WorldItem.PortMoneyId then
		local var_71_0 = arg_71_0.inventory:GetItemCount(WorldItem.PortMoneyId)

		setText(arg_71_0.rtShop:Find("quick_count/value"), var_71_0)
		setText(arg_71_0.rtNShopRes:Find("Text"), var_71_0)
	end
end

function var_0_0.UpdateRefreshTime(arg_72_0, arg_72_1)
	setText(arg_72_0.cdTF:Find("Text"), pg.TimeMgr.GetInstance():DescCDTime(arg_72_1))
end

function var_0_0.UpdateCDTip(arg_73_0)
	setActive(arg_73_0.cdTF, #arg_73_0.port.goods > 0 and not arg_73_0.port:IsTempPort())
	setActive(arg_73_0.emptyTF, #arg_73_0.port.goods == 0)

	if not nowWorld():UsePortNShop() then
		setActive(arg_73_0.btnSupply:Find("new"), nowWorld():GetAtlas().markPortDic.goods[arg_73_0.port.id])
	end
end

function var_0_0.UpdateTaskTip(arg_74_0)
	setActive(arg_74_0.btnOperation:Find("new"), false)
end

function var_0_0.UpdateNShopTip(arg_75_0)
	if nowWorld():UsePortNShop() then
		setActive(arg_75_0.btnSupply:Find("new"), arg_75_0.atlas:GetAnyPortMarkNShop())
	end
end

function var_0_0.showTaskWindow(arg_76_0, arg_76_1)
	local var_76_0 = arg_76_1.config.rare_task_icon
	local var_76_1 = arg_76_0.rtTaskWindow:Find("main_window/left_panel")

	setActive(var_76_1:Find("bg"), arg_76_1:IsSpecialType())

	if #var_76_0 > 0 then
		GetImageSpriteFromAtlasAsync("shipyardicon/" .. var_76_0, "", var_76_1:Find("card"), true)
	else
		GetImageSpriteFromAtlasAsync("ui/worldportui_atlas", "nobody", var_76_1:Find("card"), true)
	end

	local var_76_2 = arg_76_0.rtTaskWindow:Find("main_window/right_panel")

	setText(var_76_2:Find("title/Text"), arg_76_1.config.name)
	setText(var_76_2:Find("content/desc"), arg_76_1.config.rare_task_text)
	setText(var_76_2:Find("content/slider_progress/Text"), arg_76_1:getProgress() .. "/" .. arg_76_1:getMaxProgress())
	setSlider(var_76_2:Find("content/slider"), 0, arg_76_1:getMaxProgress(), arg_76_1:getProgress())

	local var_76_3 = var_76_2:Find("content/item_tpl")
	local var_76_4 = var_76_2:Find("content/award_bg/panel/content")
	local var_76_5 = arg_76_1.config.show

	removeAllChildren(var_76_4)

	for iter_76_0, iter_76_1 in ipairs(var_76_5) do
		local var_76_6 = cloneTplTo(var_76_3, var_76_4)
		local var_76_7 = {
			type = iter_76_1[1],
			id = iter_76_1[2],
			count = iter_76_1[3]
		}

		updateDrop(var_76_6, var_76_7)
		onButton(arg_76_0, var_76_6, function()
			arg_76_0:emit(var_0_0.ON_DROP, var_76_7)
		end, SFX_PANEL)
		setActive(var_76_6, true)
	end

	setActive(var_76_3, false)
	setActive(var_76_2:Find("content/award_bg/arror"), #var_76_5 > 3)
	onButton(arg_76_0, var_76_2:Find("btn_close"), function()
		arg_76_0:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(arg_76_0, arg_76_0.rtTaskWindow:Find("bg"), function()
		arg_76_0:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(arg_76_0, var_76_2:Find("btn_go"), function()
		arg_76_0:hideTaskWindow()
		arg_76_0:emit(WorldPortMediator.OnTaskGoto, arg_76_1.id)
	end, SFX_PANEL)
	setButtonEnabled(var_76_2:Find("btn_go"), arg_76_1:GetFollowingAreaId() or arg_76_1:GetFollowingEntrance())
	setActive(arg_76_0.rtTaskWindow, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_76_0.rtTaskWindow)
end

function var_0_0.hideTaskWindow(arg_81_0)
	setActive(arg_81_0.rtTaskWindow, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_81_0.rtTaskWindow, arg_81_0._tf)
end

return var_0_0
