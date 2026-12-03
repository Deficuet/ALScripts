local var_0_0 = class("AppreciateProxy", import(".NetProxy"))

function var_0_0.register(arg_1_0)
	arg_1_0:initData()
	arg_1_0:checkPicFileState()
	arg_1_0:checkMusicFileState()
end

function var_0_0.initData(arg_2_0)
	arg_2_0.picManager = BundleWizard.Inst:GetGroupMgr("GALLERY_PIC")
	arg_2_0.musicManager = BundleWizard.Inst:GetGroupMgr("GALLERY_BGM")
	arg_2_0.reForVer = PathMgr.MD5Result
	arg_2_0.galleryPicUnLockIDLIst = {}
	arg_2_0.galleryPicExistStateTable = {}
	arg_2_0.galleryPicLikeIDList = {}
	arg_2_0.musicUnLockIDLIst = {}
	arg_2_0.musicExistStateTable = {}
	arg_2_0.musicLikeIDList = {}
	arg_2_0.mangaReadIDList = {}
	arg_2_0.mangaLikeIDList = {}
	arg_2_0.galleryRunData = {
		middleIndex = 1,
		dateValue = GalleryConst.Data_All_Value,
		sortValue = GalleryConst.Sort_Order_Up,
		likeValue = GalleryConst.Filte_Normal_Value,
		bgFilteValue = GalleryConst.Loading_BG_NO_Filte
	}
	arg_2_0.musicRunData = {
		middleIndex = 1,
		sortValue = MusicCollectionConst.Sort_Order_Up,
		likeValue = MusicCollectionConst.Filte_Normal_Value
	}
end

function var_0_0.checkPicFileState(arg_3_0)
	local var_3_0
	local var_3_1

	for iter_3_0, iter_3_1 in ipairs(pg.gallery_config.all) do
		local var_3_2 = pg.gallery_config[iter_3_1].illustration
		local var_3_3 = GalleryConst.PIC_PATH_PREFIX .. var_3_2
		local var_3_4 = checkABExist(var_3_3)
		local var_3_5 = GalleryConst.GetGalleryPreviewPicPathByID(iter_3_1)

		var_3_4 = var_3_4 and var_3_5 and checkABExist(var_3_5)
		arg_3_0.galleryPicExistStateTable[iter_3_1] = var_3_4
	end
end

function var_0_0.checkMusicFileState(arg_4_0)
	local var_4_0
	local var_4_1

	for iter_4_0, iter_4_1 in ipairs(pg.music_collect_config.all) do
		local var_4_2 = pg.music_collect_config[iter_4_1].music
		local var_4_3 = MusicCollectionConst.MUSIC_SONG_PATH_PREFIX .. var_4_2 .. ".b"
		local var_4_4 = checkABExist(var_4_3)

		arg_4_0.musicExistStateTable[iter_4_1] = var_4_4
	end
end

function var_0_0.updatePicFileExistStateTable(arg_5_0, arg_5_1, arg_5_2)
	arg_5_0.galleryPicExistStateTable[arg_5_1] = arg_5_2
end

function var_0_0.updateMusicFileExistStateTable(arg_6_0, arg_6_1, arg_6_2)
	arg_6_0.musicExistStateTable[arg_6_1] = arg_6_2
end

function var_0_0.getPicExistStateByID(arg_7_0, arg_7_1)
	if not arg_7_1 then
		assert("不能为空的picID:" .. tostring(arg_7_1))
	end

	return arg_7_0.galleryPicExistStateTable[arg_7_1]
end

function var_0_0.getMusicExistStateByID(arg_8_0, arg_8_1)
	if not arg_8_1 then
		assert("不能为空的musicID:" .. tostring(arg_8_1))
	end

	return arg_8_0.musicExistStateTable[arg_8_1]
end

function var_0_0.updateGalleryRunData(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4, arg_9_5)
	arg_9_0.galleryRunData.dateValue = arg_9_1 and arg_9_1 or arg_9_0.galleryRunData.dateValue
	arg_9_0.galleryRunData.sortValue = arg_9_2 and arg_9_2 or arg_9_0.galleryRunData.sortValue
	arg_9_0.galleryRunData.middleIndex = arg_9_3 and arg_9_3 or arg_9_0.galleryRunData.middleIndex
	arg_9_0.galleryRunData.likeValue = arg_9_4 and arg_9_4 or arg_9_0.galleryRunData.likeValue
	arg_9_0.galleryRunData.bgFilteValue = arg_9_5 and arg_9_5 or arg_9_0.galleryRunData.bgFilteValue
end

function var_0_0.updateMusicRunData(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	arg_10_0.musicRunData.sortValue = arg_10_1 and arg_10_1 or arg_10_0.musicRunData.sortValue
	arg_10_0.musicRunData.middleIndex = arg_10_2 and arg_10_2 or arg_10_0.musicRunData.middleIndex
	arg_10_0.musicRunData.likeValue = arg_10_3 and arg_10_3 or arg_10_0.musicRunData.likeValue
end

function var_0_0.getGalleryRunData(arg_11_0, arg_11_1)
	return arg_11_0.galleryRunData
end

function var_0_0.getMusicRunData(arg_12_0, arg_12_1)
	return arg_12_0.musicRunData
end

function var_0_0.getResultForVer(arg_13_0)
	return arg_13_0.reForVer
end

function var_0_0.clearVer(arg_14_0)
	arg_14_0.reForVer = nil
end

function var_0_0.addPicIDToUnlockList(arg_15_0, arg_15_1)
	if table.contains(arg_15_0.galleryPicUnLockIDLIst, arg_15_1) then
		print("already exist picID:" .. arg_15_1)
	else
		arg_15_0.galleryPicUnLockIDLIst[#arg_15_0.galleryPicUnLockIDLIst + 1] = arg_15_1
	end
end

function var_0_0.addMusicIDToUnlockList(arg_16_0, arg_16_1)
	if table.contains(arg_16_0.musicUnLockIDLIst, arg_16_1) then
		print("already exist musicID:" .. arg_16_1)
	else
		arg_16_0.musicUnLockIDLIst[#arg_16_0.musicUnLockIDLIst + 1] = arg_16_1
	end
end

function var_0_0.addMangaIDToReadList(arg_17_0, arg_17_1)
	if table.contains(arg_17_0.mangaReadIDList, arg_17_1) then
		print("already exist mangaID:" .. arg_17_1)
	else
		table.insert(arg_17_0.mangaReadIDList, arg_17_1)
	end
end

function var_0_0.initMangaReadIDList(arg_18_0, arg_18_1)
	arg_18_0.mangaReadIDList = {}

	for iter_18_0, iter_18_1 in ipairs(arg_18_1) do
		for iter_18_2 = 1, 32 do
			if bit.band(iter_18_1, bit.lshift(1, iter_18_2 - 1)) ~= 0 then
				local var_18_0 = (iter_18_0 - 1) * 32 + iter_18_2

				arg_18_0:addMangaIDToReadList(var_18_0)
			end
		end
	end

	MangaConst.setVersionAndNewCount()
end

function var_0_0.getMangaReadIDList(arg_19_0)
	return arg_19_0.mangaReadIDList
end

function var_0_0.addMangaIDToLikeList(arg_20_0, arg_20_1)
	if table.contains(arg_20_0.mangaLikeIDList, arg_20_1) then
		print("already exist mangaID:" .. arg_20_1)
	else
		table.insert(arg_20_0.mangaLikeIDList, arg_20_1)
	end
end

function var_0_0.removeMangaIDFromLikeList(arg_21_0, arg_21_1)
	if table.contains(arg_21_0.mangaLikeIDList, arg_21_1) then
		table.removebyvalue(arg_21_0.mangaLikeIDList, arg_21_1, true)
	else
		print("not exist mangaID:" .. arg_21_1)
	end
end

function var_0_0.initMangaLikeIDList(arg_22_0, arg_22_1)
	arg_22_0.mangaLikeIDList = {}

	for iter_22_0, iter_22_1 in ipairs(arg_22_1) do
		for iter_22_2 = 1, 32 do
			if bit.band(iter_22_1, bit.lshift(1, iter_22_2 - 1)) ~= 0 then
				local var_22_0 = (iter_22_0 - 1) * 32 + iter_22_2

				arg_22_0:addMangaIDToLikeList(var_22_0)
			end
		end
	end
end

function var_0_0.getMangaLikeIDList(arg_23_0)
	return arg_23_0.mangaLikeIDList
end

function var_0_0.isPicUnlockedByID(arg_24_0, arg_24_1)
	if table.contains(arg_24_0.galleryPicUnLockIDLIst, arg_24_1) then
		return true
	else
		return false
	end
end

function var_0_0.isMusicUnlockedByID(arg_25_0, arg_25_1)
	if table.contains(arg_25_0.musicUnLockIDLIst, arg_25_1) then
		return true
	else
		return false
	end
end

function var_0_0.addPicIDToLikeList(arg_26_0, arg_26_1)
	if table.contains(arg_26_0.galleryPicLikeIDList, arg_26_1) then
		print("already exist picID:" .. arg_26_1)
	else
		arg_26_0.galleryPicLikeIDList[#arg_26_0.galleryPicLikeIDList + 1] = arg_26_1
	end
end

function var_0_0.removePicIDFromLikeList(arg_27_0, arg_27_1)
	for iter_27_0, iter_27_1 in ipairs(arg_27_0.galleryPicLikeIDList) do
		if iter_27_1 == arg_27_1 then
			table.remove(arg_27_0.galleryPicLikeIDList, iter_27_0)

			return
		end
	end

	print("no exist picID:" .. arg_27_1)
end

function var_0_0.isLikedByPicID(arg_28_0, arg_28_1)
	return table.contains(arg_28_0.galleryPicLikeIDList, arg_28_1)
end

function var_0_0.getGalleryLikeIDList(arg_29_0)
	return arg_29_0.galleryPicLikeIDList
end

function var_0_0.addMusicIDToLikeList(arg_30_0, arg_30_1)
	if table.contains(arg_30_0.musicLikeIDList, arg_30_1) then
		print("already exist picID:" .. arg_30_1)
	else
		arg_30_0.musicLikeIDList[#arg_30_0.musicLikeIDList + 1] = arg_30_1
	end
end

function var_0_0.removeMusicIDFromLikeList(arg_31_0, arg_31_1)
	for iter_31_0, iter_31_1 in ipairs(arg_31_0.musicLikeIDList) do
		if iter_31_1 == arg_31_1 then
			table.remove(arg_31_0.musicLikeIDList, iter_31_0)

			return
		end
	end

	print("no exist musicID:" .. arg_31_1)
end

function var_0_0.isLikedByMusicID(arg_32_0, arg_32_1)
	return table.contains(arg_32_0.musicLikeIDList, arg_32_1)
end

function var_0_0.setMainPlayMusicAlbum(arg_33_0, arg_33_1)
	arg_33_0.mainMarkMusicId = arg_33_1
end

function var_0_0.getMainPlayerAlbumName(arg_34_0)
	if not arg_34_0.mainMarkMusicId or arg_34_0.mainMarkMusicId == 0 then
		return "none"
	elseif arg_34_0.mainMarkMusicId == 999 then
		return "favor"
	else
		local var_34_0 = pg.music_collect_config[arg_34_0.mainMarkMusicId].album_id

		return pg.music_album[var_34_0].album_name
	end
end

function var_0_0.setMusicPlayerLoopType(arg_35_0, arg_35_1)
	arg_35_0.musicPlayerLoopType = arg_35_1
end

local var_0_1 = {
	[0] = "list",
	"random",
	"one"
}

function var_0_0.getMusicPlayerLoopType(arg_36_0)
	return var_0_1[arg_36_0.musicPlayerLoopType]
end

function var_0_0.getAlbumMusicList(arg_37_0, arg_37_1)
	if arg_37_1 == "favor" then
		return underscore.to_array(arg_37_0.musicLikeIDList)
	else
		local var_37_0 = (pg.music_album.get_id_list_by_album_name[arg_37_1] or {
			0
		})[1]

		return underscore.to_array(pg.music_collect_config.get_id_list_by_album_id[var_37_0] or {})
	end
end

function var_0_0.CanPlayMainMusicPlayer(arg_38_0)
	local var_38_0 = getProxy(AppreciateProxy):getMainPlayerAlbumName()

	return var_38_0 ~= "none" and #arg_38_0:getAlbumMusicList(var_38_0) > 0
end

function var_0_0.isGalleryHaveNewRes(arg_39_0)
	if PlayerPrefs.GetInt("galleryVersion", 0) < GalleryConst.Version then
		return true
	else
		return false
	end
end

function var_0_0.isMusicHaveNewRes(arg_40_0)
	if PlayerPrefs.GetInt("musicVersion", 0) < MusicCollectionConst.Version then
		return true
	else
		return false
	end
end

function var_0_0.isMangaHaveNewRes(arg_41_0)
	if PlayerPrefs.GetInt("mangaVersion", 0) < MangaConst.Version then
		return true
	else
		return false
	end
end

return var_0_0
