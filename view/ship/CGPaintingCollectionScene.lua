local var_0_0 = class("CGPaintingCollectionScene", import("..base.BaseUI"))
local var_0_1 = 9

function var_0_0.getUIName(arg_1_0)
	return "CGPaintingCollectionUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = {}

	return table.insertto(var_2_0, var_0_0.super.getResource(arg_2_0))
end

function var_0_0.init(arg_3_0)
	arg_3_0._cgPaintingConfigList = CgSkin.GetCgConfigList()
	arg_3_0._initGridCount = math.max(#arg_3_0._cgPaintingConfigList, var_0_1)
end

function var_0_0.didEnter(arg_4_0)
	arg_4_0._ad = findTF(arg_4_0._tf, "ad")
	arg_4_0._emptyTF = findTF(arg_4_0._ad, "empty")
	arg_4_0._listTF = findTF(arg_4_0._ad, "list")
	arg_4_0._listContent = findTF(arg_4_0._listTF, "ScoreView/Viewport/Content")
	arg_4_0._listGridTpl = findTF(arg_4_0._listContent, "grid_tpl")

	setActive(arg_4_0._listGridTpl, false)
	setText(findTF(arg_4_0._ad, "top/title/Text"), i18n("cg_skin_title"))

	arg_4_0._grids = {}

	for iter_4_0 = 1, arg_4_0._initGridCount do
		local var_4_0 = cloneTplTo(arg_4_0._listGridTpl, arg_4_0._listContent)

		setActive(var_4_0, true)
		table.insert(arg_4_0._grids, var_4_0)
	end

	onButton(arg_4_0, findTF(arg_4_0._ad, "top/closeBtn"), function()
		arg_4_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_4_0, findTF(arg_4_0._ad, "top/homeBtn"), function()
		arg_4_0:emit(var_0_0.ON_HOME)
	end, SFX_UI_HOME_SELECT)
	arg_4_0:updateUI()
end

function var_0_0.updateUI(arg_7_0)
	if 1 == 0 then
		arg_7_0:setPageEmpty(true)

		return
	else
		arg_7_0:setPageEmpty(false)
	end

	for iter_7_0 = 1, #arg_7_0._grids do
		if iter_7_0 <= #arg_7_0._cgPaintingConfigList then
			arg_7_0:setGridData(arg_7_0._grids[iter_7_0], arg_7_0._cgPaintingConfigList[iter_7_0])
		else
			arg_7_0:setGridData(arg_7_0._grids[iter_7_0], nil)
		end
	end
end

function var_0_0.setGridData(arg_8_0, arg_8_1, arg_8_2)
	if not arg_8_1 then
		return
	end

	if not arg_8_2 then
		arg_8_0:setGridEmpty(arg_8_1, true)

		return
	end

	arg_8_0:setGridEmpty(arg_8_1, false)

	local var_8_0 = false
	local var_8_1 = findTF(arg_8_1, "ad/buy")
	local var_8_2 = findTF(arg_8_1, "ad/select")
	local var_8_3 = getProxy(PlayerProxy):getRawData()
	local var_8_4 = arg_8_2.pay_id and arg_8_2.pay_id > 0 or false

	setActive(var_8_1, var_8_4 and not var_8_3:ExistCgId(arg_8_2.id))
	setActive(var_8_2, var_8_3:ExistCgId(arg_8_2.id))

	if arg_8_2.scene then
		onButton(arg_8_0, var_8_1, function()
			if CgSkin.GetCgSkinShopInTime(arg_8_2.id) then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE[arg_8_2.scene[1]], arg_8_2.scene[2])
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("cg_skin_shop_buy_time_out"))
			end
		end, SFX_CONFIRM)
	end

	onButton(arg_8_0, var_8_2, function()
		pg.m02:sendNotification(GAME.CHANGE_CG_PAINTING, {
			id = arg_8_2.id
		})
		arg_8_0:closeView()
	end, SFX_CONFIRM)

	local var_8_5 = arg_8_2.prefab
	local var_8_6 = findTF(arg_8_1, "ad/cg")

	LoadSpriteAsync("cgpaintingicon/" .. var_8_5, "", function(arg_11_0)
		if not IsNil(var_8_6) then
			var_8_6:GetComponent(typeof(Image)).sprite = arg_11_0
		end
	end)

	local var_8_7 = findTF(arg_8_1, "ad/cg/image")
end

function var_0_0.setGridEmpty(arg_12_0, arg_12_1, arg_12_2)
	setActive(findTF(arg_12_1, "ad"), not arg_12_2)
	setActive(findTF(arg_12_1, "empty"), arg_12_2)
end

function var_0_0.setPageEmpty(arg_13_0, arg_13_1)
	setActive(arg_13_0._emptyTF, arg_13_1)
	setActive(arg_13_0._listTF, not arg_13_1)
end

function var_0_0.willExit(arg_14_0)
	return
end

return var_0_0
