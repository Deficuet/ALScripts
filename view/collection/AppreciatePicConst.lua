AppreciatePicConst = {}

local var_0_0 = AppreciatePicConst

var_0_0.MAX_COUNT = 12
var_0_0.TYPE_GALLERY = 1
var_0_0.TYPE_MANGA = 2

function var_0_0.filterExistGalleryPicIDList(arg_1_0)
	local var_1_0 = {}

	if arg_1_0 and type(arg_1_0) == "table" then
		for iter_1_0, iter_1_1 in ipairs(arg_1_0) do
			local var_1_1 = GalleryConst.GetGalleryPicPathByID(iter_1_1)

			if var_1_1 and checkABExist(var_1_1) then
				table.insert(var_1_0, iter_1_1)
			end
		end
	end

	return var_1_0
end

function var_0_0.filterUnlockedGalleryPicIDList(arg_2_0)
	return GalleryConst.filterUnlockedPicIDList(arg_2_0)
end

function var_0_0.filterExistMangaPicIDList(arg_3_0)
	local var_3_0 = {}

	if arg_3_0 and type(arg_3_0) == "table" then
		for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
			local var_3_1 = MangaConst.GetMangaPicPathByID(iter_3_1)

			if var_3_1 and checkABExist(var_3_1) then
				table.insert(var_3_0, iter_3_1)
			end
		end
	end

	return var_3_0
end

function var_0_0.getDefaultGalleryPicIDList()
	local var_4_0 = {
		1001,
		1002,
		1003,
		1004,
		1005,
		1006,
		1007,
		1008,
		1009,
		1010,
		1011,
		1012
	}
	local var_4_1 = {}

	for iter_4_0, iter_4_1 in ipairs(var_4_0) do
		if pg.gallery_config[iter_4_1] then
			table.insert(var_4_1, iter_4_1)
		end
	end

	return var_4_1
end

function var_0_0.getOldLoadingPicIDList()
	local var_5_0 = {}

	for iter_5_0, iter_5_1 in ipairs(pg.gallery_config.all) do
		if iter_5_1 > 1000 then
			table.insert(var_5_0, iter_5_1)
		end
	end

	return var_5_0
end

function var_0_0.createPicInfo(arg_6_0, arg_6_1)
	local var_6_0 = {
		type = arg_6_0,
		id = arg_6_1
	}

	if arg_6_0 == var_0_0.TYPE_GALLERY then
		var_6_0.path = GalleryConst.GetGalleryPicPathByID(arg_6_1)
	elseif arg_6_0 == var_0_0.TYPE_MANGA then
		var_6_0.path = MangaConst.GetMangaPicPathByID(arg_6_1)
	end

	return var_6_0
end

function var_0_0.getRandomLoadingPic()
	local var_7_0 = getProxy(LoadingPicProxy)

	if not var_7_0 then
		return nil
	end

	if not var_7_0:getDiyModeOpenFlag() then
		return {
			type = var_0_0.TYPE_GALLERY,
			path = "loadingbg/bg_" .. math.random(1, var_0_0.MAX_COUNT)
		}
	end

	local var_7_1 = var_0_0.filterUnlockedGalleryPicIDList(var_7_0:getGalleryPicIDList())
	local var_7_2 = var_7_0:getMangaPicIDList()
	local var_7_3 = AppreciatePicConst.filterExistGalleryPicIDList(var_7_1)
	local var_7_4 = AppreciatePicConst.filterExistMangaPicIDList(var_7_2)

	if #var_7_3 + #var_7_4 == 0 then
		var_7_3 = var_0_0.filterUnlockedGalleryPicIDList(var_0_0.getDefaultGalleryPicIDList())
		var_7_4 = {}
	end

	local var_7_5 = #var_7_3 + #var_7_4

	if var_7_5 == 0 then
		return {
			type = var_0_0.TYPE_GALLERY,
			path = "loadingbg/bg_" .. math.random(1, var_0_0.MAX_COUNT)
		}
	end

	local var_7_6
	local var_7_7 = math.random(1, var_7_5)

	if var_7_7 <= #var_7_3 then
		local var_7_8 = var_7_3[var_7_7]

		var_7_6 = var_0_0.createPicInfo(var_0_0.TYPE_GALLERY, var_7_8)
	else
		local var_7_9 = var_7_4[var_7_7 - #var_7_3]

		var_7_6 = var_0_0.createPicInfo(var_0_0.TYPE_MANGA, var_7_9)
	end

	return var_7_6
end

function var_0_0.checkDownloadMissingPic(arg_8_0)
	local var_8_0 = AppreciatePicConst.getDefaultGalleryPicIDList()
	local var_8_1 = {}
	local var_8_2 = {}
	local var_8_3 = getProxy(LoadingPicProxy)

	if var_8_3 then
		var_8_1 = var_0_0.filterUnlockedGalleryPicIDList(var_8_3:getGalleryPicIDList())
		var_8_2 = var_8_3:getMangaPicIDList()
	end

	local var_8_4 = {}

	for iter_8_0, iter_8_1 in ipairs(var_8_0) do
		local var_8_5 = GalleryConst.GetGalleryPicPathByID(iter_8_1)

		if var_8_5 then
			table.insert(var_8_4, var_8_5)
			table.insert(var_8_4, var_8_5 .. "_hx")
		end
	end

	for iter_8_2, iter_8_3 in ipairs(var_8_1) do
		local var_8_6 = GalleryConst.GetGalleryPicPathByID(iter_8_3)

		if var_8_6 then
			table.insert(var_8_4, var_8_6)
			table.insert(var_8_4, var_8_6 .. "_hx")
		end
	end

	for iter_8_4, iter_8_5 in ipairs(var_8_2) do
		local var_8_7 = MangaConst.GetMangaPicPathByID(iter_8_5)

		if var_8_7 then
			table.insert(var_8_4, var_8_7)
			table.insert(var_8_4, var_8_7 .. "_hx")
		end
	end

	if var_8_4 and #var_8_4 > 0 then
		local var_8_8 = {}

		var_8_8.isShowBox = false
		var_8_8.fileList = var_8_4
		var_8_8.finishFunc = arg_8_0

		function var_8_8.onNo()
			return
		end

		function var_8_8.onClose()
			return
		end

		DownloadConst.Download(var_8_8)
	elseif arg_8_0 then
		arg_8_0()
	end
end

function var_0_0.isUsedPicInfo(arg_11_0)
	local var_11_0 = false

	if arg_11_0.type == var_0_0.TYPE_GALLERY then
		var_11_0 = table.contains(getProxy(LoadingPicProxy):getGalleryPicIDList(true), arg_11_0.id)
	elseif arg_11_0.type == var_0_0.TYPE_MANGA then
		var_11_0 = table.contains(getProxy(LoadingPicProxy):getMangaPicIDList(true), arg_11_0.id)
	end

	return var_11_0
end

function var_0_0.isNewPicInfo(arg_12_0)
	local var_12_0 = var_0_0.getGalleryConfigNewIDList()
	local var_12_1 = var_0_0.getMangaConfigNewIDList()

	if arg_12_0.type == var_0_0.TYPE_GALLERY then
		local var_12_2 = table.contains(var_12_0, arg_12_0.id)
		local var_12_3 = getProxy(LoadingPicProxy):isGalleryDropNew(arg_12_0.id)

		if not var_12_2 and not var_12_3 then
			return false
		end
	elseif arg_12_0.type == var_0_0.TYPE_MANGA and not table.contains(var_12_1, arg_12_0.id) then
		return false
	end

	local var_12_4 = getProxy(LoadingPicProxy):getGalleryNewPicOpenList(true)
	local var_12_5 = getProxy(LoadingPicProxy):getMangaNewPicOpenList(true)

	if arg_12_0.type == var_0_0.TYPE_GALLERY then
		if table.contains(var_12_4, arg_12_0.id) then
			return false
		end
	elseif arg_12_0.type == var_0_0.TYPE_MANGA and table.contains(var_12_5, arg_12_0.id) then
		return false
	end

	return true
end

function var_0_0.isPicInfoLiked(arg_13_0)
	local var_13_0 = false

	if arg_13_0.type == var_0_0.TYPE_GALLERY then
		var_13_0 = GalleryConst.isGalleryLikeByID(arg_13_0.id)
	elseif arg_13_0.type == var_0_0.TYPE_MANGA then
		var_13_0 = MangaConst.isMangaLikeByID(arg_13_0.id)
	end

	return var_13_0
end

function var_0_0.getGalleryConfigNewIDList()
	local var_14_0 = pg.gameset.new_gallery_id_list.description

	if var_14_0 == nil or type(var_14_0) ~= "table" then
		var_14_0 = {}
	end

	return var_14_0
end

function var_0_0.getMangaConfigNewIDList()
	local var_15_0 = pg.gameset.new_manga_id_list.description

	if var_15_0 == nil or type(var_15_0) ~= "table" then
		var_15_0 = {}
	end

	return var_15_0
end

return var_0_0
