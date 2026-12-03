local var_0_0 = class("Drop", import(".BaseVO"))

function var_0_0.__index(arg_1_0, arg_1_1)
	if arg_1_1 == "desc" then
		return HXSet.hxLan(rawget(arg_1_0, "_desc"))
	end

	return var_0_0[arg_1_1]
end

function var_0_0.__newindex(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_1 == "desc" then
		rawset(arg_2_0, "_desc", arg_2_2)
	else
		rawset(arg_2_0, arg_2_1, arg_2_2)
	end
end

function var_0_0.Create(arg_3_0)
	local var_3_0 = {}

	var_3_0.type, var_3_0.id, var_3_0.count = unpack(arg_3_0)

	return var_0_0.New(var_3_0)
end

function var_0_0.Change(arg_4_0)
	if not getmetatable(arg_4_0) then
		setmetatable(arg_4_0, var_0_0)

		arg_4_0.class = var_0_0

		arg_4_0:InitConfig()
	else
		assert(instanceof(arg_4_0, var_0_0))
	end

	return arg_4_0
end

function var_0_0.Ctor(arg_5_0, arg_5_1)
	assert(not getmetatable(arg_5_1), "drop data should not has metatable")

	for iter_5_0, iter_5_1 in pairs(arg_5_1) do
		arg_5_0[iter_5_0] = iter_5_1
	end

	arg_5_0:InitConfig()
end

function var_0_0.InitConfig(arg_6_0)
	if not var_0_0.inited then
		var_0_0.InitSwitch()
	end

	arg_6_0.configId = arg_6_0.id
	arg_6_0.cfg = switch(arg_6_0.type, var_0_0.ConfigCase, var_0_0.ConfigDefault, arg_6_0)
end

function var_0_0.getConfigTable(arg_7_0)
	return arg_7_0.cfg
end

function var_0_0.getName(arg_8_0)
	return arg_8_0.name or arg_8_0:getConfig("name")
end

function var_0_0.getIcon(arg_9_0)
	return switch(arg_9_0.type, {
		[DROP_TYPE_GALLERY] = function()
			return GalleryConst.DROP_ICON_PATH
		end,
		[DROP_TYPE_ICON_FRAME] = function()
			return "Props/icon_frame"
		end,
		[DROP_TYPE_ISLAND_ITEM] = function()
			local var_12_0 = arg_9_0:getConfig("icon_normal")

			return var_12_0 ~= "" and var_12_0 or "island/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function()
			return "island/" .. arg_9_0:getConfig("cmd_icon")
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function()
			local var_14_0 = pg.island_item_data_template[arg_9_0:getConfig("invite_item")].icon

			return "island/" .. var_14_0
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function()
			return "island/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function()
			return "island/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function()
			return "island/IslandFurnitureIcon/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function()
			return "island/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function()
			return arg_9_0:getConfig("icon_normal")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function()
			return "island/IslandDressIcon/" .. arg_9_0:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_ACTION] = function()
			return "island/IslandActionIcon/" .. arg_9_0:getConfig("resource")
		end,
		[DROP_TYPE_ISLAND_SKIN] = function()
			return arg_9_0:getConfig("icon_normal")
		end
	}, function()
		return arg_9_0:getConfig("icon")
	end)
end

function var_0_0.getDefaultIcon(arg_24_0)
	return switch(arg_24_0.type, {
		[DROP_TYPE_DORM3D_FURNITURE] = function()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_DORM3D_GIFT] = function()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_DORM3D_SKIN] = function()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_ISLAND_ITEM] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_OVERFLOWITEM] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_DRESS] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_SKIN] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_COLLECTION_FRAMENT] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_ACTION] = function()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function()
			return "props/missing_icon_island"
		end
	}, function()
		return "props/missing_icon"
	end)
end

function var_0_0.getIslandRarity(arg_41_0)
	return switch(arg_41_0.type, {
		[DROP_TYPE_ISLAND_ITEM] = function()
			return arg_41_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function()
			return arg_41_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function()
			return arg_41_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_ISLAND_ACTION] = function()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_ITEM] = function()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_VITEM] = function()
			return IslandItemRarity.ORANGE
		end
	}, function()
		return IslandItemRarity.GREY
	end)
end

function var_0_0.getCount(arg_50_0)
	if arg_50_0.type == DROP_TYPE_OPERATION or arg_50_0.type == DROP_TYPE_LOVE_LETTER or arg_50_0.type == DROP_TYPE_GALLERY or MallActivity.IsStaffDrop(arg_50_0) then
		return 1
	else
		return arg_50_0.count
	end
end

function var_0_0.isLoveLetter(arg_51_0)
	return arg_51_0.type == DROP_TYPE_LOVE_LETTER or arg_51_0.type == DROP_TYPE_ITEM and arg_51_0:getConfig("type") == Item.LOVE_LETTER_TYPE
end

function var_0_0.getOwnedCount(arg_52_0)
	return switch(arg_52_0.type, var_0_0.CountCase, var_0_0.CountDefault, arg_52_0)
end

function var_0_0.getOwnedLimit(arg_53_0)
	return switch(arg_53_0.type, var_0_0.LimitCase, var_0_0.LimitDefault, arg_53_0)
end

function var_0_0.getSubClass(arg_54_0)
	return switch(arg_54_0.type, var_0_0.SubClassCase, var_0_0.SubClassDefault, arg_54_0)
end

function var_0_0.getDropRarity(arg_55_0)
	return switch(arg_55_0.type, var_0_0.RarityCase, var_0_0.RarityDefault, arg_55_0)
end

function var_0_0.getDropRarityDorm(arg_56_0)
	return switch(arg_56_0.type, var_0_0.RarityCase, var_0_0.RarityDefaultDorm, arg_56_0)
end

function var_0_0.DropTrans(arg_57_0, ...)
	return switch(arg_57_0.type, var_0_0.TransCase, var_0_0.TransDefault, arg_57_0, ...)
end

function var_0_0.AddItemOperation(arg_58_0)
	return switch(arg_58_0.type, var_0_0.AddItemCase, var_0_0.AddItemDefault, arg_58_0)
end

function var_0_0.MsgboxIntroSet(arg_59_0, ...)
	return switch(arg_59_0.type, var_0_0.MsgboxIntroCase, var_0_0.MsgboxIntroDefault, arg_59_0, ...)
end

function var_0_0.UpdateDropTpl(arg_60_0, ...)
	return switch(arg_60_0.type, var_0_0.UpdateDropCase, var_0_0.UpdateDropDefault, arg_60_0, ...)
end

function var_0_0.UpdateCustomDropTpl(arg_61_0, ...)
	return switch(arg_61_0.type, var_0_0.UpdateCustomDropCase, var_0_0.UpdateCustomDropDefault, arg_61_0, ...)
end

function var_0_0.InitSwitch()
	var_0_0.inited = true
	var_0_0.ConfigCase = {
		[DROP_TYPE_RESOURCE] = function(arg_63_0)
			local var_63_0 = Item.getConfigData(id2ItemId(arg_63_0.id))

			arg_63_0.desc = var_63_0.display

			return var_63_0
		end,
		[DROP_TYPE_ITEM] = function(arg_64_0)
			local var_64_0 = Item.getConfigData(arg_64_0.id)

			arg_64_0.desc = var_64_0.display

			if var_64_0.type == Item.LOVE_LETTER_TYPE then
				arg_64_0.desc = string.gsub(arg_64_0.desc, "$1", ShipGroup.getDefaultShipNameByGroupID(arg_64_0.extra))
			end

			return var_64_0
		end,
		[DROP_TYPE_VITEM] = function(arg_65_0)
			local var_65_0 = Item.getConfigData(arg_65_0.id)

			assert(var_65_0, arg_65_0.id)

			arg_65_0.desc = var_65_0.display

			return var_65_0
		end,
		[DROP_TYPE_LOVE_LETTER] = function(arg_66_0)
			local var_66_0 = Item.getConfigData(arg_66_0.id)

			arg_66_0.desc = string.gsub(var_66_0.display, "$1", ShipGroup.getDefaultShipNameByGroupID(arg_66_0.count))

			return var_66_0
		end,
		[DROP_TYPE_EQUIP] = function(arg_67_0)
			local var_67_0 = Equipment.getConfigData(arg_67_0.id)

			arg_67_0.desc = var_67_0.descrip

			return var_67_0
		end,
		[DROP_TYPE_SHIP] = function(arg_68_0)
			local var_68_0 = pg.ship_data_statistics[arg_68_0.id]
			local var_68_1, var_68_2, var_68_3 = ShipWordHelper.GetWordAndCV(var_68_0.skin_id, ShipWordHelper.WORD_TYPE_DROP)

			arg_68_0.desc = var_68_3 or i18n("ship_drop_desc_default")
			arg_68_0.ship = Ship.New({
				configId = arg_68_0.id,
				skin_id = arg_68_0.skinId,
				propose = arg_68_0.propose
			})
			arg_68_0.ship.remoulded = arg_68_0.remoulded
			arg_68_0.ship.virgin = arg_68_0.virgin

			return var_68_0
		end,
		[DROP_TYPE_FURNITURE] = function(arg_69_0)
			local var_69_0 = pg.furniture_data_template[arg_69_0.id]

			arg_69_0.desc = var_69_0.describe

			return var_69_0
		end,
		[DROP_TYPE_SKIN] = function(arg_70_0)
			local var_70_0 = pg.ship_skin_template[arg_70_0.id]

			if var_70_0.skin_type == ShipSkin.SKIN_TYPE_TB then
				local var_70_1, var_70_2, var_70_3 = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(arg_70_0.id), EducateCharWordHelper.WORD_KEY_LOGIN)

				arg_70_0.desc = var_70_3
			else
				local var_70_4, var_70_5, var_70_6 = ShipWordHelper.GetWordAndCV(arg_70_0.id, ShipWordHelper.WORD_TYPE_DROP)

				arg_70_0.desc = var_70_6
			end

			return var_70_0
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_71_0)
			local var_71_0 = pg.ship_skin_template[arg_71_0.id]

			if var_71_0.skin_type == ShipSKin.SKIN_TYPE_TB then
				local var_71_1, var_71_2, var_71_3 = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(arg_71_0.id), EducateCharWordHelper.WORD_KEY_LOGIN)

				arg_71_0.desc = var_71_3
			else
				local var_71_4, var_71_5, var_71_6 = ShipWordHelper.GetWordAndCV(arg_71_0.id, ShipWordHelper.WORD_TYPE_DROP)

				arg_71_0.desc = var_71_6
			end

			return var_71_0
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function(arg_72_0)
			local var_72_0 = pg.equip_skin_template[arg_72_0.id]

			arg_72_0.desc = var_72_0.desc

			return var_72_0
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_73_0)
			local var_73_0 = pg.world_item_data_template[arg_73_0.id]

			arg_73_0.desc = var_73_0.display

			return var_73_0
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_74_0)
			local var_74_0 = pg.item_data_frame[arg_74_0.id]

			arg_74_0.desc = var_74_0.desc

			return var_74_0
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_75_0)
			return pg.item_data_chat[arg_75_0.id]
		end,
		[DROP_TYPE_SPWEAPON] = function(arg_76_0)
			local var_76_0 = pg.spweapon_data_statistics[arg_76_0.id]

			arg_76_0.desc = var_76_0.descrip

			return var_76_0
		end,
		[DROP_TYPE_RYZA_DROP] = function(arg_77_0)
			local var_77_0 = pg.activity_ryza_item[arg_77_0.id]

			arg_77_0.item = AtelierMaterial.New({
				configId = arg_77_0.id
			})
			arg_77_0.desc = arg_77_0.item:GetDesc()

			return var_77_0
		end,
		[DROP_TYPE_OPERATION] = function(arg_78_0)
			arg_78_0.ship = getProxy(BayProxy):getShipById(arg_78_0.count)

			local var_78_0 = pg.ship_data_statistics[arg_78_0.ship.configId]
			local var_78_1, var_78_2, var_78_3 = ShipWordHelper.GetWordAndCV(var_78_0.skin_id, ShipWordHelper.WORD_TYPE_DROP)

			arg_78_0.desc = var_78_3 or i18n("ship_drop_desc_default")

			return var_78_0
		end,
		[DROP_TYPE_STRATEGY] = function(arg_79_0)
			return arg_79_0.isWorldBuff and pg.world_SLGbuff_data[arg_79_0.id] or pg.strategy_data_template[arg_79_0.id]
		end,
		[DROP_TYPE_EMOJI] = function(arg_80_0)
			local var_80_0 = pg.emoji_template[arg_80_0.id]

			arg_80_0.name = var_80_0.item_name
			arg_80_0.desc = var_80_0.item_desc

			return var_80_0
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function(arg_81_0)
			local var_81_0 = WorldCollectionProxy.GetCollectionTemplate(arg_81_0.id)

			arg_81_0.desc = var_81_0.name

			return var_81_0
		end,
		[DROP_TYPE_META_PT] = function(arg_82_0)
			local var_82_0 = pg.ship_strengthen_meta[arg_82_0.id]
			local var_82_1 = Item.getConfigData(var_82_0.itemid)

			arg_82_0.desc = var_82_1.display

			return var_82_1
		end,
		[DROP_TYPE_WORKBENCH_DROP] = function(arg_83_0)
			local var_83_0 = pg.activity_workbench_item[arg_83_0.id]

			arg_83_0.item = WorkBenchItem.New({
				configId = arg_83_0.id
			})
			arg_83_0.desc = arg_83_0.item:GetDesc()

			return var_83_0
		end,
		[DROP_TYPE_BUFF] = function(arg_84_0)
			local var_84_0 = pg.benefit_buff_template[arg_84_0.id]

			arg_84_0.desc = var_84_0.desc

			return var_84_0
		end,
		[DROP_TYPE_COMMANDER_CAT] = function(arg_85_0)
			local var_85_0 = pg.commander_data_template[arg_85_0.id]

			arg_85_0.desc = var_85_0.desc

			return var_85_0
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_86_0)
			local var_86_0 = pg.island_item_data_template[arg_86_0.id]

			arg_86_0.desc = var_86_0.desc

			return var_86_0
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function(arg_87_0)
			local var_87_0 = pg.island_ability_template[arg_87_0.id]

			arg_87_0.desc = ""

			return var_87_0
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function(arg_88_0)
			local var_88_0 = pg.island_chara_template[arg_88_0.id]
			local var_88_1 = var_88_0.invite_item

			arg_88_0.desc = pg.island_item_data_template[var_88_1].desc

			return var_88_0
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function(arg_89_0)
			local var_89_0 = pg.island_furniture_template[arg_89_0.id]

			arg_89_0.desc = var_89_0.describe

			return var_89_0
		end,
		[DROP_TYPE_ISLAND_DRESS] = function(arg_90_0)
			local var_90_0 = pg.island_dress_template[arg_90_0.id]

			arg_90_0.desc = var_90_0.desc

			return var_90_0
		end,
		[DROP_TYPE_ISLAND_SKIN] = function(arg_91_0)
			local var_91_0 = pg.island_skin_template[arg_91_0.id]

			arg_91_0.desc = var_91_0.desc

			return var_91_0
		end,
		[DROP_TYPE_ISLAND_ACTION] = function(arg_92_0)
			local var_92_0 = pg.island_action[arg_92_0.id]

			arg_92_0.desc = var_92_0.desc

			return var_92_0
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function(arg_93_0)
			local var_93_0 = pg.island_speedup_ticket[arg_93_0.id]

			arg_93_0.desc = var_93_0.desc

			return var_93_0
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function(arg_94_0)
			local var_94_0 = pg.island_card_diy[arg_94_0.id]

			arg_94_0.desc = var_94_0.desc

			return var_94_0
		end,
		[DROP_TYPE_TRANS_ITEM] = function(arg_95_0)
			return pg.drop_data_restore[arg_95_0.id]
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function(arg_96_0)
			local var_96_0 = pg.dorm3d_furniture_template[arg_96_0.id]

			arg_96_0.desc = var_96_0.desc

			return var_96_0
		end,
		[DROP_TYPE_DORM3D_GIFT] = function(arg_97_0)
			local var_97_0 = pg.dorm3d_gift[arg_97_0.id]

			arg_97_0.desc = var_97_0.display

			return var_97_0
		end,
		[DROP_TYPE_DORM3D_SKIN] = function(arg_98_0)
			local var_98_0 = pg.dorm3d_resource[arg_98_0.id]

			arg_98_0.desc = ""

			return var_98_0
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function(arg_99_0)
			local var_99_0 = pg.livingarea_cover[arg_99_0.id]

			arg_99_0.desc = var_99_0.desc

			return var_99_0
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_100_0)
			return pg.item_data_battleui[arg_100_0.id]
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_101_0)
			local var_101_0 = pg.activity_medal_template[arg_101_0.id].item

			return pg.item_virtual_data_statistics[var_101_0]
		end,
		[DROP_TYPE_GALLERY] = function(arg_102_0)
			local var_102_0 = pg.gallery_config[arg_102_0.id]

			assert(var_102_0, arg_102_0.id)

			arg_102_0.desc = var_102_0.illustrate

			return var_102_0
		end,
		[DROP_TYPE_HOLIDAY_VILLA] = function(arg_103_0)
			local var_103_0 = Item.getConfigData(arg_103_0.id)

			assert(var_103_0, arg_103_0.id)

			arg_103_0.desc = var_103_0.display

			return var_103_0
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function(arg_104_0)
			return pg.island_collection[arg_104_0.id]
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function(arg_105_0)
			local var_105_0 = pg.island_set.season_pt_show.key_value_int
			local var_105_1 = pg.island_item_data_template[var_105_0]

			arg_105_0.desc = var_105_1.desc

			return var_105_1
		end
	}

	function var_0_0.ConfigDefault(arg_106_0)
		local var_106_0 = arg_106_0.type

		if tonumber(var_106_0) and var_106_0 > DROP_TYPE_USE_ACTIVITY_DROP then
			local var_106_1 = pg.activity_drop_type[var_106_0].relevance

			return var_106_1 and pg[var_106_1][arg_106_0.id]
		end
	end

	var_0_0.CountCase = {
		[DROP_TYPE_RESOURCE] = function(arg_107_0)
			return getProxy(PlayerProxy):getRawData():getResById(arg_107_0.id), true
		end,
		[DROP_TYPE_ITEM] = function(arg_108_0)
			local var_108_0 = getProxy(BagProxy):getItemCountById(arg_108_0.id)

			if arg_108_0:getConfig("type") == Item.LOVE_LETTER_TYPE then
				return math.min(var_108_0, 1), true
			else
				return var_108_0, true
			end
		end,
		[DROP_TYPE_EQUIP] = function(arg_109_0)
			local var_109_0 = arg_109_0:getConfig("group")

			assert(pg.equip_data_template.get_id_list_by_group[var_109_0], "equip groupId not exist")

			local var_109_1 = pg.equip_data_template.get_id_list_by_group[var_109_0]

			return underscore.reduce(var_109_1, 0, function(arg_110_0, arg_110_1)
				local var_110_0 = getProxy(EquipmentProxy):getEquipmentById(arg_110_1)

				return arg_110_0 + (var_110_0 and var_110_0.count or 0) + getProxy(BayProxy):GetEquipCountInShips(arg_110_1)
			end)
		end,
		[DROP_TYPE_SHIP] = function(arg_111_0)
			return getProxy(BayProxy):getConfigShipCount(arg_111_0.id)
		end,
		[DROP_TYPE_FURNITURE] = function(arg_112_0)
			return getProxy(DormProxy):getRawData():GetOwnFurnitureCount(arg_112_0.id)
		end,
		[DROP_TYPE_STRATEGY] = function(arg_113_0)
			return arg_113_0.count, tobool(arg_113_0.count)
		end,
		[DROP_TYPE_SKIN] = function(arg_114_0)
			return getProxy(ShipSkinProxy):getSkinCountById(arg_114_0.id)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_115_0)
			return getProxy(ShipSkinProxy):getSkinCountById(arg_115_0.id)
		end,
		[DROP_TYPE_VITEM] = function(arg_116_0)
			local var_116_0 = arg_116_0:getConfig("album_config")

			if type(var_116_0) == "table" and (var_116_0[1] == Task.MEDAL_TYPE_TROPHY or var_116_0[1] == Task.MEDAL_TYPE_ACT) then
				return Task.OwnSpAward({
					arg_116_0.type,
					arg_116_0.id,
					arg_116_0.count
				}) and 1 or 0
			end

			local var_116_1 = arg_116_0:getConfig("virtual_type")

			return switch(var_116_1, {
				[22] = function()
					local var_117_0 = getProxy(ActivityProxy):getActivityById(arg_116_0:getConfig("link_id"))

					return var_117_0 and var_117_0.data1 or 0, true
				end,
				[101] = function()
					local var_118_0 = getProxy(ActivityProxy):getActivityById(arg_116_0:getConfig("link_id"))

					return var_118_0 and var_118_0.data1 or 0
				end,
				[103] = function()
					local var_119_0 = getProxy(ActivityProxy):getActivityById(arg_116_0:getConfig("link_id"))

					return switch(var_119_0:getConfig("type"), {
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = function()
							return var_119_0.data4
						end
					}, function()
						assert(false)
					end)
				end,
				[104] = function()
					local var_122_0 = getProxy(CollectionProxy):GetTrophyById(arg_116_0:getConfig("link_id"))

					if var_122_0 and (var_122_0:canClaimed() or var_122_0:isClaimed()) then
						return 1
					else
						return 0
					end
				end
			}, function()
				return nil
			end)
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function(arg_124_0)
			local var_124_0 = getProxy(EquipmentProxy):getEquipmnentSkinById(arg_124_0.id)

			return (var_124_0 and var_124_0.count or 0) + getProxy(BayProxy):GetEquipSkinCountInShips(arg_124_0.id)
		end,
		[DROP_TYPE_RYZA_DROP] = function(arg_125_0)
			local var_125_0 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[arg_125_0.type].activity_id)

			if not var_125_0 then
				return 0
			end

			local var_125_1 = var_125_0:GetItemById(arg_125_0.id)

			return var_125_1 and var_125_1.count or 0
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_126_0)
			local var_126_0 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_ICON_FRAME, arg_126_0.id)

			return var_126_0 and var_126_0:isOwned() and 1 or 0
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_127_0)
			local var_127_0 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_CHAT_FRAME, arg_127_0.id)

			return var_127_0 and var_127_0:isOwned() and 1 or 0
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_128_0)
			local var_128_0 = nowWorld()

			if var_128_0.type ~= World.TypeFull then
				assert(false)

				return 0, false
			else
				return var_128_0:GetInventoryProxy():GetItemCount(arg_128_0.id), false
			end
		end,
		[DROP_TYPE_COMMANDER_CAT] = function(arg_129_0)
			return getProxy(CommanderProxy):GetSameConfigIdCommanderCount(arg_129_0.id)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function(arg_130_0)
			local var_130_0 = getProxy(LivingAreaCoverProxy):GetCover(arg_130_0.id)

			return var_130_0 and var_130_0:IsUnlock() and 1 or 0
		end,
		[DROP_TYPE_DORM3D_GIFT] = function(arg_131_0)
			return getProxy(ApartmentProxy):getGiftCount(arg_131_0.id), true
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_132_0)
			local var_132_0 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_COMBAT_UI_STYLE, arg_132_0.id)

			return 1
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_133_0)
			local var_133_0 = 0
			local var_133_1 = getProxy(IslandProxy):GetIsland()

			if var_133_1 then
				var_133_0 = var_133_1:GetInventoryAgency():GetOwnCount(arg_133_0.id)
			end

			return var_133_0
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function(arg_134_0)
			return 0
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function(arg_135_0)
			return 0
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function(arg_136_0)
			local var_136_0 = getProxy(IslandProxy):GetIsland()

			if var_136_0 then
				local var_136_1 = var_136_0:GetAgoraAgency():GetFurnitures()

				for iter_136_0, iter_136_1 in ipairs(var_136_1) do
					if iter_136_1.id == arg_136_0.id then
						return iter_136_1.count
					end
				end
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_DRESS] = function(arg_137_0)
			local var_137_0 = getProxy(IslandProxy):GetIsland()

			if var_137_0 then
				local var_137_1 = arg_137_0:getConfig("belongto")

				if var_137_1 == 1 then
					return var_137_0:GetDressUpAgency():CheckOwnDress(arg_137_0.id) and 1 or 0
				elseif var_137_1 == 2 then
					return var_137_0:GetCharacterAgency():GetDressIdRealCount(arg_137_0.id)
				end
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_SKIN] = function(arg_138_0)
			local var_138_0 = getProxy(IslandProxy)

			if not var_138_0 then
				return 0
			end

			local var_138_1 = var_138_0:GetIsland()

			if var_138_1 then
				return var_138_1:GetCharacterAgency():CheckSkinIsOwned(arg_138_0.id) and 1 or 0
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_ACTION] = function(arg_139_0)
			local var_139_0 = getProxy(IslandProxy)

			if not var_139_0 then
				return 0
			end

			local var_139_1 = var_139_0:GetIsland()

			if var_139_1 then
				return var_139_1:GetActionAgency():ExistAction(arg_139_0.id) and 1 or 0
			end

			return 0
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function(arg_140_0)
			local var_140_0 = getProxy(IslandProxy)

			if not var_140_0 then
				return 0
			end

			local var_140_1 = var_140_0:GetIsland()

			if var_140_1 then
				return var_140_1:GetSeasonAgency():GetSeason():GetPt()
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function(arg_141_0)
			local var_141_0 = getProxy(IslandProxy)

			if not var_141_0 then
				return 0
			end

			local var_141_1 = var_141_0:GetIsland()

			if var_141_1 then
				return var_141_1:GetCardDiyAgency():GetIdCount(arg_141_0.id)
			end

			return 0
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_142_0)
			local var_142_0 = getProxy(PlayerProxy):getRawData()

			return var_142_0 and var_142_0:getActivityMedalExist(arg_142_0.id) and 1 or 0
		end,
		[DROP_TYPE_GALLERY] = function(arg_143_0)
			return GalleryConst.isUnlocked(arg_143_0.id) and 1 or 0, true
		end
	}

	function var_0_0.CountDefault(arg_144_0)
		local var_144_0 = arg_144_0.type

		if var_144_0 > DROP_TYPE_USE_ACTIVITY_DROP then
			return getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[var_144_0].activity_id):getVitemNumber(arg_144_0.id)
		else
			return 0, false
		end
	end

	var_0_0.LimitCase = {
		[DROP_TYPE_FURNITURE] = function(arg_145_0)
			return arg_145_0:getConfig("count")
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_146_0)
			return 1
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_147_0)
			return 1
		end,
		[DROP_TYPE_SKIN] = function(arg_148_0)
			return 1
		end
	}

	function var_0_0.LimitDefault(arg_149_0)
		return 0
	end

	var_0_0.SubClassCase = {
		[DROP_TYPE_RESOURCE] = function(arg_150_0)
			return
		end,
		[DROP_TYPE_ITEM] = function(arg_151_0)
			return Item.New(arg_151_0)
		end,
		[DROP_TYPE_VITEM] = function(arg_152_0)
			return Item.New(arg_152_0)
		end,
		[DROP_TYPE_EQUIP] = function(arg_153_0)
			return Equipment.New(arg_153_0)
		end,
		[DROP_TYPE_LOVE_LETTER] = function(arg_154_0)
			return Item.New({
				count = 1,
				id = arg_154_0.id,
				extra = arg_154_0.count
			})
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_155_0)
			return WorldItem.New(arg_155_0)
		end
	}

	function var_0_0.SubClassDefault(arg_156_0)
		assert(false, string.format("drop type %d without subClass", arg_156_0.type))
	end

	var_0_0.RarityCase = {
		[DROP_TYPE_RESOURCE] = function(arg_157_0)
			return arg_157_0:getConfig("rarity")
		end,
		[DROP_TYPE_ITEM] = function(arg_158_0)
			return arg_158_0:getConfig("rarity")
		end,
		[DROP_TYPE_EQUIP] = function(arg_159_0)
			return arg_159_0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_SHIP] = function(arg_160_0)
			return arg_160_0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_FURNITURE] = function(arg_161_0)
			return arg_161_0:getConfig("rarity")
		end,
		[DROP_TYPE_SKIN] = function(arg_162_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_163_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_VITEM] = function(arg_164_0)
			return arg_164_0:getConfig("rarity")
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_165_0)
			return arg_165_0:getConfig("rarity")
		end,
		[DROP_TYPE_BUFF] = function(arg_166_0)
			return ItemRarity.Purple
		end,
		[DROP_TYPE_COMMANDER_CAT] = function(arg_167_0)
			return arg_167_0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function(arg_168_0)
			return arg_168_0:getConfig("rarity")
		end,
		[DROP_TYPE_DORM3D_SKIN] = function(arg_169_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function(arg_170_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_171_0)
			return arg_171_0:getConfig("rare")
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_172_0)
			return arg_172_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_173_0)
			return arg_173_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function(arg_174_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function(arg_175_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function(arg_176_0)
			return arg_176_0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function(arg_177_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_SKIN] = function(arg_178_0)
			return ItemRarity.Gold
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function(arg_179_0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_GALLERY] = function(arg_180_0)
			return ItemRarity.Gold
		end
	}

	function var_0_0.RarityDefault(arg_181_0)
		return arg_181_0:getConfig("rarity") or ItemRarity.Gray
	end

	function var_0_0.RarityDefaultDorm(arg_182_0)
		return arg_182_0:getConfig("rarity") or ItemRarity.Purple
	end

	var_0_0.TransCase = {
		[DROP_TYPE_TRANS_ITEM] = function(arg_183_0)
			local var_183_0 = Drop.New({
				type = arg_183_0:getConfig("type"),
				id = arg_183_0:getConfig("resource_type"),
				count = arg_183_0:getConfig("resource_num") * arg_183_0.count
			})
			local var_183_1 = Drop.New({
				type = arg_183_0:getConfig("target_type"),
				id = arg_183_0:getConfig("target_id"),
				count = arg_183_0.count
			})

			PlayerConst.UpdateLinkActivity({
				var_183_1
			})

			var_183_0.name = string.format("%s(%s)", var_183_0:getName(), var_183_1:getName())

			return var_183_0
		end,
		[DROP_TYPE_RESOURCE] = function(arg_184_0)
			for iter_184_0, iter_184_1 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)) do
				if pg.battlepass_event_pt[iter_184_1.id].pt == arg_184_0.id then
					return nil, arg_184_0
				end
			end

			for iter_184_2, iter_184_3 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_PT_HEI5)) do
				if pg.black_friday_battlepass_event_pt[iter_184_3.id].pt == arg_184_0.id then
					return nil, arg_184_0
				end
			end

			return arg_184_0
		end,
		[DROP_TYPE_OPERATION] = function(arg_185_0)
			if arg_185_0.id ~= 3 then
				return nil
			end

			return arg_185_0
		end,
		[DROP_TYPE_EMOJI] = function(arg_186_0)
			return nil, arg_186_0
		end,
		[DROP_TYPE_VITEM] = function(arg_187_0, arg_187_1, arg_187_2)
			assert(arg_187_0:getConfig("type") == 0, "item type error:must be virtual type from " .. arg_187_0.id)

			return switch(arg_187_0:getConfig("virtual_type"), {
				function()
					if arg_187_0:getConfig("link_id") == ActivityConst.LINLK_DUNHUANG_ACT then
						return nil, arg_187_0
					end

					return arg_187_0
				end,
				[6] = function()
					local var_189_0 = arg_187_2.taskId
					local var_189_1 = getProxy(ActivityProxy)
					local var_189_2 = var_189_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

					if var_189_2 then
						local var_189_3 = var_189_2.data1KeyValueList[1]

						var_189_3[var_189_0] = defaultValue(var_189_3[var_189_0], 0) + arg_187_0.count

						var_189_1:updateActivity(var_189_2)
					end

					return nil, arg_187_0
				end,
				[13] = function()
					local var_190_0 = arg_187_0:getName()
					local var_190_1 = getProxy(ActivityProxy):getActivityById(arg_187_0:getConfig("link_id"))

					if not var_190_1 or var_190_1:isEnd() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("coupon_timeout_tip", var_190_0))

						return nil
					elseif var_190_1:IsMaxCnt() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("coupon_repeat_tip", var_190_0))

						return nil
					else
						return arg_187_0, nil
					end
				end,
				[17] = function()
					local var_191_0 = getProxy(ActivityProxy):getActivityById(arg_187_0:getConfig("link_id"))

					if var_191_0.data1 < 1 then
						return Drop.New({
							count = 1,
							type = DROP_TYPE_SHIP,
							id = var_191_0:getConfig("config_id")
						}), arg_187_0
					else
						return Drop.New({
							id = 3,
							type = DROP_TYPE_OPERATION,
							count = var_191_0.data2
						}), arg_187_0
					end
				end,
				[21] = function()
					return nil, arg_187_0
				end,
				[28] = function()
					local var_193_0 = Drop.New({
						type = arg_187_0.type,
						id = arg_187_0.id,
						count = math.floor(arg_187_0.count / 1000)
					})
					local var_193_1 = Drop.New({
						type = arg_187_0.type,
						id = arg_187_0.id,
						count = arg_187_0.count - math.floor(arg_187_0.count / 1000)
					})

					return var_193_0, var_193_1
				end
			}, function()
				return arg_187_0
			end)
		end,
		[DROP_TYPE_SHIP] = function(arg_195_0, arg_195_1)
			if Ship.isMetaShipByConfigID(arg_195_0.id) and Player.isMetaShipNeedToTrans(arg_195_0.id) then
				local var_195_0 = table.indexof(arg_195_1, arg_195_0.id, 1)

				if var_195_0 then
					table.remove(arg_195_1, var_195_0)
				else
					local var_195_1 = Player.metaShip2Res(arg_195_0.id)
					local var_195_2 = Drop.New(var_195_1[1])

					getProxy(BayProxy):addMetaTransItemMap(arg_195_0.id, var_195_2)

					return arg_195_0, var_195_2
				end
			end

			return arg_195_0
		end,
		[DROP_TYPE_SKIN] = function(arg_196_0)
			arg_196_0.isNew = not getProxy(ShipSkinProxy):hasNonLimitSkin(arg_196_0.id)

			return arg_196_0
		end,
		[DROP_TYPE_BUFF] = function(arg_197_0)
			return nil, arg_197_0
		end
	}

	function var_0_0.TransDefault(arg_198_0)
		return arg_198_0
	end

	var_0_0.AddItemCase = {
		[DROP_TYPE_RESOURCE] = function(arg_199_0)
			local var_199_0 = id2res(arg_199_0.id)

			assert(var_199_0, "res should be defined: " .. arg_199_0.id)

			local var_199_1 = getProxy(PlayerProxy)
			local var_199_2 = var_199_1:getData()

			var_199_2:addResources({
				[var_199_0] = arg_199_0.count
			})
			var_199_1:updatePlayer(var_199_2)
		end,
		[DROP_TYPE_ITEM] = function(arg_200_0)
			if arg_200_0:getConfig("type") == Item.EXP_BOOK_TYPE then
				local var_200_0 = getProxy(BagProxy):getItemCountById(arg_200_0.id)
				local var_200_1 = math.min(arg_200_0:getConfig("max_num") - var_200_0, arg_200_0.count)

				if var_200_1 > 0 then
					getProxy(BagProxy):addItemById(arg_200_0.id, var_200_1)
				end
			else
				getProxy(BagProxy):addItemById(arg_200_0.id, arg_200_0.count, arg_200_0.extra)
			end
		end,
		[DROP_TYPE_LOVE_LETTER] = function(arg_201_0)
			local var_201_0 = arg_201_0:getSubClass()

			getProxy(BagProxy):addItemById(var_201_0.id, var_201_0.count, var_201_0.extra)
		end,
		[DROP_TYPE_EQUIP] = function(arg_202_0)
			getProxy(EquipmentProxy):addEquipmentById(arg_202_0.id, arg_202_0.count)
		end,
		[DROP_TYPE_SHIP] = function(arg_203_0)
			return
		end,
		[DROP_TYPE_FURNITURE] = function(arg_204_0)
			local var_204_0 = getProxy(DormProxy)
			local var_204_1 = Furniture.New({
				id = arg_204_0.id,
				count = arg_204_0.count
			})

			if var_204_1:isRecordTime() then
				var_204_1.date = pg.TimeMgr.GetInstance():GetServerTime()
			end

			local var_204_2 = var_204_0:getRawData()

			var_204_2:AddFurniture(var_204_1)
			var_204_0:updateDrom(var_204_2, BackYardConst.DORM_UPDATE_TYPE_FURNITURE)
		end,
		[DROP_TYPE_SKIN] = function(arg_205_0)
			local var_205_0 = getProxy(ShipSkinProxy)
			local var_205_1 = ShipSkin.New({
				id = arg_205_0.id
			})

			var_205_0:addSkin(var_205_1)
		end,
		[DROP_TYPE_VITEM] = function(arg_206_0)
			arg_206_0 = arg_206_0:getSubClass()

			assert(arg_206_0:isVirtualItem(), "item type error(virtual item)>>" .. arg_206_0.id)
			switch(arg_206_0:getConfig("virtual_type"), {
				[0] = function()
					getProxy(ActivityProxy):addVitemById(arg_206_0.id, arg_206_0.count)
				end,
				function()
					local var_208_0 = getProxy(ActivityProxy)
					local var_208_1 = arg_206_0:getConfig("link_id")
					local var_208_2

					if var_208_1 > 0 then
						var_208_2 = var_208_0:getActivityById(var_208_1)
					else
						var_208_2 = var_208_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)
					end

					if var_208_2 and not var_208_2:isEnd() then
						if not table.contains(var_208_2.data1_list, arg_206_0.id) then
							table.insert(var_208_2.data1_list, arg_206_0.id)
						end

						var_208_0:updateActivity(var_208_2)
					end
				end,
				function()
					local var_209_0 = getProxy(ActivityProxy)
					local var_209_1 = var_209_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_VOTE)

					for iter_209_0, iter_209_1 in ipairs(var_209_1) do
						iter_209_1.data1 = iter_209_1.data1 + arg_206_0.count

						local var_209_2 = iter_209_1:getConfig("config_id")
						local var_209_3 = pg.activity_vote[var_209_2]

						if var_209_3 and var_209_3.ticket_id_period == arg_206_0.id then
							iter_209_1.data3 = iter_209_1.data3 + arg_206_0.count
						end

						var_209_0:updateActivity(iter_209_1)
						pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_VOTE, {
							ptId = arg_206_0.id,
							ptCount = arg_206_0.count
						})
					end
				end,
				[4] = function()
					local var_210_0 = getProxy(ColoringProxy):getColorItems()

					var_210_0[arg_206_0.id] = (var_210_0[arg_206_0.id] or 0) + arg_206_0.count
				end,
				[6] = function()
					local var_211_0 = getProxy(ActivityProxy)
					local var_211_1 = var_211_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

					if var_211_1 then
						var_211_1.data3 = var_211_1.data3 + arg_206_0.count

						var_211_0:updateActivity(var_211_1)
					end
				end,
				[7] = function()
					local var_212_0 = getProxy(ChapterProxy)

					var_212_0:updateRemasterTicketsNum(math.min(var_212_0.remasterTickets + arg_206_0.count, pg.gameset.reactivity_ticket_max.key_value))
				end,
				[9] = function()
					local var_213_0 = getProxy(ActivityProxy)
					local var_213_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

					if var_213_1 then
						var_213_1.data1_list[1] = var_213_1.data1_list[1] + arg_206_0.count

						var_213_0:updateActivity(var_213_1)
					end
				end,
				[11] = function()
					local var_214_0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_RED_PACKETS)

					if var_214_0 and not var_214_0:isEnd() then
						var_214_0.data1 = var_214_0.data1 + arg_206_0.count
					end
				end,
				[12] = function()
					local var_215_0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)

					if var_215_0 and not var_215_0:isEnd() then
						var_215_0.data1KeyValueList[1][arg_206_0.id] = (var_215_0.data1KeyValueList[1][arg_206_0.id] or 0) + arg_206_0.count
					end
				end,
				[13] = function()
					local var_216_0 = getProxy(ActivityProxy):getActivityById(arg_206_0:getConfig("link_id"))

					if var_216_0:IsMaxCnt() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("common_already owned"))

						return
					end

					var_216_0.data1 = var_216_0.data1 + arg_206_0.count

					getProxy(ActivityProxy):updateActivity(var_216_0)
				end,
				[14] = function()
					local var_217_0 = nowWorld():GetBossProxy()

					if WorldBossConst.WORLD_BOSS_ITEM_ID == arg_206_0.id then
						var_217_0:AddSummonPt(arg_206_0.count)
					elseif WorldBossConst.WORLD_PAST_BOSS_ITEM_ID == arg_206_0.id then
						var_217_0:AddSummonPtOld(arg_206_0.count)
					end
				end,
				[15] = function()
					local var_218_0 = getProxy(ActivityProxy)
					local var_218_1 = var_218_0:getActivityById(arg_206_0:getConfig("link_id"))

					if not var_218_1 or var_218_1:isEnd() then
						return
					end

					if var_218_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE then
						local var_218_2 = pg.activity_event_grid[var_218_1.data1]

						if arg_206_0.id == var_218_2.ticket_item then
							var_218_1.data2 = var_218_1.data2 + arg_206_0.count
						elseif arg_206_0.id == var_218_2.explore_item then
							var_218_1.data3 = var_218_1.data3 + arg_206_0.count
						end
					elseif var_218_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_EXPEDITION then
						var_218_1.data3 = var_218_1.data3 + arg_206_0.count
					end

					var_218_0:updateActivity(var_218_1)
				end,
				[16] = function()
					local var_219_0 = getProxy(ActivityProxy)
					local var_219_1 = var_219_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHAKE_BEADS)

					for iter_219_0, iter_219_1 in pairs(var_219_1) do
						if iter_219_1 and not iter_219_1:isEnd() and arg_206_0.id == iter_219_1:getConfig("config_id") then
							iter_219_1.data1 = iter_219_1.data1 + arg_206_0.count

							var_219_0:updateActivity(iter_219_1)
						end
					end
				end,
				[17] = function()
					local var_220_0 = getProxy(ActivityProxy)
					local var_220_1 = var_220_0:getActivityById(arg_206_0:getConfig("link_id"))

					if not var_220_1 or var_220_1:isEnd() then
						return
					end

					var_220_1.data1 = 2

					var_220_0:updateActivity(var_220_1)
				end,
				[20] = function()
					local var_221_0 = getProxy(BagProxy)
					local var_221_1 = pg.gameset.urpt_chapter_max.description
					local var_221_2 = var_221_1[1]
					local var_221_3 = var_221_1[2]
					local var_221_4 = var_221_0:GetLimitCntById(var_221_2)
					local var_221_5 = math.min(var_221_3 - var_221_4, arg_206_0.count)

					if var_221_5 > 0 then
						var_221_0:addItemById(var_221_2, var_221_5)
						var_221_0:AddLimitCnt(var_221_2, var_221_5)
					end
				end,
				[21] = function()
					local var_222_0 = getProxy(ActivityProxy)
					local var_222_1 = var_222_0:getActivityById(arg_206_0:getConfig("link_id"))

					if var_222_1 and not var_222_1:isEnd() then
						var_222_1.data2 = 1

						var_222_0:updateActivity(var_222_1)
					end
				end,
				[22] = function()
					local var_223_0 = getProxy(ActivityProxy)
					local var_223_1 = var_223_0:getActivityById(arg_206_0:getConfig("link_id"))

					if var_223_1 and not var_223_1:isEnd() then
						var_223_1.data1 = var_223_1.data1 + arg_206_0.count

						var_223_0:updateActivity(var_223_1)
					end
				end,
				[23] = function()
					local var_224_0 = (function()
						for iter_225_0, iter_225_1 in ipairs(pg.gameset.package_lv.description) do
							if arg_206_0.id == iter_225_1[1] then
								return iter_225_1[2]
							end
						end
					end)()

					assert(var_224_0)

					local var_224_1 = getProxy(PlayerProxy)
					local var_224_2 = var_224_1:getData()

					var_224_2:addExpToLevel(var_224_0)
					var_224_1:updatePlayer(var_224_2)
				end,
				[24] = function()
					local var_226_0 = arg_206_0:getConfig("link_id")
					local var_226_1 = getProxy(ActivityProxy):getActivityById(var_226_0)

					if var_226_1 and not var_226_1:isEnd() and var_226_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_HOTSPRING then
						var_226_1.data2 = var_226_1.data2 + arg_206_0.count

						getProxy(ActivityProxy):updateActivity(var_226_1)
					end
				end,
				[25] = function()
					local var_227_0 = getProxy(ActivityProxy)
					local var_227_1 = var_227_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_FIREWORK)

					if var_227_1 and not var_227_1:isEnd() then
						var_227_1.data1 = var_227_1.data1 - 1

						if not table.contains(var_227_1.data1_list, arg_206_0.id) then
							table.insert(var_227_1.data1_list, arg_206_0.id)
						end

						var_227_0:updateActivity(var_227_1)

						local var_227_2 = arg_206_0:getConfig("link_id")

						if var_227_2 > 0 then
							local var_227_3 = var_227_0:getActivityById(var_227_2)

							if var_227_3 and not var_227_3:isEnd() then
								var_227_3.data1 = var_227_3.data1 + 1

								var_227_0:updateActivity(var_227_3)
							end
						end
					end
				end,
				[26] = function()
					local var_228_0 = getProxy(ActivityProxy)
					local var_228_1 = Clone(var_228_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING))

					if var_228_1 and not var_228_1:isEnd() then
						var_228_1.data1 = var_228_1.data1 + arg_206_0.count

						var_228_0:updateActivity(var_228_1)
					end
				end,
				[27] = function()
					local var_229_0 = getProxy(ActivityProxy)
					local var_229_1 = Clone(var_229_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN))

					if var_229_1 and not var_229_1:isEnd() then
						var_229_1:AddExp(arg_206_0.count)
						var_229_0:updateActivity(var_229_1)
					end
				end,
				[28] = function()
					local var_230_0 = getProxy(ActivityProxy)
					local var_230_1 = Clone(var_230_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN))

					if var_230_1 and not var_230_1:isEnd() then
						var_230_1:AddGold(arg_206_0.count)
						var_230_0:updateActivity(var_230_1)
					end
				end,
				[29] = function()
					local var_231_0 = getProxy(ActivityProxy)
					local var_231_1 = Clone(var_231_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_HEI5))

					if var_231_1 and not var_231_1:isEnd() then
						var_231_1.data1 = var_231_1.data1 + arg_206_0.count

						var_231_0:updateActivity(var_231_1)
					end
				end,
				[30] = function()
					local var_232_0 = arg_206_0:getConfig("link_id")
					local var_232_1 = getProxy(ActivityProxy):getActivityById(var_232_0)

					if not var_232_1 or var_232_1:isEnd() then
						return
					end

					local var_232_2 = arg_206_0.count

					if var_232_1:IsLimitExpItem(arg_206_0.id) then
						var_232_2 = var_232_1:FilterExp(var_232_2)
						var_232_2 = getProxy(LoveLetterProxy):AddLoveLetterExp(var_232_1:GetTargetGroupId(), var_232_2)

						var_232_1:AddDailyProgress(var_232_2)
					else
						local var_232_3 = getProxy(LoveLetterProxy):AddLoveLetterExp(var_232_1:GetTargetGroupId(), var_232_2)
					end

					getProxy(ActivityProxy):updateActivity(var_232_1)
				end,
				[31] = function()
					getProxy(AuctionGameBaseProxy):AddGold(arg_206_0.count)
				end,
				[32] = function()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.WORLD, arg_206_0)
				end,
				[33] = function()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.TIME, arg_206_0)
				end,
				[34] = function()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.MAIN, arg_206_0)
				end,
				[99] = function()
					return
				end,
				[100] = function()
					return
				end,
				[101] = function()
					local var_239_0 = arg_206_0:getConfig("link_id")
					local var_239_1 = getProxy(ActivityProxy):getActivityById(var_239_0)

					if var_239_1 and not var_239_1:isEnd() then
						var_239_1.data1 = var_239_1.data1 + arg_206_0.count

						getProxy(ActivityProxy):updateActivity(var_239_1)
					end
				end,
				[102] = function()
					local var_240_0 = arg_206_0:getConfig("link_id")
					local var_240_1 = pg.activity_template[var_240_0].type

					switch(var_240_1, {
						[ActivityConst.ACTIVITY_TYPE_CITY_REBUILD] = function()
							getProxy(CityRebuildProxy):AddPt(var_240_0, arg_206_0.count)
						end
					})
				end,
				[103] = function()
					local var_242_0 = arg_206_0:getConfig("link_id")
					local var_242_1 = getProxy(ActivityProxy):getActivityById(var_242_0)

					if not var_242_1 or var_242_1:isEnd() then
						return
					end

					local var_242_2 = var_242_1:getConfig("type")

					switch(var_242_2, {
						[ActivityConst.ACTIVITY_TYPE_TOWN2] = function()
							local var_243_0 = getProxy(ActivityProxy)
							local var_243_1 = Clone(var_243_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN2))

							if arg_206_0:getConfig("id") == pg.activity_town_2[var_243_1.id].bubble_drop[1][2] then
								var_243_1:AddGold(arg_206_0.count)
								var_243_1:AddAllGold(arg_206_0.count)
							else
								var_243_1:AddGold2(arg_206_0.count)
							end

							var_243_0:updateActivity(var_243_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_MALL] = function()
							local var_244_0 = var_242_1:getConfig("config_data")[1]
							local var_244_1 = arg_206_0.id ~= var_244_0

							if var_244_1 then
								var_242_1:AddStaff(arg_206_0.id, arg_206_0.count)
							else
								var_242_1:AddGold(arg_206_0.count)
							end

							getProxy(ActivityProxy):updateActivity(var_242_1)

							if var_244_1 then
								pg.m02:sendNotification(GAME.ACTIVITY_MALL_OP, {
									activity_id = var_242_1.id,
									cmd = ActivityMallOPCommand.CMD.GET_STAFF_DATA,
									arg1 = arg_206_0.count
								})
							end
						end,
						[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = function()
							var_242_1:AddVitemNumber(arg_206_0.id, arg_206_0.count)
							getProxy(ActivityProxy):updateActivity(var_242_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = function()
							assert(var_242_1:getDataConfig("pt") == arg_206_0.id, "error drop id for pt_buff")

							if var_242_1:getDataConfig("type") == 8 then
								var_242_1.data1 = var_242_1.data1 + arg_206_0.count

								getProxy(ActivityProxy):updateActivity(var_242_1)
							end
						end,
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = function()
							assert(var_242_1:getDataConfig("pt") == arg_206_0.id, "error drop id for pt_buff_mark2")

							if var_242_1:getDataConfig("type") == 8 then
								var_242_1.data1 = var_242_1.data1 + arg_206_0.count
							end

							var_242_1.data4 = var_242_1.data4 + arg_206_0.count

							getProxy(ActivityProxy):UpdatePTRank({
								Drop.New({
									type = DROP_TYPE_VITEM,
									id = arg_206_0.id,
									count = arg_206_0.count
								})
							})
							getProxy(ActivityProxy):updateActivity(var_242_1)
						end
					}, function()
						assert(var_242_1 .. "对应" .. var_242_2 .. "错误")
					end)
				end,
				[104] = function()
					return
				end
			})
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function(arg_250_0)
			getProxy(EquipmentProxy):addEquipmentSkin(arg_250_0.id, arg_250_0.count)
		end,
		[DROP_TYPE_OPERATION] = function(arg_251_0)
			local var_251_0 = getProxy(BayProxy)
			local var_251_1 = var_251_0:getShipById(arg_251_0.count)

			if var_251_1 then
				var_251_1:unlockActivityNpc(0)
				var_251_0:updateShip(var_251_1)
				getProxy(CollectionProxy):flushCollection(var_251_1)
			end
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_252_0)
			nowWorld():GetInventoryProxy():AddItem(arg_252_0.id, arg_252_0.count)
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_253_0)
			local var_253_0 = getProxy(AttireProxy)
			local var_253_1 = pg.TimeMgr.GetInstance():GetServerTime()
			local var_253_2 = IconFrame.New({
				id = arg_253_0.id
			})
			local var_253_3 = var_253_1 + var_253_2:getConfig("time_second")

			var_253_2:updateData({
				isNew = true,
				end_time = var_253_3
			})
			var_253_0:addAttireFrame(var_253_2)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_ATTIRE, var_253_2)
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_254_0)
			local var_254_0 = getProxy(AttireProxy)
			local var_254_1 = pg.TimeMgr.GetInstance():GetServerTime()
			local var_254_2 = ChatFrame.New({
				id = arg_254_0.id
			})
			local var_254_3 = var_254_1 + var_254_2:getConfig("time_second")

			var_254_2:updateData({
				isNew = true,
				end_time = var_254_3
			})
			var_254_0:addAttireFrame(var_254_2)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_ATTIRE, var_254_2)
		end,
		[DROP_TYPE_EMOJI] = function(arg_255_0)
			getProxy(EmojiProxy):addNewEmojiID(arg_255_0.id)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_EMOJI, arg_255_0:getConfigTable())
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function(arg_256_0)
			nowWorld():GetCollectionProxy():Unlock(arg_256_0.id)
		end,
		[DROP_TYPE_META_PT] = function(arg_257_0)
			getProxy(MetaCharacterProxy):getMetaProgressVOByID(arg_257_0.id):addPT(arg_257_0.count)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_258_0)
			local var_258_0 = arg_258_0.id
			local var_258_1 = arg_258_0.count
			local var_258_2 = getProxy(ShipSkinProxy)
			local var_258_3 = var_258_2:getSkinById(var_258_0)

			if var_258_3 and var_258_3:isExpireType() then
				local var_258_4 = var_258_1 + var_258_3.endTime
				local var_258_5 = ShipSkin.New({
					id = var_258_0,
					end_time = var_258_4
				})

				var_258_2:addSkin(var_258_5)
			elseif not var_258_3 then
				local var_258_6 = var_258_1 + pg.TimeMgr.GetInstance():GetServerTime()
				local var_258_7 = ShipSkin.New({
					id = var_258_0,
					end_time = var_258_6
				})

				var_258_2:addSkin(var_258_7)
			end
		end,
		[DROP_TYPE_BUFF] = function(arg_259_0)
			local var_259_0 = arg_259_0.id
			local var_259_1 = pg.benefit_buff_template[var_259_0]

			assert(var_259_1 and var_259_1.act_id > 0, "should exist act id")

			local var_259_2 = getProxy(ActivityProxy):getActivityById(var_259_1.act_id)

			if var_259_2 and not var_259_2:isEnd() then
				local var_259_3 = var_259_1.max_time
				local var_259_4 = pg.TimeMgr.GetInstance():GetServerTime() + var_259_3

				var_259_2:AddBuff(ActivityBuff.New(var_259_2.id, var_259_0, var_259_4))
				getProxy(ActivityProxy):updateActivity(var_259_2)
			end
		end,
		[DROP_TYPE_COMMANDER_CAT] = function(arg_260_0)
			return
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function(arg_261_0)
			getProxy(ApartmentProxy):ModifyRoom(arg_261_0:getConfig("room_id"), function(arg_262_0)
				arg_262_0:AddFurnitureByID(arg_261_0.id)
			end)
		end,
		[DROP_TYPE_DORM3D_GIFT] = function(arg_263_0)
			getProxy(ApartmentProxy):changeGiftCount(arg_263_0.id, arg_263_0.count)
		end,
		[DROP_TYPE_DORM3D_SKIN] = function(arg_264_0)
			getProxy(ApartmentProxy):ModifyApartment(arg_264_0:getConfig("ship_group"), function(arg_265_0)
				arg_265_0:addSkin(arg_264_0.id)
			end)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function(arg_266_0)
			local var_266_0 = getProxy(LivingAreaCoverProxy)
			local var_266_1 = LivingAreaCover.New({
				unlock = true,
				isNew = true,
				id = arg_266_0.id
			})

			var_266_0:UpdateCover(var_266_1)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_COVER, var_266_1)
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCover(arg_266_0.id, 1))
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_267_0)
			local var_267_0 = getProxy(AttireProxy)
			local var_267_1 = pg.TimeMgr.GetInstance():GetServerTime()
			local var_267_2 = CombatUIStyle.New({
				id = arg_267_0.id
			})

			var_267_2:setUnlock()
			var_267_2:setNew()
			var_267_0:addAttireFrame(var_267_2)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_COMBAT_UI, var_267_2)
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_268_0)
			local var_268_0 = getProxy(IslandProxy):GetIsland()

			if not var_268_0 then
				return
			end

			var_268_0:GetInventoryAgency():AddItem(IslandItem.New({
				id = arg_268_0.id,
				num = arg_268_0.count
			}))
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_269_0)
			local var_269_0 = getProxy(PlayerProxy):getRawData()
			local var_269_1 = pg.TimeMgr.GetInstance():GetServerTime()

			var_269_0:updateMedalList({
				{
					key = arg_269_0.id,
					value = var_269_1
				}
			})
		end,
		[DROP_TYPE_GALLERY] = function(arg_270_0)
			getProxy(AppreciateProxy):addPicIDToUnlockList(arg_270_0.id)
			getProxy(LoadingPicProxy):addGalleryDropNewID(arg_270_0.id)
		end
	}

	function var_0_0.AddItemDefault(arg_271_0)
		if arg_271_0.type > DROP_TYPE_USE_ACTIVITY_DROP then
			local var_271_0 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[arg_271_0.type].activity_id)

			if arg_271_0.type == DROP_TYPE_RYZA_DROP then
				if var_271_0 and not var_271_0:isEnd() then
					var_271_0:AddItem(AtelierMaterial.New({
						configId = arg_271_0.id,
						count = arg_271_0.count
					}))
					getProxy(ActivityProxy):updateActivity(var_271_0)
				end
			elseif var_271_0 and not var_271_0:isEnd() then
				var_271_0:addVitemNumber(arg_271_0.id, arg_271_0.count)
				getProxy(ActivityProxy):updateActivity(var_271_0)
			end
		elseif arg_271_0.type >= DROP_TYPE_ISLAND_ITEM and arg_271_0.type <= DROP_TYPE_ISLAND_CARD_DIY then
			if not getProxy(IslandProxy):GetIsland() then
				return
			end

			local var_271_1 = {}

			table.insert(var_271_1, {
				type = arg_271_0.type,
				id = arg_271_0.id,
				number = arg_271_0.count
			})
			IslandDropHelper.AddItems({
				drop_list = var_271_1
			})
		else
			print("can not handle this type>>" .. arg_271_0.type)
		end
	end

	var_0_0.MsgboxIntroCase = {
		[DROP_TYPE_RESOURCE] = function(arg_272_0, arg_272_1, arg_272_2)
			setText(arg_272_2, arg_272_0:getConfig("display"))
		end,
		[DROP_TYPE_ITEM] = function(arg_273_0, arg_273_1, arg_273_2)
			local var_273_0 = arg_273_0:getConfig("display")

			if arg_273_0:getConfig("type") == Item.LOVE_LETTER_TYPE then
				var_273_0 = string.gsub(var_273_0, "$1", ShipGroup.getDefaultShipNameByGroupID(arg_273_0.extra))
			elseif arg_273_0:getConfig("combination_display") ~= nil then
				local var_273_1 = arg_273_0:getConfig("combination_display")

				if var_273_1 and #var_273_1 > 0 then
					var_273_0 = Item.StaticCombinationDisplay(var_273_1)
				end
			end

			setText(arg_273_2, SwitchSpecialChar(var_273_0, true))
		end,
		[DROP_TYPE_FURNITURE] = function(arg_274_0, arg_274_1, arg_274_2)
			setText(arg_274_2, arg_274_0:getConfig("describe"))
		end,
		[DROP_TYPE_SHIP] = function(arg_275_0, arg_275_1, arg_275_2)
			local var_275_0 = arg_275_0:getConfig("skin_id")
			local var_275_1, var_275_2, var_275_3 = ShipWordHelper.GetWordAndCV(var_275_0, ShipWordHelper.WORD_TYPE_DROP, nil, PLATFORM_CODE ~= PLATFORM_US)

			setText(arg_275_2, var_275_3 or i18n("ship_drop_desc_default"))
		end,
		[DROP_TYPE_OPERATION] = function(arg_276_0, arg_276_1, arg_276_2)
			local var_276_0 = arg_276_0:getConfig("skin_id")
			local var_276_1, var_276_2, var_276_3 = ShipWordHelper.GetWordAndCV(var_276_0, ShipWordHelper.WORD_TYPE_DROP, nil, PLATFORM_CODE ~= PLATFORM_US)

			setText(arg_276_2, var_276_3 or i18n("ship_drop_desc_default"))
		end,
		[DROP_TYPE_EQUIP] = function(arg_277_0, arg_277_1, arg_277_2)
			setText(arg_277_2, arg_277_1.name or arg_277_0:getConfig("name") or "")
		end,
		[DROP_TYPE_STRATEGY] = function(arg_278_0, arg_278_1, arg_278_2)
			local var_278_0 = arg_278_0:getConfig("desc")

			for iter_278_0, iter_278_1 in ipairs({
				arg_278_0.count
			}) do
				var_278_0 = string.gsub(var_278_0, "$" .. iter_278_0, iter_278_1)
			end

			setText(arg_278_2, var_278_0)
		end,
		[DROP_TYPE_SKIN] = function(arg_279_0, arg_279_1, arg_279_2)
			setText(arg_279_2, arg_279_0:getConfig("desc"))
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_280_0, arg_280_1, arg_280_2)
			setText(arg_280_2, arg_280_0:getConfig("desc"))
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function(arg_281_0, arg_281_1, arg_281_2)
			local var_281_0 = arg_281_0:getConfig("desc")
			local var_281_1 = _.map(arg_281_0:getConfig("equip_type"), function(arg_282_0)
				return EquipType.Type2Name2(arg_282_0)
			end)

			setText(arg_281_2, var_281_0 .. "\n\n" .. i18n("word_fit") .. ": " .. table.concat(var_281_1, ","))
		end,
		[DROP_TYPE_VITEM] = function(arg_283_0, arg_283_1, arg_283_2)
			if arg_283_0:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON then
				setText(arg_283_2, arg_283_0:getConfig("display"))
			else
				setText(arg_283_2, arg_283_0:getConfig("display"))
			end
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_284_0, arg_284_1, arg_284_2)
			setText(arg_284_2, arg_284_0:getConfig("display"))
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function(arg_285_0, arg_285_1, arg_285_2, arg_285_3)
			local var_285_0 = WorldCollectionProxy.GetCollectionType(arg_285_0.id) == WorldCollectionProxy.WorldCollectionType.FILE and "file" or "record"

			setText(arg_285_2, i18n("world_" .. var_285_0 .. "_desc", arg_285_0:getConfig("name")))
			setText(arg_285_3, i18n("world_" .. var_285_0 .. "_name", arg_285_0:getConfig("name")))
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_286_0, arg_286_1, arg_286_2)
			setText(arg_286_2, arg_286_0.desc and arg_286_0.desc or arg_286_0:getConfig("desc"))
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_287_0, arg_287_1, arg_287_2)
			setText(arg_287_2, arg_287_0:getConfig("desc"))
		end,
		[DROP_TYPE_EMOJI] = function(arg_288_0, arg_288_1, arg_288_2)
			setText(arg_288_2, arg_288_0:getConfig("item_desc"))
		end,
		[DROP_TYPE_LOVE_LETTER] = function(arg_289_0, arg_289_1, arg_289_2)
			local var_289_0 = string.gsub(arg_289_0:getConfig("display"), "$1", ShipGroup.getDefaultShipNameByGroupID(arg_289_0.count))

			setText(arg_289_2, SwitchSpecialChar(var_289_0, true))
		end,
		[DROP_TYPE_META_PT] = function(arg_290_0, arg_290_1, arg_290_2)
			setText(arg_290_2, arg_290_0:getConfig("display"))
		end,
		[DROP_TYPE_BUFF] = function(arg_291_0, arg_291_1, arg_291_2)
			setText(arg_291_2, arg_291_0:getConfig("desc"))
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_292_0, arg_292_1, arg_292_2)
			setText(arg_292_2, arg_292_0:getConfig("desc"))
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_293_0, arg_293_1, arg_293_2)
			setText(arg_293_2, arg_293_0:getConfig("display"))
		end,
		[DROP_TYPE_GALLERY] = function(arg_294_0, arg_294_1, arg_294_2)
			setText(arg_294_2, arg_294_0:getConfig("illustrate"))
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function(arg_295_0, arg_295_1, arg_295_2)
			setText(arg_295_2, arg_295_0:getConfig("desc"))
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_296_0, arg_296_1, arg_296_2)
			setText(arg_296_2, arg_296_0:getConfig("desc"))
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function(arg_297_0, arg_297_1, arg_297_2)
			setText(arg_297_2, "")
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function(arg_298_0, arg_298_1, arg_298_2)
			setText(arg_298_2, arg_298_0.desc)
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function(arg_299_0, arg_299_1, arg_299_2)
			setText(arg_299_2, arg_299_0.desc)
		end,
		[DROP_TYPE_ISLAND_DRESS] = function(arg_300_0, arg_300_1, arg_300_2)
			setText(arg_300_2, arg_300_0.desc)
		end,
		[DROP_TYPE_ISLAND_SKIN] = function(arg_301_0, arg_301_1, arg_301_2)
			setText(arg_301_2, arg_301_0.desc)
		end
	}

	function var_0_0.MsgboxIntroDefault(arg_302_0, arg_302_1, arg_302_2)
		if arg_302_0.type > DROP_TYPE_USE_ACTIVITY_DROP then
			setText(arg_302_2, arg_302_0:getConfig("display"))
		else
			setText(arg_302_2, arg_302_0.desc or "")
		end
	end

	var_0_0.UpdateDropCase = {
		[DROP_TYPE_RESOURCE] = function(arg_303_0, arg_303_1, arg_303_2)
			if arg_303_0.id == PlayerConst.ResStoreGold or arg_303_0.id == PlayerConst.ResStoreOil then
				arg_303_2 = arg_303_2 or {}
				arg_303_2.frame = "frame_store"
			end

			updateItem(arg_303_1, Item.New({
				id = id2ItemId(arg_303_0.id)
			}), arg_303_2)
		end,
		[DROP_TYPE_ITEM] = function(arg_304_0, arg_304_1, arg_304_2)
			updateItem(arg_304_1, arg_304_0:getSubClass(), arg_304_2)
		end,
		[DROP_TYPE_EQUIP] = function(arg_305_0, arg_305_1, arg_305_2)
			updateEquipment(arg_305_1, arg_305_0:getSubClass(), arg_305_2)
		end,
		[DROP_TYPE_SHIP] = function(arg_306_0, arg_306_1, arg_306_2)
			updateShip(arg_306_1, arg_306_0.ship, arg_306_2)
		end,
		[DROP_TYPE_OPERATION] = function(arg_307_0, arg_307_1, arg_307_2)
			updateShip(arg_307_1, arg_307_0.ship, arg_307_2)
		end,
		[DROP_TYPE_FURNITURE] = function(arg_308_0, arg_308_1, arg_308_2)
			updateFurniture(arg_308_1, arg_308_0, arg_308_2)
		end,
		[DROP_TYPE_STRATEGY] = function(arg_309_0, arg_309_1, arg_309_2)
			arg_309_2.isWorldBuff = arg_309_0.isWorldBuff

			updateStrategy(arg_309_1, arg_309_0, arg_309_2)
		end,
		[DROP_TYPE_SKIN] = function(arg_310_0, arg_310_1, arg_310_2)
			arg_310_2.isSkin = true
			arg_310_2.isNew = arg_310_0.isNew

			updateShip(arg_310_1, Ship.New({
				configId = tonumber(arg_310_0:getConfig("ship_group") .. "1"),
				skin_id = arg_310_0.id
			}), arg_310_2)
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function(arg_311_0, arg_311_1, arg_311_2)
			local var_311_0 = setmetatable({
				count = arg_311_0.count
			}, {
				__index = arg_311_0:getConfigTable()
			})

			updateEquipmentSkin(arg_311_1, var_311_0, arg_311_2)
		end,
		[DROP_TYPE_VITEM] = function(arg_312_0, arg_312_1, arg_312_2)
			updateItem(arg_312_1, Item.New({
				id = arg_312_0.id
			}), arg_312_2)
		end,
		[DROP_TYPE_WORLD_ITEM] = function(arg_313_0, arg_313_1, arg_313_2)
			updateWorldItem(arg_313_1, WorldItem.New({
				id = arg_313_0.id
			}), arg_313_2)
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function(arg_314_0, arg_314_1, arg_314_2)
			updateWorldCollection(arg_314_1, arg_314_0, arg_314_2)
		end,
		[DROP_TYPE_CHAT_FRAME] = function(arg_315_0, arg_315_1, arg_315_2)
			updateAttire(arg_315_1, AttireConst.TYPE_CHAT_FRAME, arg_315_0:getConfigTable(), arg_315_2)
		end,
		[DROP_TYPE_ICON_FRAME] = function(arg_316_0, arg_316_1, arg_316_2)
			updateAttire(arg_316_1, AttireConst.TYPE_ICON_FRAME, arg_316_0:getConfigTable(), arg_316_2)
		end,
		[DROP_TYPE_EMOJI] = function(arg_317_0, arg_317_1, arg_317_2)
			updateEmoji(arg_317_1, arg_317_0:getConfigTable(), arg_317_2)
		end,
		[DROP_TYPE_LOVE_LETTER] = function(arg_318_0, arg_318_1, arg_318_2)
			arg_318_2.count = 1

			updateItem(arg_318_1, arg_318_0:getSubClass(), arg_318_2)
		end,
		[DROP_TYPE_SPWEAPON] = function(arg_319_0, arg_319_1, arg_319_2)
			updateSpWeapon(arg_319_1, SpWeapon.New({
				id = arg_319_0.id
			}), arg_319_2)
		end,
		[DROP_TYPE_META_PT] = function(arg_320_0, arg_320_1, arg_320_2)
			updateItem(arg_320_1, Item.New({
				id = arg_320_0:getConfig("id")
			}), arg_320_2)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function(arg_321_0, arg_321_1, arg_321_2)
			arg_321_2.isSkin = true
			arg_321_2.isTimeLimit = true
			arg_321_2.count = 1

			updateShip(arg_321_1, Ship.New({
				configId = tonumber(arg_321_0:getConfig("ship_group") .. "1"),
				skin_id = arg_321_0.id
			}), arg_321_2)
		end,
		[DROP_TYPE_RYZA_DROP] = function(arg_322_0, arg_322_1, arg_322_2)
			AtelierMaterial.UpdateRyzaItem(arg_322_1, arg_322_0.item, arg_322_2)
		end,
		[DROP_TYPE_WORKBENCH_DROP] = function(arg_323_0, arg_323_1, arg_323_2)
			WorkBenchItem.UpdateDrop(arg_323_1, arg_323_0.item, arg_323_2)
		end,
		[DROP_TYPE_FEAST_DROP] = function(arg_324_0, arg_324_1, arg_324_2)
			WorkBenchItem.UpdateDrop(arg_324_1, WorkBenchItem.New({
				configId = arg_324_0.id,
				count = arg_324_0.count
			}), arg_324_2)
		end,
		[DROP_TYPE_BUFF] = function(arg_325_0, arg_325_1, arg_325_2)
			updateBuff(arg_325_1, arg_325_0.id, arg_325_2)
		end,
		[DROP_TYPE_COMMANDER_CAT] = function(arg_326_0, arg_326_1, arg_326_2)
			updateCommander(arg_326_1, arg_326_0, arg_326_2)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function(arg_327_0, arg_327_1, arg_327_2)
			updateCover(arg_327_1, arg_327_0, arg_327_2)
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function(arg_328_0, arg_328_1, arg_328_2)
			updateAttireCombatUI(arg_328_1, AttireConst.TYPE_ICON_FRAME, arg_328_0:getConfigTable(), arg_328_2)
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function(arg_329_0, arg_329_1, arg_329_2)
			updateActivityMedal(arg_329_1, arg_329_0:getConfigTable(), arg_329_2)
		end,
		[DROP_TYPE_GALLERY] = function(arg_330_0, arg_330_1, arg_330_2)
			updateGallery(arg_330_1, arg_330_0, arg_330_2)
		end
	}

	function var_0_0.UpdateDropDefault(arg_331_0, arg_331_1, arg_331_2)
		updateDefaultIconTpl(arg_331_1, arg_331_0, arg_331_2)
	end

	var_0_0.UpdateCustomDropCase = {
		[DROP_TYPE_DORM3D_FURNITURE] = function(arg_332_0, arg_332_1, arg_332_2)
			updateDorm3dIcon(arg_332_1, arg_332_0, arg_332_2)
		end,
		[DROP_TYPE_DORM3D_GIFT] = function(arg_333_0, arg_333_1, arg_333_2)
			updateDorm3dIcon(arg_333_1, arg_333_0, arg_333_2)
		end,
		[DROP_TYPE_DORM3D_SKIN] = function(arg_334_0, arg_334_1, arg_334_2)
			updateDorm3dIcon(arg_334_1, arg_334_0, arg_334_2)
		end,
		[DROP_TYPE_ISLAND_ITEM] = function(arg_335_0, arg_335_1, arg_335_2)
			updateIslandItem(arg_335_1, arg_335_0, arg_335_2)
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function(arg_336_0, arg_336_1, arg_336_2)
			updateIslandUnlock(arg_336_1, arg_336_0, arg_336_2)
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function(arg_337_0, arg_337_1, arg_337_2)
			updateIslandInvitation(arg_337_1, arg_337_0, arg_337_2)
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function(arg_338_0, arg_338_1, arg_338_2)
			updateIslandSeasonPt(arg_338_1, arg_338_0, arg_338_2)
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function(arg_339_0, arg_339_1, arg_339_2)
			updateIslandWatherCollect(arg_339_1, arg_339_0, arg_339_2)
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function(arg_340_0, arg_340_1, arg_340_2)
			updateIslandFurniture(arg_340_1, arg_340_0, arg_340_2)
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function(arg_341_0, arg_341_1, arg_341_2)
			updateIslandCardDiy(arg_341_1, arg_341_0, arg_341_2)
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function(arg_342_0, arg_342_1, arg_342_2)
			updateIslandSpeedupTicket(arg_342_1, arg_342_0, arg_342_2)
		end,
		[DROP_TYPE_HOLIDAY_VILLA] = function(arg_343_0, arg_343_1, arg_343_2)
			updateItem(arg_343_1, Item.New({
				id = arg_343_0.id
			}), arg_343_2)
		end,
		[DROP_TYPE_ISLAND_SKIN] = function(arg_344_0, arg_344_1, arg_344_2)
			updateIslandSkin(arg_344_1, arg_344_0, arg_344_2)
		end,
		[DROP_TYPE_ISLAND_DRESS] = function(arg_345_0, arg_345_1, arg_345_2)
			updateIslandDress(arg_345_1, arg_345_0, arg_345_2)
		end
	}

	function var_0_0.UpdateCustomDropDefault(arg_346_0, arg_346_1, arg_346_2)
		if arg_346_2.style == "dorm" then
			updateDorm3dIcon(arg_346_1, arg_346_0, arg_346_2)
		elseif arg_346_2.style == "island" then
			updateIslandDefaultIconTpl(arg_346_1, arg_346_0, arg_346_2)
		else
			warning(string.format("without dropType %d in updateCustomDrop", arg_346_0.type))
		end
	end
end

function var_0_0.GetSkinCouponDesc(arg_347_0, arg_347_1)
	local var_347_0 = arg_347_1:getConfig("display") .. i18n("shop_new_coupon_tip1")
	local var_347_1 = arg_347_1.id
	local var_347_2 = arg_347_1:getConfig("link_id")
	local var_347_3 = pg.activity_event_shop_discount[var_347_2]

	for iter_347_0, iter_347_1 in ipairs(var_347_3.shop_list) do
		local var_347_4 = pg.shop_template[iter_347_1].effect_args[1]
		local var_347_5 = pg.ship_skin_template[var_347_4]
		local var_347_6

		if var_347_5.skin_type == ShipSkin.SKIN_TYPE_TB then
			var_347_6 = NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(var_347_4))
		else
			var_347_6 = ShipGroup.getDefaultShipConfig(var_347_5.ship_group).name
		end

		var_347_0 = var_347_0 .. i18n("shop_new_coupon_tip2", var_347_6, var_347_5.name)
	end

	return var_347_0
end

function var_0_0.IsSkinCoupon(arg_348_0, arg_348_1)
	return arg_348_1.type == DROP_TYPE_VITEM and arg_348_1:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON
end

return var_0_0
