local var_0_0 = class("GuildBossAssultCard")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0._tr = tf(arg_1_1)
	arg_1_0._go = arg_1_1
	arg_1_0.mask = findTF(arg_1_0._tr, "mask"):GetComponent(typeof(Image))
	arg_1_0.icon = findTF(arg_1_0._tr, "icon/icon"):GetComponent(typeof(Image))
	arg_1_0.shipNameTxt = findTF(arg_1_0._tr, "info/shipname"):GetComponent(typeof(Text))
	arg_1_0.userNameTxt = findTF(arg_1_0._tr, "info/username"):GetComponent(typeof(Text))
	arg_1_0.levelTxt = findTF(arg_1_0._tr, "info/lv/Text"):GetComponent(typeof(Text))
	arg_1_0.startList = UIItemList.New(findTF(arg_1_0._tr, "info/stars"), findTF(arg_1_0._tr, "info/stars/star_tpl"))
	arg_1_0.recommendBtn = findTF(arg_1_0._tr, "info/recom_btn")
	arg_1_0.recommendBtnMark = arg_1_0.recommendBtn:Find("mark")
	arg_1_0.viewEquipmentBtn = findTF(arg_1_0._tr, "info/view_equipment")
	arg_1_0.tag = findTF(arg_1_0._tr, "tag")
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Flush(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0.shipNameTxt.text = arg_3_2:getName()
	arg_3_0.ship = arg_3_2
	arg_3_0.member = arg_3_1
	arg_3_0.levelTxt.text = arg_3_2.level

	local var_3_0 = arg_3_2:getMaxStar()
	local var_3_1 = arg_3_2:getStar()

	arg_3_0.startList:make(function(arg_4_0, arg_4_1, arg_4_2)
		if arg_4_0 == UIItemList.EventUpdate then
			setActive(arg_4_2:Find("star_tpl"), arg_4_1 <= var_3_1)
		end
	end)
	arg_3_0.startList:align(var_3_0)

	arg_3_0.userNameTxt.text = i18n("guild_ship_from") .. arg_3_1.name

	LoadSpriteAsync("shipYardIcon/" .. arg_3_2:getPainting(), "", function(arg_5_0)
		if arg_3_0._tr then
			arg_3_0.icon.sprite = arg_5_0
		end
	end)

	local var_3_2 = arg_3_2:rarity2bgPrint()
	local var_3_3 = false

	if #var_3_2 > 1 then
		if string.sub(var_3_2, 1, 1) == "1" then
			var_3_3 = true
		else
			var_3_2 = string.sub(var_3_2, 2, 1)
		end
	end

	arg_3_0:LoadMetaEffect(var_3_3)

	arg_3_0.mask.sprite = LoadSprite("ui/GuildBossAssultUI_atlas", var_3_2)

	setActive(arg_3_0.recommendBtnMark, arg_3_2.guildRecommand)
	setActive(arg_3_0.tag, arg_3_2.guildRecommand)

	local var_3_4 = getProxy(GuildProxy):getRawData():getSelfDuty()

	setActive(arg_3_0.recommendBtn, GuildMember.IsAdministrator(var_3_4))
end

local var_0_1 = "meta_huoxing"

function var_0_0.LoadMetaEffect(arg_6_0, arg_6_1)
	if arg_6_0.loading then
		arg_6_0.destoryMetaEffect = not arg_6_1

		return
	end

	if arg_6_1 and not arg_6_0.metaEffect then
		arg_6_0.loading = true
		arg_6_0.requestEffect = arg_6_0:GetLoader():GetPrefab("ui/" .. var_0_1, "", true, function(arg_7_0)
			arg_6_0.loading = nil

			if arg_6_0.destoryMetaEffect then
				arg_6_0:RemoveMetaEffect()

				arg_6_0.destoryMetaEffect = nil
			else
				arg_6_0.metaEffect = arg_7_0

				SetParent(arg_6_0.metaEffect, arg_6_0._tr)
				setActive(arg_7_0, true)
			end
		end)
	elseif not arg_6_1 and arg_6_0.metaEffect then
		arg_6_0:RemoveMetaEffect()
	elseif arg_6_0.metaEffect then
		setActive(arg_6_0.metaEffect, true)
	end
end

function var_0_0.RemoveMetaEffect(arg_8_0)
	if arg_8_0.metaEffect then
		arg_8_0.metaEffect = nil
	end

	if arg_8_0.requestEffect then
		arg_8_0:GetLoader():CancelRequest(arg_8_0.requestEffect)

		arg_8_0.requestEffect = nil
	end
end

function var_0_0.Dispose(arg_9_0)
	arg_9_0:RemoveMetaEffect()

	arg_9_0.destoryMetaEffect = true
end

return var_0_0
