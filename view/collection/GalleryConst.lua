GalleryConst = {}

local var_0_0 = GalleryConst

var_0_0.Version = 3
var_0_0.AutoScrollIndex = 41
var_0_0.NewCount = 15
var_0_0.Sort_Order_Up = 0
var_0_0.Sort_Order_Down = 1
var_0_0.Filte_Normal_Value = 0
var_0_0.Filte_Like_Value = 1
var_0_0.Filte_Set_Normal_Value = 0
var_0_0.Filte_Set_Value = 1
var_0_0.CARD_PATH_PREFIX = "gallerypic/"
var_0_0.PIC_PATH_PREFIX = "gallerypic/"
var_0_0.DROP_ICON_PATH = "Props/guochangtu"

function var_0_0.GetGalleryPicPathByID(arg_1_0)
	local var_1_0 = pg.gallery_config[arg_1_0]

	if not var_1_0 then
		return nil
	end

	local var_1_1 = var_1_0.illustration

	return var_0_0.PIC_PATH_PREFIX .. var_1_1
end

function var_0_0.GetGalleryPreviewPicPathByID(arg_2_0)
	local var_2_0 = pg.gallery_config[arg_2_0]

	if not var_2_0 then
		return nil
	end

	local var_2_1 = var_2_0.illustration .. "_t"

	return var_0_0.CARD_PATH_PREFIX .. var_2_1
end

function var_0_0.isGalleryLikeByID(arg_3_0)
	local var_3_0 = getProxy(AppreciateProxy):getGalleryLikeIDList()

	return table.contains(var_3_0, arg_3_0)
end

var_0_0.GainBy = {
	Default = 1,
	Drop = 2
}
var_0_0.LockType = {
	Hide = 1,
	Lock = 2
}

function var_0_0.isUnlocked(arg_4_0)
	local var_4_0 = pg.gallery_config[arg_4_0]

	if not var_4_0 then
		return false
	end

	if var_4_0.gain_by == var_0_0.GainBy.Default then
		return true
	end

	return getProxy(AppreciateProxy):isPicUnlockedByID(arg_4_0)
end

function var_0_0.isHidden(arg_5_0)
	local var_5_0 = pg.gallery_config[arg_5_0]

	if not var_5_0 then
		return true
	end

	return not var_0_0.isUnlocked(arg_5_0) and var_5_0.lock_type == var_0_0.LockType.Hide
end

function var_0_0.isLocked(arg_6_0)
	local var_6_0 = pg.gallery_config[arg_6_0]

	if not var_6_0 then
		return false
	end

	return not var_0_0.isUnlocked(arg_6_0) and var_6_0.lock_type == var_0_0.LockType.Lock
end

function var_0_0.getName(arg_7_0)
	local var_7_0 = pg.gallery_config[arg_7_0]

	return var_7_0 and var_7_0.name or ""
end

function var_0_0.getLockTip(arg_8_0)
	local var_8_0 = pg.gallery_config[arg_8_0]

	return var_8_0 and var_8_0.illustrate or ""
end

function var_0_0.filterUnlockedPicIDList(arg_9_0)
	local var_9_0 = {}

	if arg_9_0 and type(arg_9_0) == "table" then
		for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
			if var_0_0.isUnlocked(iter_9_1) then
				table.insert(var_9_0, iter_9_1)
			end
		end
	end

	return var_9_0
end

function var_0_0.UpdateCardLockState(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = var_0_0.isLocked(arg_10_1)
	local var_10_1 = arg_10_0:Find(arg_10_2)

	if IsNil(var_10_1) then
		return
	end

	setActive(var_10_1, var_10_0)

	if not var_10_0 then
		return
	end

	local var_10_2 = var_10_1:Find("TextUnlockTip")

	if not IsNil(var_10_2) then
		setText(var_10_2, var_0_0.getName(arg_10_1))
	end
end

function var_0_0.CheckLockTip(arg_11_0)
	if not var_0_0.isLocked(arg_11_0) then
		return false
	end

	local var_11_0 = var_0_0.getLockTip(arg_11_0)

	if noEmptyStr(var_11_0) then
		pg.TipsMgr.GetInstance():ShowTips(var_11_0)
	end

	return true
end

return var_0_0
