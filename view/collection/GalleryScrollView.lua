local var_0_0 = class("GalleryScrollView")

var_0_0.GalleryPicGroupName = "GALLERY_PIC"

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.owner = arg_1_2
	arg_1_0.scrollPanel = arg_1_1
	arg_1_0.rootTF = arg_1_1.parent
	arg_1_0.isDisposed = false

	arg_1_0:initUIRefs()
	arg_1_0:initData()
	arg_1_0:initScrollCallbacks()
end

function var_0_0.initUIRefs(arg_2_0)
	arg_2_0.progressText = arg_2_0.scrollPanel:Find("TextProgress")
	arg_2_0.lScrollPageSC = GetComponent(arg_2_0.scrollPanel, "LScrollPage")
	arg_2_0.scrollListContainer = arg_2_0.scrollPanel:Find("Content")
end

function var_0_0.initData(arg_3_0)
	arg_3_0.resLoader = AutoLoader.New()
	arg_3_0.cardTFList = {}
	arg_3_0.curMiddleDataIndex = 1
end

function var_0_0.dispose(arg_4_0)
	arg_4_0.isDisposed = true

	arg_4_0.resLoader:Clear()
end

function var_0_0.isDestroyed(arg_5_0)
	return arg_5_0.isDisposed or not arg_5_0.owner or arg_5_0.owner.exited
end

function var_0_0.initScrollCallbacks(arg_6_0)
	function arg_6_0.lScrollPageSC.itemInitedCallback(arg_7_0, arg_7_1)
		local var_7_0 = arg_7_0 + 1

		arg_6_0.cardTFList[var_7_0] = arg_7_1

		if arg_6_0:getPicInfoForShowByIndex(var_7_0) == false then
			arg_6_0:updateEmptyCard(arg_7_1)
		else
			arg_6_0:updateCard(arg_7_0, arg_7_1)
		end
	end

	function arg_6_0.lScrollPageSC.itemClickCallback(arg_8_0, arg_8_1)
		local var_8_0 = arg_8_0 + 1

		if arg_6_0:getPicInfoForShowByIndex(var_8_0) then
			arg_6_0:openPicViewLayer(var_8_0)
		end
	end

	function arg_6_0.lScrollPageSC.itemPitchCallback(arg_9_0, arg_9_1)
		local var_9_0 = arg_9_0 + 1

		if arg_6_0.curMiddleDataIndex ~= var_9_0 then
			arg_6_0.curMiddleDataIndex = var_9_0
		end
	end

	function arg_6_0.lScrollPageSC.itemRecycleCallback(arg_10_0, arg_10_1)
		local var_10_0 = arg_10_0 + 1

		arg_6_0.cardTFList[var_10_0] = nil
	end

	function arg_6_0.lScrollPageSC.itemMoveCallback(arg_11_0)
		local var_11_0 = arg_6_0.owner.picInfoListForShow

		if #var_11_0 == 1 then
			arg_6_0:updateProgressText(1, 1)
		else
			arg_6_0:updateProgressText(math.clamp(math.round(arg_11_0 * (#var_11_0 - 1)) + 1, 1, #var_11_0), #var_11_0)
		end
	end
end

function var_0_0.refresh(arg_12_0, arg_12_1)
	if arg_12_0:isDestroyed() then
		return
	end

	arg_12_1 = arg_12_1 or {}
	arg_12_0.cardTFList = {}

	arg_12_0.resLoader:ClearRequests()
	setActive(arg_12_0.progressText, true)

	arg_12_0.curMiddleDataIndex = math.clamp(arg_12_0.curMiddleDataIndex, 1, #arg_12_1)
	arg_12_0.lScrollPageSC.DataCount = #arg_12_1

	arg_12_0.lScrollPageSC:Init(arg_12_0.curMiddleDataIndex - 1)
end

function var_0_0.resetMiddleDataIndex(arg_13_0)
	arg_13_0.curMiddleDataIndex = 1
end

function var_0_0.openPicViewLayer(arg_14_0, arg_14_1)
	local var_14_0 = arg_14_0:getPicInfoForShowByIndex(arg_14_1)

	if not var_14_0 then
		return
	end

	if GalleryConst.CheckLockTip(var_14_0.id) then
		return
	end

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = AppreciatePicViewMediator,
		viewComponent = AppreciatePicViewLayer,
		data = {
			isShowLikeBtn = true,
			curPicInfo = var_14_0,
			picInfoList = arg_14_0:getPicInfoListForShow(),
			onPicSwitch = function(arg_15_0)
				arg_14_0:moveToPicInfo(arg_15_0)
			end
		},
		onRemoved = function()
			if arg_14_0:isDestroyed() then
				return
			end

			for iter_16_0, iter_16_1 in pairs(arg_14_0.cardTFList) do
				if iter_16_1 then
					local var_16_0 = arg_14_0:getPicInfoForShowByIndex(iter_16_0)

					if var_16_0 then
						arg_14_0:updateCardUsedTag(var_16_0, iter_16_1)
						arg_14_0:updateCardNewTag(var_16_0, iter_16_1)
					end
				end
			end
		end
	}))
end

function var_0_0.moveToPicInfo(arg_17_0, arg_17_1)
	if arg_17_0:isDestroyed() or not arg_17_1 then
		return
	end

	for iter_17_0, iter_17_1 in ipairs(arg_17_0.owner.picInfoListForShow) do
		if iter_17_1 and iter_17_1.id == arg_17_1.id and iter_17_1.type == arg_17_1.type then
			arg_17_0.curMiddleDataIndex = iter_17_0

			arg_17_0.lScrollPageSC:MoveToItemID(iter_17_0 - 1)

			return
		end
	end
end

function var_0_0.updateProgressText(arg_18_0, arg_18_1, arg_18_2)
	setText(arg_18_0.progressText, arg_18_1 .. "/" .. arg_18_2)
end

function var_0_0.updateCard(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = arg_19_1 + 1
	local var_19_1 = arg_19_0:getPicInfoForShowByIndex(var_19_0)
	local var_19_2 = arg_19_2:Find("SelectBtn")

	setActive(var_19_2, false)

	local var_19_3 = arg_19_2:Find("BlackMask")

	setActive(var_19_3, false)

	local var_19_4 = arg_19_2:Find("CardNum")
	local var_19_5 = var_19_4:Find("Text")

	setActive(var_19_4, true)
	setText(var_19_5, "#" .. var_19_0)
	arg_19_0:updateCardImg(var_19_1, arg_19_2)
	arg_19_0:updateCardUsedTag(var_19_1, arg_19_2)
	GalleryConst.UpdateCardLockState(arg_19_2, var_19_1.id, "LockMask")
	arg_19_0:updateCardNewTag(var_19_1, arg_19_2)
end

function var_0_0.updateCardNewTag(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = arg_20_2:Find("NewTag")

	if not IsNil(var_20_0) then
		setActive(var_20_0, AppreciatePicConst.isNewPicInfo(arg_20_1))
	end
end

function var_0_0.updateCardImg(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = arg_21_2:Find("CardImg")
	local var_21_1 = arg_21_0:getPreviewPicPath(arg_21_1)
	local var_21_2 = GetFileName(var_21_1)

	setActive(var_21_0, true)
	arg_21_0.resLoader:GetImageSprite(var_21_1, var_21_2, var_21_0, false)
end

function var_0_0.updateCardUsedTag(arg_22_0, arg_22_1, arg_22_2)
	local var_22_0 = arg_22_2:Find("UsedTag")

	setActive(var_22_0, arg_22_0:isPicUsed(arg_22_1))
end

function var_0_0.updateEmptyCard(arg_23_0, arg_23_1)
	local var_23_0

	for iter_23_0, iter_23_1 in ipairs(arg_23_0.owner.picInfoListForShow) do
		if iter_23_1 then
			var_23_0 = iter_23_1

			break
		end
	end

	if not var_23_0 then
		return
	end

	local var_23_1 = arg_23_1:Find("SelectBtn")

	setActive(var_23_1, false)

	local var_23_2 = arg_23_1:Find("BlackMask")

	setActive(var_23_2, true)

	local var_23_3 = arg_23_1:Find("CardNum")

	setActive(var_23_3, false)

	local var_23_4 = arg_23_1:Find("UsedTag")

	setActive(var_23_4, false)

	local var_23_5 = arg_23_1:Find("LockMask")

	if not IsNil(var_23_5) then
		setActive(var_23_5, false)
	end

	arg_23_0:updateCardImg(var_23_0, arg_23_1)
	arg_23_0:updateEmptyCardDownloadState(arg_23_1)
end

function var_0_0.updateEmptyCardDownloadState(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_1:Find("BlackMask")

	setActive(var_24_0, true)

	local var_24_1 = var_24_0:Find("Update")
	local var_24_2 = var_24_1:Find("Btn")
	local var_24_3 = var_24_2:Find("Text")
	local var_24_4 = var_24_1:Find("Progress")
	local var_24_5 = arg_24_0.owner:isGalleryDownloading()

	setActive(var_24_1, true)
	setActive(var_24_2, not var_24_5)
	setActive(var_24_4, var_24_5)

	if var_24_5 then
		local var_24_6, var_24_7 = arg_24_0.owner:getGalleryDownloadProgress()

		setText(var_24_3, i18n("word_manga_updating", var_24_6, var_24_7))
	elseif arg_24_0.owner:isGalleryDownloadFailed() then
		setText(var_24_3, i18n("word_manga_updatefailure"))
	else
		setText(var_24_3, i18n("word_manga_checktoupdate"))
	end

	onButton(arg_24_0.owner, var_24_2, function()
		arg_24_0.owner:showDownloadMsgBox()
	end, SFX_PANEL)
end

function var_0_0.updateEmptyCardDownloadStateList(arg_26_0)
	if arg_26_0:isDestroyed() then
		return
	end

	for iter_26_0, iter_26_1 in pairs(arg_26_0.cardTFList) do
		if iter_26_1 and arg_26_0:getPicInfoForShowByIndex(iter_26_0) == false then
			arg_26_0:updateEmptyCardDownloadState(iter_26_1)

			break
		end
	end
end

function var_0_0.getPreviewPicPath(arg_27_0, arg_27_1)
	return GalleryConst.GetGalleryPreviewPicPathByID(arg_27_1.id)
end

function var_0_0.isPicUsed(arg_28_0, arg_28_1)
	return AppreciatePicConst.isUsedPicInfo(arg_28_1)
end

function var_0_0.getPicInfoListForShow(arg_29_0)
	local var_29_0 = {}

	for iter_29_0, iter_29_1 in ipairs(arg_29_0.owner.picInfoListForShow) do
		if iter_29_1 then
			table.insert(var_29_0, iter_29_1)
		end
	end

	return var_29_0
end

function var_0_0.getPicInfoForShowByIndex(arg_30_0, arg_30_1)
	return arg_30_0.owner:getPicInfoForShowByIndex(arg_30_1)
end

return var_0_0
