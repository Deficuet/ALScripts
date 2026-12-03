local var_0_0 = class("AppreciatePicViewLayer", import("..base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "AppreciatePicViewUI"
end

function var_0_0.init(arg_2_0)
	arg_2_0:findUI()
	arg_2_0:initData()
	arg_2_0:addListener()
	arg_2_0:updatePanel()
end

function var_0_0.didEnter(arg_3_0)
	pg.UIMgr.GetInstance():BlurPanel(arg_3_0._tf)
end

function var_0_0.willExit(arg_4_0)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_4_0._tf)
	arg_4_0.resLoader:Clear()
end

function var_0_0.findUI(arg_5_0)
	setText(arg_5_0.galleryPicSetLoadingTipText, i18n("loading_set_tip"))
	setText(arg_5_0.mangaPicSetLoadingTipText, i18n("loading_set_tip"))
end

function var_0_0.initData(arg_6_0)
	arg_6_0.resLoader = AutoLoader.New()
	arg_6_0.curPicInfo = arg_6_0.contextData.curPicInfo
	arg_6_0.picInfoList = arg_6_0.contextData.picInfoList
	arg_6_0.isShowLikeBtn = arg_6_0.contextData.isShowLikeBtn
	arg_6_0.onPicSwitch = arg_6_0.contextData.onPicSwitch
	arg_6_0.curIndex = arg_6_0:getPicInfoIndex(arg_6_0.curPicInfo)
	arg_6_0.loadingPicProxy = getProxy(LoadingPicProxy)

	arg_6_0:addOpenList()
end

function var_0_0.addListener(arg_7_0)
	onButton(arg_7_0, arg_7_0.bg, function()
		arg_7_0:closeView()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryAddLoadingBtn, function()
		arg_7_0:addLoadingPic(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryRemoveLoadingBtn, function()
		arg_7_0:removeLoadingPic(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaAddLoadingBtn, function()
		arg_7_0:addLoadingPic(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaRemoveLoadingBtn, function()
		arg_7_0:removeLoadingPic(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryAddLikeBtn, function()
		arg_7_0:addLike(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryRemoveLikeBtn, function()
		arg_7_0:removeLike(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaAddLikeBtn, function()
		arg_7_0:addLike(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaRemoveLikeBtn, function()
		arg_7_0:removeLike(arg_7_0.curPicInfo)
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryPicImg, function()
		if arg_7_0:isPicInfoLocked(arg_7_0.curPicInfo) then
			GalleryConst.CheckLockTip(arg_7_0.curPicInfo.id)

			return
		end

		arg_7_0:openFullScreenLayer()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaPicImg, function()
		arg_7_0:openFullScreenLayer()
	end, SFX_PANEL)
	addSlip(SLIP_TYPE_HRZ, arg_7_0.galleryPicImg, function()
		arg_7_0:switchToPrePic()
	end, function()
		arg_7_0:switchToNextPic()
	end)
	addSlip(SLIP_TYPE_HRZ, arg_7_0.mangaPicImg, function()
		arg_7_0:switchToPrePic()
	end, function()
		arg_7_0:switchToNextPic()
	end)
	onButton(arg_7_0, arg_7_0.galleryLeftBtn, function()
		arg_7_0:switchToPrePic()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.galleryRightBtn, function()
		arg_7_0:switchToNextPic()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaLeftBtn, function()
		arg_7_0:switchToPrePic()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.mangaRightBtn, function()
		arg_7_0:switchToNextPic()
	end, SFX_PANEL)
end

function var_0_0.updatePanel(arg_27_0)
	if arg_27_0.curPicInfo.type == AppreciatePicConst.TYPE_GALLERY then
		arg_27_0:updateGalleryPanel()
		arg_27_0:setImage(arg_27_0.galleryPicImg, arg_27_0.curPicInfo)
		setActive(arg_27_0.galleryPanel, true)
		setActive(arg_27_0.mangaPanel, false)
	else
		arg_27_0:updateMangaPanel()
		arg_27_0:setImage(arg_27_0.mangaPicImg, arg_27_0.curPicInfo)
		setActive(arg_27_0.galleryPanel, false)
		setActive(arg_27_0.mangaPanel, true)
	end
end

function var_0_0.updateGalleryPanel(arg_28_0)
	arg_28_0:setImage(arg_28_0.galleryPicBG, arg_28_0.curPicInfo)

	local var_28_0 = arg_28_0:isPicInfoUsed(arg_28_0.curPicInfo)

	setActive(arg_28_0.galleryAddLoadingBtn, not var_28_0)
	setActive(arg_28_0.galleryRemoveLoadingBtn, var_28_0)

	local var_28_1 = arg_28_0:isPicInfoLiked(arg_28_0.curPicInfo)
	local var_28_2 = arg_28_0.isShowLikeBtn

	setActive(arg_28_0.galleryLikeBtn, var_28_2)
	setActive(arg_28_0.galleryAddLikeBtn, not var_28_1)
	setActive(arg_28_0.galleryRemoveLikeBtn, var_28_1)
end

function var_0_0.updateMangaPanel(arg_29_0)
	arg_29_0:setImage(arg_29_0.mangaPicBG, arg_29_0.curPicInfo)

	local var_29_0 = arg_29_0:isPicInfoUsed(arg_29_0.curPicInfo)

	setActive(arg_29_0.mangaAddLoadingBtn, not var_29_0)
	setActive(arg_29_0.mangaRemoveLoadingBtn, var_29_0)

	local var_29_1 = arg_29_0:isPicInfoLiked(arg_29_0.curPicInfo)
	local var_29_2 = arg_29_0.isShowLikeBtn

	setActive(arg_29_0.mangaLikeBtn, var_29_2)
	setActive(arg_29_0.mangaAddLikeBtn, not var_29_1)
	setActive(arg_29_0.mangaRemoveLikeBtn, var_29_1)
end

function var_0_0.setImage(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = arg_30_2.path
	local var_30_1 = GetFileName(var_30_0)
	local var_30_2 = GetComponent(arg_30_1, typeof(Image)).sprite

	if not IsNil(var_30_2) then
		local var_30_3 = var_30_2.name

		if string.lower(var_30_3) ~= string.lower(var_30_1) then
			arg_30_0.resLoader:LoadSprite(var_30_0, var_30_1, arg_30_1, false)
		end
	else
		arg_30_0.resLoader:LoadSprite(var_30_0, var_30_1, arg_30_1, false)
	end

	setImageAlpha(arg_30_1, 1)
end

function var_0_0.openFullScreenLayer(arg_31_0)
	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = AppreciatePicFullScreenMediator,
		viewComponent = AppreciatePicFullScreenLayer,
		data = {
			curPicInfo = arg_31_0.curPicInfo
		}
	}))
end

function var_0_0.findNearestUnlockedIndex(arg_32_0, arg_32_1)
	local var_32_0 = arg_32_0.curIndex + arg_32_1

	while var_32_0 >= 1 and var_32_0 <= #arg_32_0.picInfoList do
		if not arg_32_0:isPicInfoLocked(arg_32_0.picInfoList[var_32_0]) then
			return var_32_0
		end

		var_32_0 = var_32_0 + arg_32_1
	end

	return nil
end

function var_0_0.switchToPic(arg_33_0, arg_33_1)
	arg_33_0.curIndex = arg_33_1
	arg_33_0.curPicInfo = arg_33_0.picInfoList[arg_33_1]

	arg_33_0:updatePanel()
	existCall(arg_33_0.onPicSwitch, arg_33_0.curPicInfo)
end

function var_0_0.switchToPrePic(arg_34_0)
	local var_34_0 = arg_34_0:findNearestUnlockedIndex(-1)

	if var_34_0 then
		arg_34_0:switchToPic(var_34_0)
	end
end

function var_0_0.switchToNextPic(arg_35_0)
	local var_35_0 = arg_35_0:findNearestUnlockedIndex(1)

	if var_35_0 then
		arg_35_0:switchToPic(var_35_0)
	end
end

function var_0_0.isPicInfoLocked(arg_36_0, arg_36_1)
	return arg_36_1.type == AppreciatePicConst.TYPE_GALLERY and GalleryConst.isLocked(arg_36_1.id)
end

function var_0_0.isPicInfoUsed(arg_37_0, arg_37_1)
	return AppreciatePicConst.isUsedPicInfo(arg_37_1)
end

function var_0_0.removeLoadingPic(arg_38_0, arg_38_1)
	local var_38_0 = {}

	if arg_38_1.type == AppreciatePicConst.TYPE_GALLERY then
		local var_38_1 = arg_38_0.loadingPicProxy:getGalleryPicIDList()

		for iter_38_0, iter_38_1 in ipairs(var_38_1) do
			if iter_38_1 == arg_38_1.id then
				table.remove(var_38_1, iter_38_0)

				break
			end
		end

		var_38_0.galleryPicIDList = var_38_1
	elseif arg_38_1.type == AppreciatePicConst.TYPE_MANGA then
		local var_38_2 = arg_38_0.loadingPicProxy:getMangaPicIDList()

		for iter_38_2, iter_38_3 in ipairs(var_38_2) do
			if iter_38_3 == arg_38_1.id then
				table.remove(var_38_2, iter_38_2)

				break
			end
		end

		var_38_0.mangaPicIDList = var_38_2
	end

	pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, var_38_0)
end

function var_0_0.addLoadingPic(arg_39_0, arg_39_1)
	if arg_39_0:isPicInfoUsed(arg_39_1) then
		warning("already used.", arg_39_1.type, arg_39_1.id)

		return
	end

	local var_39_0 = {}

	if arg_39_1.type == AppreciatePicConst.TYPE_GALLERY then
		local var_39_1 = arg_39_0.loadingPicProxy:getGalleryPicIDList()

		table.insert(var_39_1, arg_39_1.id)

		var_39_0.galleryPicIDList = var_39_1
	elseif arg_39_1.type == AppreciatePicConst.TYPE_MANGA then
		local var_39_2 = arg_39_0.loadingPicProxy:getMangaPicIDList()

		table.insert(var_39_2, arg_39_1.id)

		var_39_0.mangaPicIDList = var_39_2
	end

	pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, var_39_0)
end

function var_0_0.isPicInfoLiked(arg_40_0, arg_40_1)
	return AppreciatePicConst.isPicInfoLiked(arg_40_1)
end

function var_0_0.addLike(arg_41_0, arg_41_1)
	local var_41_0 = {}

	if arg_41_1.type == AppreciatePicConst.TYPE_GALLERY then
		var_41_0.picID = arg_41_1.id
		var_41_0.isAdd = 0

		pg.m02:sendNotification(GAME.APPRECIATE_GALLERY_LIKE, var_41_0)
	elseif arg_41_1.type == AppreciatePicConst.TYPE_MANGA then
		var_41_0.mangaID = arg_41_1.id
		var_41_0.action = 0

		pg.m02:sendNotification(GAME.APPRECIATE_MANGA_LIKE, var_41_0)
	end
end

function var_0_0.removeLike(arg_42_0, arg_42_1)
	local var_42_0 = {}

	if arg_42_1.type == AppreciatePicConst.TYPE_GALLERY then
		var_42_0.picID = arg_42_1.id
		var_42_0.isAdd = 1

		pg.m02:sendNotification(GAME.APPRECIATE_GALLERY_LIKE, var_42_0)
	elseif arg_42_1.type == AppreciatePicConst.TYPE_MANGA then
		var_42_0.mangaID = arg_42_1.id
		var_42_0.action = 1

		pg.m02:sendNotification(GAME.APPRECIATE_MANGA_LIKE, var_42_0)
	end
end

function var_0_0.addOpenList(arg_43_0)
	if arg_43_0.curPicInfo.type == AppreciatePicConst.TYPE_GALLERY then
		getProxy(LoadingPicProxy):addGalleryNewPicOpenList(arg_43_0.curPicInfo.id)
	elseif arg_43_0.curPicInfo.type == AppreciatePicConst.TYPE_MANGA then
		getProxy(LoadingPicProxy):addMangaNewPicOpenList(arg_43_0.curPicInfo.id)
	end
end

function var_0_0.getPicInfoIndex(arg_44_0, arg_44_1)
	for iter_44_0, iter_44_1 in ipairs(arg_44_0.picInfoList) do
		if iter_44_1.id == arg_44_1.id and iter_44_1.type == arg_44_1.type then
			return iter_44_0
		end
	end

	return nil
end

return var_0_0
