local var_0_0 = class("FormationDetailCard")
local var_0_1 = 0
local var_0_2 = 1
local var_0_3 = 2

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.go = arg_2_1
	arg_2_0.tr = arg_2_1.transform
	arg_2_0.lockTF = arg_2_0.tr:Find("lock")
	arg_2_0.addTF = arg_2_0.tr:Find("add")
	arg_2_0.content = arg_2_0.tr:Find("content")
	arg_2_0.bgImage = arg_2_0.content:Find("bg"):GetComponent(typeof(Image))
	arg_2_0.paintingTr = arg_2_0.content:Find("ship_icon/painting")
	arg_2_0.paintingDefaultAngle = arg_2_0.paintingTr.localEulerAngles
	arg_2_0.detailTF = arg_2_0.content:Find("detail")
	arg_2_0.lvTxtTF = arg_2_0.detailTF:Find("top/level")
	arg_2_0.lvTxt = arg_2_0.lvTxtTF:GetComponent(typeof(Text))
	arg_2_0.shipType = arg_2_0.detailTF:Find("top/type")
	arg_2_0.propsTr = arg_2_0.detailTF:Find("info")
	arg_2_0.propsTr1 = arg_2_0.detailTF:Find("info1")
	arg_2_0.nameTxt = arg_2_0.detailTF:Find("name_mask/name")
	arg_2_0.frame = arg_2_0.content:Find("front/frame")
	arg_2_0.UIlist = UIItemList.New(arg_2_0.content:Find("front/stars"), arg_2_0.content:Find("front/stars/star_tpl"))
	arg_2_0.shipState = arg_2_0.content:Find("front/flag")
	arg_2_0.proposeMark = arg_2_0.content:Find("front/propose")
	arg_2_0.otherBg = arg_2_0.content:Find("front/bg_other")

	setActive(arg_2_0.propsTr1, false)
	setActive(arg_2_0.shipState, false)
	setText(arg_2_0.tr:Find("add/Text"), i18n("rect_ship_card_tpl_add"))
end

function var_0_0.update(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0.shipVO = arg_3_1
	arg_3_0.isLocked = arg_3_2

	arg_3_0:flush()
end

function var_0_0.getState(arg_4_0)
	if arg_4_0.isLocked then
		return var_0_1
	elseif arg_4_0.shipVO then
		return var_0_3
	elseif not arg_4_0.isLocked and not arg_4_0.shipVO then
		return var_0_2
	end
end

function var_0_0.flush(arg_5_0)
	local var_5_0 = arg_5_0:getState()

	if arg_5_0.otherBg then
		eachChild(arg_5_0.otherBg, function(arg_6_0)
			setActive(arg_6_0, false)
		end)
	end

	if var_5_0 == var_0_1 then
		-- block empty
	elseif var_5_0 == var_0_3 then
		local var_5_1 = arg_5_0.shipVO

		arg_5_0.lvTxt.text = "Lv." .. var_5_1.level

		local var_5_2 = var_5_1:getMaxStar()
		local var_5_3 = var_5_1:getStar()

		arg_5_0.UIlist:make(function(arg_7_0, arg_7_1, arg_7_2)
			if arg_7_0 == UIItemList.EventUpdate then
				setActive(arg_7_2:Find("star"), arg_7_1 < var_5_3)
			end
		end)
		arg_5_0.UIlist:align(var_5_2)
		setScrollText(arg_5_0.nameTxt, var_5_1:GetColorName())
		arg_5_0:updateProps({})
		arg_5_0:GetLoader():GetPaintingPrefab({
			arg_5_0.paintingTr,
			var_5_1:getPainting(),
			"biandui",
			[6] = {
				skinID = var_5_1:getSkinId(),
				rotateZ = arg_5_0.paintingDefaultAngle.z
			}
		}, true, nil)

		local var_5_4 = arg_5_0.shipVO:rarity2bgPrint()

		GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. var_5_4, "", arg_5_0.bgImage)

		local var_5_5, var_5_6 = var_5_1:GetFrameAndEffect(true)

		setRectShipCardFrame(arg_5_0.frame, var_5_4, var_5_5)
		setFrameEffect(arg_5_0.otherBg, var_5_6)
		setProposeMarkIcon(arg_5_0.proposeMark, var_5_1)

		local var_5_7 = arg_5_0.shipVO:getShipType()

		setImageSprite(arg_5_0.shipType, LoadSprite("shiptype", shipType2print(var_5_7)))
	elseif var_5_0 == var_0_2 then
		-- block empty
	end

	setActive(arg_5_0.lockTF, var_5_0 == var_0_1)
	setActive(arg_5_0.addTF, var_5_0 == var_0_2)
	setActive(arg_5_0.content, var_5_0 == var_0_3)
end

function var_0_0.updateProps(arg_8_0, arg_8_1)
	for iter_8_0 = 0, 2 do
		local var_8_0 = arg_8_0.propsTr:GetChild(iter_8_0)

		if iter_8_0 < #arg_8_1 then
			var_8_0.gameObject:SetActive(true)

			var_8_0:GetChild(0):GetComponent("Text").text = arg_8_1[iter_8_0 + 1][1]
			var_8_0:GetChild(1):GetComponent("Text").text = arg_8_1[iter_8_0 + 1][2]
		else
			var_8_0.gameObject:SetActive(false)
		end
	end
end

function var_0_0.clear(arg_9_0)
	if arg_9_0.shipVO then
		arg_9_0:GetLoader():RemoveInst(arg_9_0.paintingTr)
	end
end

return var_0_0
