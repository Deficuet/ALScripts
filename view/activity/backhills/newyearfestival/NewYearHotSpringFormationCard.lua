local var_0_0 = class("FormationCard")
local var_0_1 = 0
local var_0_2 = 1
local var_0_3 = 2

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.go = arg_2_1
	arg_2_0.tr = arg_2_1.transform
	arg_2_0.content = arg_2_0.tr:Find("content")
	arg_2_0.bgImage = arg_2_0.content:Find("bg"):GetComponent(typeof(Image))
	arg_2_0.paintingTr = arg_2_0.content:Find("ship_icon/painting")
	arg_2_0.paintingDefaultAngle = arg_2_0.paintingTr.localEulerAngles
	arg_2_0.detailTF = arg_2_0.content:Find("detail")
	arg_2_0.lvTxt = arg_2_0.detailTF:Find("top/level"):GetComponent(typeof(Text))
	arg_2_0.shipType = arg_2_0.detailTF:Find("top/type")
	arg_2_0.propsTr = arg_2_0.detailTF:Find("info")
	arg_2_0.propsTr1 = arg_2_0.detailTF:Find("info1")
	arg_2_0.nameTxt = arg_2_0.detailTF:Find("name_mask/name")
	arg_2_0.frame = arg_2_0.content:Find("front/frame")
	arg_2_0.UIlist = UIItemList.New(arg_2_0.content:Find("front/stars"), arg_2_0.content:Find("front/stars/star_tpl"))
	arg_2_0.shipState = arg_2_0.content:Find("front/flag")
	arg_2_0.otherBg = arg_2_0.content:Find("front/bg_other")

	setActive(arg_2_0.propsTr1, false)
	setActive(arg_2_0.shipState, false)
end

function var_0_0.update(arg_3_0, arg_3_1)
	if arg_3_1 then
		setActive(arg_3_0.content, true)

		arg_3_0.shipVO = arg_3_1

		arg_3_0:flush()
	else
		setActive(arg_3_0.content, false)
	end
end

function var_0_0.flush(arg_4_0)
	local var_4_0 = arg_4_0.shipVO

	arg_4_0.lvTxt.text = "Lv." .. var_4_0.level

	local var_4_1 = var_4_0:getMaxStar()
	local var_4_2 = var_4_0:getStar()

	arg_4_0.UIlist:make(function(arg_5_0, arg_5_1, arg_5_2)
		if arg_5_0 == UIItemList.EventUpdate then
			setActive(arg_5_2:Find("star"), arg_5_1 < var_4_2)
		end
	end)
	arg_4_0.UIlist:align(var_4_1)
	setScrollText(arg_4_0.nameTxt, var_4_0:getName())
	arg_4_0:updateProps({})
	arg_4_0:GetLoader():GetPaintingPrefab({
		arg_4_0.paintingTr,
		var_4_0:getPainting(),
		"biandui",
		[6] = {
			skinID = var_4_0:getSkinId(),
			rotateZ = arg_4_0.paintingDefaultAngle.z
		}
	}, true, nil)

	local var_4_3 = arg_4_0.shipVO:rarity2bgPrint()

	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. var_4_3, "", arg_4_0.bgImage)

	local var_4_4, var_4_5 = var_4_0:GetFrameAndEffect(true)

	setRectShipCardFrame(arg_4_0.frame, var_4_3, var_4_4)
	setFrameEffect(arg_4_0.otherBg, var_4_5)

	local var_4_6 = arg_4_0.shipVO:getShipType()

	setImageSprite(arg_4_0.shipType, LoadSprite("shiptype", shipType2print(var_4_6)))
end

function var_0_0.updateProps(arg_6_0, arg_6_1)
	for iter_6_0 = 0, 2 do
		local var_6_0 = arg_6_0.propsTr:GetChild(iter_6_0)

		if iter_6_0 < #arg_6_1 then
			var_6_0.gameObject:SetActive(true)

			var_6_0:GetChild(0):GetComponent("Text").text = arg_6_1[iter_6_0 + 1][1]
			var_6_0:GetChild(1):GetComponent("Text").text = arg_6_1[iter_6_0 + 1][2]
		else
			var_6_0.gameObject:SetActive(false)
		end
	end
end

function var_0_0.updateProps1(arg_7_0, arg_7_1)
	for iter_7_0 = 0, 2 do
		local var_7_0 = arg_7_0.propsTr1:GetChild(iter_7_0)

		if iter_7_0 < #arg_7_1 then
			var_7_0.gameObject:SetActive(true)

			var_7_0:GetChild(0):GetComponent("Text").text = arg_7_1[iter_7_0 + 1][1]
			var_7_0:GetChild(1):GetComponent("Text").text = arg_7_1[iter_7_0 + 1][2]
		else
			var_7_0.gameObject:SetActive(false)
		end
	end
end

function var_0_0.clear(arg_8_0)
	arg_8_0:GetLoader():RemoveInst(arg_8_0.paintingTr)
end

return var_0_0
