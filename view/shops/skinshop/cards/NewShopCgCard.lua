local var_0_0 = class("NewShopCgCard")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0._go = arg_1_1
	arg_1_0._tf = tf(arg_1_1)
	arg_1_0._tf.anchoredPosition = Vector2(0, 0)
	arg_1_0._content = arg_1_0._tf:Find("frame/content")
	arg_1_0._icon = arg_1_0._tf:Find("frame/content/main/bg/mask/icon"):GetComponent(typeof(Image))
	arg_1_0.tagImg = arg_1_0._tf:Find("frame/content/top/tag_activity"):GetComponent(typeof(Image))
	arg_1_0.isSelected = false
end

function var_0_0.Update(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.commodity = arg_2_1

	LoadSpriteAsync("cgpaintingshopicon/" .. arg_2_0.commodity:getCgConfig("prefab"), "", function(arg_3_0)
		arg_2_0._icon.sprite = arg_3_0
	end)
	arg_2_0:UpdateSelected(arg_2_2)

	local var_2_0

	if arg_2_1:getBuyCount() > 0 then
		var_2_0 = "yigoumai"
	elseif arg_2_1:isOwn() then
		var_2_0 = "yigoumai"
	end

	arg_2_0.tagImg.enabled = var_2_0 and var_2_0 ~= "" or false

	if arg_2_0.tagImg.enabled then
		arg_2_0.tagImg.sprite = LoadSprite("ui/SkinShopUI_atlas", "tag_" .. var_2_0)

		arg_2_0.tagImg:SetNativeSize()
	end

	setActive(arg_2_0.tagImg.gameObject, arg_2_0.tagImg.enabled)
end

function var_0_0.UpdateSelected(arg_4_0, arg_4_1)
	if arg_4_0.isSelected ~= arg_4_1 then
		arg_4_0.isSelected = arg_4_1

		local var_4_0 = arg_4_1 and -7.8 or -61

		arg_4_0._content.localPosition = Vector3(0, var_4_0, 0)
	end
end

function var_0_0.Dispose(arg_5_0)
	arg_5_0:UpdateSelected(false)

	arg_5_0._go = nil
	arg_5_0._tf = nil
end

return var_0_0
