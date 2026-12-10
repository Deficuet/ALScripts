local var_0_0 = class("AttireAchievementPanel", import("...base.BaseSubView"))

local function var_0_1(arg_1_0)
	local var_1_0 = {}

	local function var_1_1(arg_2_0)
		arg_2_0._go = arg_1_0
		arg_2_0._tf = arg_2_0._go.transform
		arg_2_0.info = arg_2_0._tf:Find("info")
		arg_2_0.empty = arg_2_0._tf:Find("empty")
		arg_2_0.icon = arg_2_0._tf:Find("info/icon")
		arg_2_0.now = arg_2_0._tf:Find("info/now")
		arg_2_0.selected = arg_2_0._tf:Find("info/selected")
		arg_2_0.nameTxt = arg_2_0._tf:Find("info/label/Text")
		arg_2_0.tags = {
			arg_2_0._tf:Find("info/tags/new"),
			arg_2_0._tf:Find("info/tags/e")
		}
		arg_2_0.print5 = arg_2_0._tf:Find("prints/line5")
		arg_2_0.print6 = arg_2_0._tf:Find("prints/line6")
	end

	function var_1_0.GetLoader(arg_3_0)
		return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
	end

	function var_1_0.Update(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
		arg_4_0.trophy = arg_4_1

		if arg_4_0.trophy then
			local var_4_0 = arg_4_0.trophy:isLoverLetter()

			setActive(arg_4_0.icon, not var_4_0)
			setActive(arg_4_0.now, var_4_0)

			if var_4_0 then
				arg_4_0.GetLoader():GetLoveLetterMedal(arg_4_0.now:Find("medal"), arg_4_0.trophy, {
					hideMark = true
				})
				setText(arg_4_0.nameTxt, arg_4_1:getName())
			else
				arg_4_0.GetLoader():GetImageSprite("medal/" .. arg_4_1:getConfig("icon"), "", arg_4_0.icon, true)
				setText(arg_4_0.nameTxt, arg_4_1:getConfig("name"))
			end

			setActive(arg_4_0.tags[1], arg_4_1:isNew())
			arg_4_0:UpdateSelected(arg_4_2)
		end

		setActive(arg_4_0.print5, not arg_4_3)
		setActive(arg_4_0.print6, not arg_4_3)
		setActive(arg_4_0.info, arg_4_0.trophy)
		setActive(arg_4_0.empty, not arg_4_0.trophy)
	end

	function var_1_0.UpdateSelected(arg_5_0, arg_5_1)
		setActive(arg_5_0.selected, arg_5_1)
		setActive(arg_5_0.tags[2], arg_5_1)
	end

	function var_1_0.Dispose(arg_6_0)
		if arg_6_0.now:Find("medal").childCount > 0 then
			arg_6_0.GetLoader():RemoveInst(arg_6_0.now:Find("medal"))
			arg_6_0.GetLoader():RemoveInst(arg_6_0.icon)
		end
	end

	var_1_1(var_1_0)

	return var_1_0
end

local function var_0_2(arg_7_0)
	local var_7_0 = {}

	local function var_7_1(arg_8_0)
		arg_8_0._tf = arg_7_0
		arg_8_0.uiList = UIItemList.New(arg_8_0._tf:Find("list"), arg_8_0._tf:Find("list/tpl"))
	end

	function var_7_0.GetLoader(arg_9_0)
		return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
	end

	function var_7_0.Update(arg_10_0, arg_10_1)
		arg_10_0.uiList:make(function(arg_11_0, arg_11_1, arg_11_2)
			if arg_11_0 == UIItemList.EventUpdate then
				local var_11_0 = arg_10_1[arg_11_1 + 1]
				local var_11_1 = var_11_0 > 1000000000 and LoveLetterTrophy.New({
					id = var_11_0
				}) or Trophy.New({
					id = var_11_0
				})
				local var_11_2 = arg_11_2:Find("icon")
				local var_11_3 = arg_11_2:Find("now")
				local var_11_4 = var_11_1:isLoverLetter()

				setActive(var_11_2, not var_11_4)
				setActive(var_11_3, var_11_4)

				if var_11_4 then
					arg_10_0.GetLoader():GetLoveLetterMedal(var_11_3:Find("medal"), var_11_1, {
						hideMark = true
					})
				else
					arg_10_0.GetLoader():GetImageSprite("medal/s_" .. var_11_1:getConfig("icon"), "", var_11_2, true)
				end
			end
		end)
		arg_10_0.uiList:align(#arg_10_1)
	end

	function var_7_0.Dispose(arg_12_0)
		arg_12_0.uiList:each(function(arg_13_0, arg_13_1)
			arg_12_0.GetLoader():RemoveInst(arg_13_1:Find("now/medal"))
			arg_12_0.GetLoader():RemoveInst(arg_13_1:Find("icon"))
		end)
	end

	var_7_1(var_7_0)

	return var_7_0
end

function var_0_0.getUIName(arg_14_0)
	return "AttireAchievementUI"
end

function var_0_0.OnInit(arg_15_0)
	arg_15_0.listPanel = arg_15_0._tf:Find("list_panel")
	arg_15_0.scolrect = arg_15_0.listPanel:Find("scrollrect/content"):GetComponent("LScrollRect")
	arg_15_0.totalCount = arg_15_0._tf:Find("total_count/Text"):GetComponent(typeof(Text))
	arg_15_0.selectedTxt = arg_15_0.listPanel:Find("selected_bg/Text"):GetComponent(typeof(Text))
	arg_15_0.toggle = arg_15_0.listPanel:Find("toggle")

	function arg_15_0.scolrect.onInitItem(arg_16_0)
		arg_15_0:OnInitItem(arg_16_0)
	end

	function arg_15_0.scolrect.onUpdateItem(arg_17_0, arg_17_1)
		arg_15_0:OnUpdateItem(arg_17_0, arg_17_1)
	end

	arg_15_0.confirmBtn = arg_15_0._tf:Find("list_panel/confirm")

	onButton(arg_15_0, arg_15_0.confirmBtn, function()
		if #arg_15_0.contextData.selectedMedalList == #arg_15_0.playerVO.displayTrophyList and underscore.all(underscore.keys(arg_15_0.contextData.selectedMedalList), function(arg_19_0)
			return arg_15_0.contextData.selectedMedalList[arg_19_0] == arg_15_0.playerVO.displayTrophyList[arg_19_0]
		end) then
			return
		end

		arg_15_0.event:emit(AttireMediator.ON_CHANGE_MEDAL_DISPLAY, arg_15_0.contextData.selectedMedalList)
	end, SFX_PANEL)

	arg_15_0.descPanel = var_0_2(arg_15_0._tf:Find("desc_panel"))
	arg_15_0.selectMaxLevel = true

	onToggle(arg_15_0, arg_15_0.toggle, function(arg_20_0)
		arg_15_0.selectMaxLevel = arg_20_0

		arg_15_0:Filter()
	end)

	arg_15_0.cards = {}
	arg_15_0.emptyPage = BaseEmptyListPage.New(arg_15_0.listPanel, arg_15_0.event)
end

function var_0_0.UpdateselectedTxt(arg_21_0)
	local var_21_0 = arg_21_0.contextData.selectedMedalList or {}

	arg_21_0.selectedTxt.text = #var_21_0 .. "/5"
end

function var_0_0.OnInitItem(arg_22_0, arg_22_1)
	local var_22_0 = var_0_1(arg_22_1)

	arg_22_0.cards[arg_22_1] = var_22_0

	onButton(arg_22_0, var_22_0._go, function()
		if not var_22_0.trophy then
			return
		end

		local var_23_0 = arg_22_0.contextData.selectedMedalList or {}
		local var_23_1 = var_22_0.trophy.id

		if table.contains(var_23_0, var_23_1) then
			table.removebyvalue(var_23_0, var_23_1)
			var_22_0:UpdateSelected(false)
		elseif #var_23_0 >= 5 then
			return
		else
			table.insert(var_23_0, var_23_1)
			var_22_0:UpdateSelected(true)
		end

		arg_22_0.contextData.selectedMedalList = var_23_0

		arg_22_0.descPanel:Update(arg_22_0.contextData.selectedMedalList)
		arg_22_0:UpdateselectedTxt()
	end, SFX_PANEL)
end

function var_0_0.OnUpdateItem(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = arg_24_0.cards[arg_24_2]

	if not var_24_0 then
		arg_24_0:OnInitItem(arg_24_2)

		var_24_0 = arg_24_0.cards[arg_24_2]
	end

	local var_24_1 = arg_24_0.displayVOs[arg_24_1 + 1]
	local var_24_2 = arg_24_1 < arg_24_0.scolrect.content:GetComponent(typeof(GridLayoutGroup)).constraintCount

	if var_24_1 then
		local var_24_3 = table.contains(arg_24_0.contextData.selectedMedalList, var_24_1.id)

		var_24_0:Update(var_24_1, var_24_3, var_24_2)
	else
		var_24_0:Update(var_24_1, false, var_24_2)
	end
end

function var_0_0.Update(arg_25_0, arg_25_1, arg_25_2)
	arg_25_0.playerVO = arg_25_2
	arg_25_0.trophys = arg_25_1.trophys

	for iter_25_0, iter_25_1 in ipairs(arg_25_1.loveTrophys) do
		arg_25_0.trophys[iter_25_1.id] = iter_25_1
	end

	arg_25_0.contextData.selectedMedalList = Clone(arg_25_0.playerVO.displayTrophyList) or {}

	arg_25_0.descPanel:Update(arg_25_0.contextData.selectedMedalList)
	arg_25_0:UpdateselectedTxt()
	arg_25_0:Filter()

	arg_25_0.totalCount.text = arg_25_0:getTotalCnt()

	local var_25_0 = arg_25_0:getTotalCnt()

	if var_25_0 <= 0 then
		arg_25_0.emptyPage:ExecuteAction("ShowOrHide", true)
		arg_25_0.emptyPage:ExecuteAction("SetEmptyText", i18n("decoration_medal_placeholder"))
		arg_25_0.emptyPage:ExecuteAction("SetPosY", {
			x = 0,
			y = 22
		})
		setActive(arg_25_0.listPanel:Find("scrollrect"), false)
	elseif var_25_0 > 0 and arg_25_0.emptyPage:GetLoaded() then
		arg_25_0.emptyPage:ExecuteAction("ShowOrHide", false)
		setActive(arg_25_0.listPanel:Find("scrollrect"), true)
	end
end

function var_0_0.getTotalCnt(arg_26_0)
	local var_26_0 = 0

	for iter_26_0, iter_26_1 in pairs(arg_26_0.trophys) do
		if iter_26_1:isClaimed() and not iter_26_1:isHide() then
			var_26_0 = var_26_0 + 1
		end
	end

	return var_26_0
end

function var_0_0.Filter(arg_27_0)
	arg_27_0.displayVOs = {}

	local function var_27_0(arg_28_0)
		local var_28_0 = arg_27_0.trophys[arg_28_0:getConfig("next")]

		return var_28_0 and var_28_0:isClaimed() and not var_28_0:isHide()
	end

	for iter_27_0, iter_27_1 in pairs(arg_27_0.trophys) do
		if iter_27_1:isClaimed() and not iter_27_1:isHide() and (not arg_27_0.selectMaxLevel or not var_27_0(iter_27_1)) then
			table.insert(arg_27_0.displayVOs, iter_27_1)
		end
	end

	table.sort(arg_27_0.displayVOs, CompareFuncs({
		function(arg_29_0)
			return arg_29_0.id
		end
	}))

	local var_27_1 = arg_27_0.scolrect.content:GetComponent(typeof(GridLayoutGroup)).constraintCount
	local var_27_2 = var_27_1 - #arg_27_0.displayVOs % var_27_1

	if var_27_2 == var_27_1 then
		var_27_2 = 0
	end

	local var_27_3 = var_27_1 * arg_27_0:GetColumn()

	if var_27_3 > #arg_27_0.displayVOs then
		var_27_2 = var_27_3 - #arg_27_0.displayVOs
	end

	for iter_27_2 = 1, var_27_2 do
		table.insert(arg_27_0.displayVOs, false)
	end

	arg_27_0.scolrect:SetTotalCount(#arg_27_0.displayVOs, -1)
end

function var_0_0.GetColumn(arg_30_0)
	return 2
end

function var_0_0.OnDestroy(arg_31_0)
	arg_31_0.descPanel:Dispose()

	if arg_31_0.emptyPage then
		arg_31_0.emptyPage:Destroy()

		arg_31_0.emptyPage = nil
	end

	if arg_31_0.cards then
		for iter_31_0, iter_31_1 in pairs(arg_31_0.cards) do
			iter_31_1:Dispose()
		end

		arg_31_0.cards = nil
	end
end

return var_0_0
