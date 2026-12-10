local var_0_0 = class("CoreScenarioTemplatePage", import("view.base.BaseSubView"))

var_0_0.LINE_COLOR = {
	"43536c",
	"dbe7ea",
	"db6587"
}
var_0_0.TITLE_COLOR = nil
var_0_0.TITLE_ALPHA = {
	0.5,
	1,
	1
}

function var_0_0.getUIName(arg_1_0)
	return "AEBCSScenarioPage"
end

function var_0_0.OnInit(arg_2_0)
	arg_2_0.storyLayer = arg_2_0._tf:Find("Story")
	arg_2_0.top = arg_2_0._tf:Find("TopPage")
	arg_2_0.bg = arg_2_0._tf:Find("bg")
	arg_2_0.storyHolder = arg_2_0._tf:Find("Story/Nodes")
	arg_2_0.storyContainer = arg_2_0.storyHolder:Find("Viewport/Content")
	arg_2_0.nodes = {}
	arg_2_0.progressText = arg_2_0._tf:Find("TopPage/Desc/Text")
	arg_2_0.storyAward = arg_2_0._tf:Find("TopPage/Award")
	arg_2_0.storyNodeTpl = arg_2_0._tf:Find("Story/NodeTemplate")
	arg_2_0.oneLineTpl = arg_2_0._tf:Find("Story/OneLine")
	arg_2_0.branchHeadTpl = arg_2_0._tf:Find("Story/BranchHead")
	arg_2_0.branchCenterTpl = arg_2_0._tf:Find("Story/BranchCenter")
	arg_2_0.branchUpTpl = arg_2_0._tf:Find("Story/BranchUp")
	arg_2_0.branchDownTpl = arg_2_0._tf:Find("Story/BranchDown")
	arg_2_0.unionTailTpl = arg_2_0._tf:Find("Story/UnionTail")
	arg_2_0.unionCenterTpl = arg_2_0._tf:Find("Story/UnionCenter")
	arg_2_0.unionUpTpl = arg_2_0._tf:Find("Story/UnionUp")
	arg_2_0.unionDownTpl = arg_2_0._tf:Find("Story/UnionDown")
	arg_2_0.unreleasedNodeTpl = arg_2_0._tf:Find("Story/UnreleasedNode")

	setActive(arg_2_0.storyNodeTpl, false)
	setActive(arg_2_0.oneLineTpl, false)
	setActive(arg_2_0.branchHeadTpl, false)
	setActive(arg_2_0.branchCenterTpl, false)
	setActive(arg_2_0.branchUpTpl, false)
	setActive(arg_2_0.branchDownTpl, false)
	setActive(arg_2_0.unionTailTpl, false)
	setActive(arg_2_0.unionCenterTpl, false)
	setActive(arg_2_0.unionUpTpl, false)
	setActive(arg_2_0.unionDownTpl, false)
	setActive(arg_2_0.unreleasedNodeTpl, false)

	arg_2_0.pools = {
		[arg_2_0.storyNodeTpl] = PoolUtil.New(go(arg_2_0.storyNodeTpl), 0),
		[arg_2_0.oneLineTpl] = PoolUtil.New(go(arg_2_0.oneLineTpl), 0),
		[arg_2_0.branchHeadTpl] = PoolUtil.New(go(arg_2_0.branchHeadTpl), 0),
		[arg_2_0.branchCenterTpl] = PoolUtil.New(go(arg_2_0.branchCenterTpl), 0),
		[arg_2_0.branchUpTpl] = PoolUtil.New(go(arg_2_0.branchUpTpl), 0),
		[arg_2_0.branchDownTpl] = PoolUtil.New(go(arg_2_0.branchDownTpl), 0),
		[arg_2_0.unionTailTpl] = PoolUtil.New(go(arg_2_0.unionTailTpl), 0),
		[arg_2_0.unionCenterTpl] = PoolUtil.New(go(arg_2_0.unionCenterTpl), 0),
		[arg_2_0.unionUpTpl] = PoolUtil.New(go(arg_2_0.unionUpTpl), 0),
		[arg_2_0.unionDownTpl] = PoolUtil.New(go(arg_2_0.unionDownTpl), 0),
		[arg_2_0.unreleasedNodeTpl] = PoolUtil.New(go(arg_2_0.unreleasedNodeTpl), 0)
	}
	arg_2_0.nodeTplWidth = arg_2_0.storyNodeTpl.rect.width
	arg_2_0.oneLineWidth = arg_2_0.oneLineTpl.rect.width
	arg_2_0.oneLineHeight = arg_2_0.oneLineTpl.rect.height
	arg_2_0.branchHeadWidth = arg_2_0.branchHeadTpl.rect.width
	arg_2_0.branchUpWidth = arg_2_0.branchUpTpl.rect.width
	arg_2_0.branchUpHeight = arg_2_0.branchUpTpl.rect.height
	arg_2_0.UnionTailWidth = arg_2_0.unionTailTpl.rect.width
	arg_2_0.activeItems = {}
	arg_2_0.displayChapterIDs = {}
	arg_2_0.chapterTFsById = {}
	arg_2_0.storyNodeTFsById = {}
	arg_2_0.topPage = arg_2_0._tf:Find("TopPage")
	arg_2_0.backBtn = arg_2_0._tf:Find("TopPage/top/btn_back")
	arg_2_0.homeBtn = arg_2_0._tf:Find("TopPage/top/btn_home")

	onButton(arg_2_0, arg_2_0.backBtn, function()
		arg_2_0:Hide()
	end, SFX_PANEL)
	onButton(arg_2_0, arg_2_0.homeBtn, function()
		arg_2_0.event:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	setText(arg_2_0._tf:Find("TopPage/Desc/Desc"), i18n("series_enemy_storyreward"))

	arg_2_0.currentBG = nil
end

function var_0_0.SetCoreStoryPage(arg_5_0, arg_5_1)
	arg_5_0.coreStoryPage = arg_5_1
end

function var_0_0.SetActivity(arg_6_0, arg_6_1)
	arg_6_0.activity = arg_6_1

	arg_6_0:BuildStoryTree()
end

function var_0_0.BuildStoryTree(arg_7_0)
	arg_7_0.spStoryIDs = arg_7_0.activity:getConfig("config_client").storys
	arg_7_0.spStoryNodes = {}

	_.each(arg_7_0.spStoryIDs, function(arg_8_0)
		table.insert(arg_7_0.spStoryNodes, ActivitySpStoryNode.New({
			configId = arg_8_0
		}))
	end)

	arg_7_0.nodeRootList, arg_7_0.nodeChildDict = {}, {}

	_.each(arg_7_0.spStoryNodes, function(arg_9_0)
		local var_9_0 = arg_9_0:GetPreNodes()

		if #var_9_0 == 0 then
			table.insert(arg_7_0.nodeRootList, arg_9_0)
		else
			_.each(var_9_0, function(arg_10_0)
				arg_7_0.nodeChildDict[arg_10_0] = arg_7_0.nodeChildDict[arg_10_0] or {}

				table.insert(arg_7_0.nodeChildDict[arg_10_0], arg_9_0)
			end)
		end
	end)
end

function var_0_0.IsShowRed(arg_11_0, arg_11_1)
	arg_11_0:SetActivity(arg_11_1)
	arg_11_0:UpdateStoryNodeStatus()

	local var_11_0 = false

	for iter_11_0 = 1, #arg_11_0.spStoryNodes do
		local var_11_1 = arg_11_0.spStoryNodes[iter_11_0]

		arg_11_0:checkRequireBlock(var_11_1)

		if arg_11_0.spStoryUnlockNode then
			var_11_0 = true

			break
		end
	end

	arg_11_0.spStoryUnlockNode = nil
	arg_11_0.spStoryUnreleasedNode = nil

	return var_11_0
end

function var_0_0.UpdateView(arg_12_0, arg_12_1)
	arg_12_0:UpdateStoryNodeStatus()
	arg_12_0:UpdateStory(arg_12_1)
	arg_12_0:Move2UnlockStory()
	arg_12_0:SwitchStoryMapAndBGM()
	setActive(arg_12_0.storyLayer, true)
	arg_12_0:TrySubmitTask()
end

function var_0_0.RecyclePools(arg_13_0)
	for iter_13_0 = #arg_13_0.activeItems, 1, -1 do
		local var_13_0 = arg_13_0.activeItems[iter_13_0]
		local var_13_1 = arg_13_0.pools[var_13_0.template]

		if var_13_0.template == arg_13_0.oneLineTpl then
			setSizeDelta(var_13_0.active, {
				x = arg_13_0.oneLineWidth,
				y = arg_13_0.oneLineHeight
			})
		end

		var_13_1:Enqueue(var_13_0.active)
	end

	table.clean(arg_13_0.activeItems)

	arg_13_0.storyNodeTFsById = {}
end

local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3

function var_0_0.UpdateStoryNodeStatus(arg_14_0)
	arg_14_0.storyNodeStatus, arg_14_0.storyReadCount, arg_14_0.storyReadMax = ActivitySpStoryNode.CalcNodesStatus(arg_14_0.spStoryNodes)
end

function var_0_0.checkRequireBlock(arg_15_0, arg_15_1)
	local var_15_0 = arg_15_1:GetConfigID()
	local var_15_1 = arg_15_0.storyNodeStatus[var_15_0]

	if var_15_1.reuqire and var_15_1.status ~= var_0_3 and arg_15_1:GetCleanAnimator() then
		if var_15_1.status == var_0_1 then
			arg_15_0.spStoryUnreleasedNode = arg_15_1

			return false
		elseif var_15_1.status == var_0_2 then
			local var_15_2 = getProxy(PlayerProxy):getRawData().id

			if PlayerPrefs.GetInt("player_" .. var_15_2 .. "_activity_spStoryNodeID_" .. var_15_0 .. "_unlock", 0) == 0 then
				arg_15_0.spStoryUnlockNode = arg_15_1

				return false
			end
		end
	end

	return true
end

function var_0_0.UpdateStory(arg_16_0, arg_16_1)
	arg_16_0:RecyclePools()

	local var_16_0 = arg_16_0.LINE_COLOR
	local var_16_1 = 0
	local var_16_2 = 150
	local var_16_3 = 150
	local var_16_4 = arg_16_0.nodeTplWidth
	local var_16_5 = arg_16_0.oneLineWidth
	local var_16_6 = arg_16_0.branchHeadWidth
	local var_16_7 = arg_16_0.branchUpWidth
	local var_16_8 = arg_16_0.branchUpHeight
	local var_16_9 = arg_16_0.UnionTailWidth
	local var_16_10 = arg_16_0.NODE_SPACING or 95
	local var_16_11 = arg_16_0.TAIL_SPACING or 82
	local var_16_12 = 20
	local var_16_13 = 0
	local var_16_14 = pg.NewStoryMgr.GetInstance()

	for iter_16_0, iter_16_1 in ipairs(arg_16_0.nodeRootList) do
		local var_16_15 = {
			{
				node = iter_16_1,
				nodePos = Vector2.New(var_16_2, (iter_16_0 - 1) * 400)
			}
		}

		local function var_16_16()
			local var_17_0 = table.remove(var_16_15, 1)
			local var_17_1 = var_17_0.node

			if not arg_16_0:checkRequireBlock(var_17_1) then
				var_16_13 = var_17_0.nodePos.x + var_16_3

				return false
			end

			local var_17_2 = var_17_1:GetConfigID()

			;(function()
				local var_18_0 = arg_16_0:DequeItem(arg_16_0.storyNodeTpl, arg_16_1)

				var_18_0.name = var_17_2

				setAnchoredPosition(var_18_0, var_17_0.nodePos)

				arg_16_0.storyNodeTFsById[var_17_2] = {
					nodeTF = tf(var_18_0)
				}
			end)()

			local var_17_3 = arg_16_0.nodeChildDict[var_17_2] or {}

			if #var_17_3 == 0 then
				var_16_13 = var_17_0.nodePos.x + var_16_4 + var_16_3
			elseif #var_17_3 == 1 then
				local var_17_4 = var_17_3[1]
				local var_17_5 = var_17_4:GetConfigID()
				local var_17_6 = arg_16_0:DequeItem(arg_16_0.oneLineTpl, arg_16_1)

				var_17_6.name = string.format("Line%s_%s", var_17_2, var_17_5)

				setAnchoredPosition(var_17_6, var_17_0.nodePos + Vector2.New(var_16_4 + var_16_12, 0))

				nextPos = tf(var_17_6).anchoredPosition + Vector2.New(var_16_5 + var_16_10, 0)

				local var_17_7 = arg_16_0.storyNodeStatus[var_17_5].status
				local var_17_8 = tf(var_17_6):Find("mask/Lines")

				eachChild(var_17_8, function(arg_19_0)
					setImageColor(arg_19_0, Color.NewHex(var_16_0[var_17_7]))
				end)
				table.insert(var_16_15, {
					node = var_17_4,
					nodePos = nextPos
				})
			elseif #var_17_3 > 1 then
				local var_17_9 = {}
				local var_17_10

				table.Ipairs(var_17_3, function(arg_20_0, arg_20_1)
					local var_20_0 = 0
					local var_20_1 = arg_20_1

					local function var_20_2()
						var_20_0 = var_20_0 + 1

						local var_21_0 = arg_16_0.nodeChildDict[var_20_1:GetConfigID()]

						assert(#var_21_0 <= 1)

						local var_21_1 = var_21_0[1]

						if var_21_1 and #var_21_1:GetPreNodes() == 1 then
							var_20_1 = var_21_1

							return true
						else
							var_17_10 = var_21_1
						end
					end

					while var_20_2() do
						-- block empty
					end

					var_17_9[arg_20_0] = var_20_0
				end)

				local var_17_11 = _.max(var_17_9)
				local var_17_12 = var_17_11 * (var_16_4 + var_16_10 + var_16_12) + (var_17_11 - 1) * var_16_5
				local var_17_13 = var_17_0.nodePos + Vector2.New(var_16_4 + var_16_12, 0)

				;(function()
					local var_22_0 = arg_16_0:DequeItem(arg_16_0.branchHeadTpl, arg_16_1)

					setAnchoredPosition(var_22_0, var_17_13)

					var_17_13 = var_17_13 + Vector2.New(var_16_6, 0)

					local var_22_1 = arg_16_0.storyNodeStatus[var_17_3[1]:GetConfigID()].status
					local var_22_2 = tf(var_22_0):Find("mask/Lines")

					eachChild(var_22_2, function(arg_23_0)
						setImageColor(arg_23_0, Color.NewHex(var_16_0[var_22_1]))
					end)
				end)()

				local var_17_14

				table.Ipairs(var_17_3, function(arg_24_0, arg_24_1)
					local var_24_0 = var_16_5

					if var_17_9[arg_24_0] < var_17_11 then
						local var_24_1 = var_17_9[arg_24_0]

						var_24_0 = (var_17_12 - var_24_1 * (var_16_4 + var_16_10 + var_16_12)) / (var_24_1 + 1)
					end

					local var_24_2 = arg_24_1:GetConfigID()
					local var_24_3 = var_17_13

					;(function()
						local var_25_0

						if arg_24_0 == 1 then
							var_25_0 = arg_16_0:DequeItem(arg_16_0.branchUpTpl, arg_16_1)

							setAnchoredPosition(var_25_0, var_24_3)

							var_24_3 = var_24_3 + Vector2.New(var_16_7, var_16_8)

							if var_17_9[arg_24_0] < var_17_11 then
								setSizeDelta(var_25_0, {
									x = var_16_7 + var_24_0,
									y = var_16_8
								})

								local var_25_1 = tf(var_25_0):Find("Line_1").sizeDelta

								var_25_1.x = var_25_1.x + var_24_0

								setSizeDelta(tf(var_25_0):Find("Line_1"), var_25_1)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						elseif arg_24_0 == 3 or arg_24_0 == 2 and #var_17_3 == 2 then
							var_25_0 = arg_16_0:DequeItem(arg_16_0.branchDownTpl, arg_16_1)

							setAnchoredPosition(var_25_0, var_24_3)

							var_24_3 = var_24_3 + Vector2.New(var_16_7, -var_16_8)

							if var_17_9[arg_24_0] < var_17_11 then
								setSizeDelta(var_25_0, {
									x = var_16_7 + var_24_0,
									y = var_16_8
								})

								local var_25_2 = tf(var_25_0):Find("Line_1").sizeDelta

								var_25_2.x = var_25_2.x + var_24_0

								setSizeDelta(tf(var_25_0):Find("Line_1"), var_25_2)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						else
							var_25_0 = arg_16_0:DequeItem(arg_16_0.branchCenterTpl, arg_16_1)

							setAnchoredPosition(var_25_0, var_24_3)

							var_24_3 = var_24_3 + Vector2.New(var_16_7, 0)

							if var_17_9[arg_24_0] < var_17_11 then
								local var_25_3 = tf(var_25_0).sizeDelta

								var_25_3.x = var_25_3.x + var_24_0

								setSizeDelta(var_25_0, var_25_3)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						end

						var_25_0.name = string.format("Branch%s_%s", var_17_2, var_24_2)

						local var_25_4 = arg_16_0.storyNodeStatus[var_24_2].status
						local var_25_5 = tf(var_25_0):Find("mask/Lines")

						eachChild(var_25_5, function(arg_26_0)
							setImageColor(arg_26_0, Color.NewHex(var_16_0[var_25_4]))
						end)
					end)()

					var_24_3 = var_24_3 + Vector2.New(var_16_10, 0)

					if not arg_16_0:checkRequireBlock(arg_24_1) then
						var_16_13 = var_24_3.x
						var_17_14 = true

						return
					end

					local var_24_4 = arg_16_0:DequeItem(arg_16_0.storyNodeTpl, arg_16_1)

					var_24_4.name = var_24_2

					setAnchoredPosition(var_24_4, var_24_3)

					arg_16_0.storyNodeTFsById[var_24_2] = {
						nodeTF = tf(var_24_4)
					}
					var_24_3 = var_24_3 + Vector2.New(var_16_4 + var_16_12, 0)

					local var_24_5 = arg_16_0.nodeChildDict[var_24_2][1]
					local var_24_6 = arg_24_1

					local function var_24_7()
						if not var_24_5 or var_24_5 == var_17_10 then
							return
						end

						local var_27_0 = arg_16_0:DequeItem(arg_16_0.oneLineTpl, arg_16_1)

						var_27_0.name = string.format("Line%s_%s", var_24_6:GetConfigID(), var_24_5:GetConfigID())

						setAnchoredPosition(var_27_0, var_24_3)

						var_24_3 = var_24_3 + Vector2.New(var_24_0 + var_16_10, 0)

						setSizeDelta(var_27_0, {
							x = var_24_0,
							y = arg_16_0.oneLineHeight
						})

						local var_27_1 = arg_16_0.storyNodeStatus[var_24_5:GetConfigID()].status
						local var_27_2 = tf(var_27_0):Find("mask/Lines")

						eachChild(var_27_2, function(arg_28_0)
							setImageColor(arg_28_0, Color.NewHex(var_16_0[var_27_1]))
						end)

						if not arg_16_0:checkRequireBlock(var_24_5) then
							var_16_13 = var_24_3.x
							var_17_14 = true

							return
						end

						local var_27_3 = arg_16_0:DequeItem(arg_16_0.storyNodeTpl, arg_16_1)

						var_27_3.name = var_24_5:GetConfigID()

						setAnchoredPosition(var_27_3, var_24_3)

						arg_16_0.storyNodeTFsById[var_24_5:GetConfigID()] = {
							nodeTF = tf(var_27_3)
						}
						var_24_3 = var_24_3 + Vector2.New(var_16_4 + var_16_12, 0)
						var_24_5, var_24_6 = arg_16_0.nodeChildDict[var_24_5:GetConfigID()][1], var_24_5

						return true
					end

					while var_24_7() do
						-- block empty
					end

					if var_17_10 then
						local var_24_8

						if arg_24_0 == 1 then
							var_24_8 = arg_16_0:DequeItem(arg_16_0.unionUpTpl, arg_16_1)

							setAnchoredPosition(var_24_8, var_24_3)

							if var_17_9[arg_24_0] < var_17_11 then
								setSizeDelta(var_24_8, {
									x = var_16_7 + var_24_0,
									y = var_16_8
								})

								local var_24_9 = tf(var_24_8):Find("Line_1").sizeDelta

								var_24_9.x = var_24_9.x + var_24_0

								setSizeDelta(tf(var_24_8):Find("Line_1"), var_24_9)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						elseif arg_24_0 == 3 or arg_24_0 == 2 and #var_17_3 == 2 then
							var_24_8 = arg_16_0:DequeItem(arg_16_0.unionDownTpl, arg_16_1)

							setAnchoredPosition(var_24_8, var_24_3)

							if var_17_9[arg_24_0] < var_17_11 then
								setSizeDelta(var_24_8, {
									x = var_16_7 + var_24_0,
									y = var_16_8
								})

								local var_24_10 = tf(var_24_8):Find("Line_1").sizeDelta

								var_24_10.x = var_24_10.x + var_24_0

								setSizeDelta(tf(var_24_8):Find("Line_1"), var_24_10)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						else
							var_24_8 = arg_16_0:DequeItem(arg_16_0.unionCenterTpl, arg_16_1)

							setAnchoredPosition(var_24_8, var_24_3)

							if var_17_9[arg_24_0] < var_17_11 then
								local var_24_11 = tf(var_24_8).sizeDelta

								var_24_11.x = var_24_11.x + var_24_0

								setSizeDelta(var_24_8, var_24_11)

								var_24_3 = var_24_3 + Vector2.New(var_24_0, 0)
							end
						end

						var_24_8.name = string.format("Union%s_%s", var_24_6:GetConfigID(), var_17_10:GetConfigID())

						local var_24_12 = arg_16_0.storyNodeStatus[var_17_10:GetConfigID()].status
						local var_24_13 = tf(var_24_8):Find("mask/Lines")

						eachChild(var_24_13, function(arg_29_0)
							setImageColor(arg_29_0, Color.NewHex(var_16_0[var_24_12]))
						end)
					end
				end)

				if var_17_14 then
					return false
				end

				var_17_13 = var_17_13 + Vector2.New(var_17_12 + var_16_7, 0)

				if var_17_10 then
					(function()
						var_17_13 = var_17_13 + Vector2.New(var_16_7, 0)

						local var_30_0 = arg_16_0:DequeItem(arg_16_0.unionTailTpl, arg_16_1)

						setAnchoredPosition(var_30_0, var_17_13)

						var_17_13 = var_17_13 + Vector2.New(var_16_9 + var_16_11, 0)

						local var_30_1 = arg_16_0.storyNodeStatus[var_17_10:GetConfigID()].status
						local var_30_2 = tf(var_30_0):Find("mask/Lines")

						eachChild(var_30_2, function(arg_31_0)
							setImageColor(arg_31_0, Color.NewHex(var_16_0[var_30_1]))
						end)
					end)()
					table.insert(var_16_15, {
						node = var_17_10,
						nodePos = var_17_13
					})
				else
					var_16_13 = var_17_13 + var_16_3
				end
			end

			return next(var_16_15)
		end

		while var_16_16() do
			-- block empty
		end

		var_16_1 = math.max(var_16_1, var_16_13)
	end

	setSizeDelta(arg_16_0.storyContainer, {
		x = var_16_1
	})

	if arg_16_0.spStoryUnreleasedNode or arg_16_0.spStoryUnlockNode then
		local var_16_17 = tf(arg_16_0:DequeItem(arg_16_0.unreleasedNodeTpl), arg_16_1)

		setAnchoredPosition(var_16_17, {
			y = 0,
			x = var_16_13
		})

		local var_16_18

		if arg_16_0.spStoryUnreleasedNode then
			local var_16_19 = arg_16_0.storyNodeStatus[arg_16_0.spStoryUnreleasedNode:GetConfigID()].reuqire

			setText(var_16_17:Find("text"), i18n("scenario_unlock_pt_require", var_16_19))

			var_16_18 = arg_16_0.spStoryUnreleasedNode:GetCleanAnimator()
		elseif arg_16_0.spStoryUnlockNode then
			setText(var_16_17:Find("text"), i18n("scenario_unlock"))

			local var_16_20 = arg_16_0.spStoryUnlockNode:GetConfigID()

			onButton(arg_16_0, var_16_17:Find("btn_unlock"), function()
				local var_32_0 = getProxy(PlayerProxy):getRawData().id

				PlayerPrefs.SetInt("player_" .. var_32_0 .. "_activity_spStoryNodeID_" .. var_16_20 .. "_unlock", 1)
				arg_16_0:UpdateView(true)
				arg_16_0:Move2UnlockStory()
			end)

			var_16_18 = arg_16_0.spStoryUnlockNode:GetCleanAnimator()
		end

		LoadAnyAsync("ui/" .. var_16_18, "", nil, function(arg_33_0)
			local var_33_0 = arg_33_0
			local var_33_1 = Vector3.New(-525, 0, 0)

			tf(var_33_0).localPosition = var_33_1

			setParent(var_33_0, var_16_17)
			WorldConst.ArrayEffectOrder(var_16_17, 200)
		end)
	end

	arg_16_0.spStoryUnreleasedNode = nil
	arg_16_0.spStoryUnlockNode = nil

	local var_16_21 = arg_16_0.spStoryNodes

	for iter_16_2 = 1, #var_16_21 do
		local var_16_22 = var_16_21[iter_16_2]
		local var_16_23 = var_16_22:GetConfigID()

		if arg_16_0.storyNodeTFsById[var_16_23] then
			local var_16_24 = arg_16_0.storyNodeStatus[var_16_23].status
			local var_16_25 = arg_16_0.storyNodeTFsById[var_16_23].nodeTF
			local var_16_26 = var_16_25:Find("info/bk/title_form/title")
			local var_16_27 = arg_16_0.TITLE_COLOR
			local var_16_28 = arg_16_0.TITLE_ALPHA or {
				0.5,
				1,
				1
			}

			if var_16_27 and var_16_27[var_16_24] then
				setTextColor(var_16_26, Color.NewHex(var_16_27[var_16_24]))
			end

			if var_16_24 == var_0_1 then
				local var_16_29 = var_16_22:GetUnlockDesc()
				local var_16_30 = ""

				if type(var_16_29) == "table" then
					local var_16_31 = arg_16_0.storyNodeStatus[var_16_23].conditionFinishedList or {}

					var_16_30 = var_16_29[1] or ""

					for iter_16_3, iter_16_4 in ipairs(var_16_29) do
						if not var_16_31[iter_16_3] then
							var_16_30 = iter_16_4 or ""

							break
						end
					end
				else
					var_16_30 = var_16_29 or ""
				end

				arg_16_0:RefreshUnlockDesc(var_16_25, HXSet.hxLan(var_16_22:GetDisplayName()), HXSet.hxLan(var_16_30))
				setTextAlpha(var_16_26, var_16_28[var_16_24] or 0.5)
			else
				arg_16_0:RefreshNodeTitle(var_16_25, HXSet.hxLan(var_16_22:GetDisplayName()))
				setTextAlpha(var_16_26, var_16_28[var_16_24] or 1)
			end

			local var_16_32 = var_16_22:GetType()

			setActive(var_16_25:Find("circle/lock"), var_16_24 == var_0_1)

			if var_16_24 == var_0_1 then
				setActive(var_16_25:Find("circle/Story"), false)
				setActive(var_16_25:Find("circle/Battle"), false)
				setText(var_16_25:Find(""))
			elseif var_16_32 == ActivitySpStoryNode.NODE_TYPE.STORY then
				setActive(var_16_25:Find("circle/Story"), var_16_32 == ActivitySpStoryNode.NODE_TYPE.STORY)
				setActive(var_16_25:Find("circle/Battle"), var_16_32 == ActivitySpStoryNode.NODE_TYPE.BATTLE)
				setActive(var_16_25:Find("circle/Story/Done"), var_16_24 == var_0_3)
			elseif var_16_32 == ActivitySpStoryNode.NODE_TYPE.BATTLE then
				setActive(var_16_25:Find("circle/Story"), var_16_32 == ActivitySpStoryNode.NODE_TYPE.STORY)
				setActive(var_16_25:Find("circle/Battle"), var_16_32 == ActivitySpStoryNode.NODE_TYPE.BATTLE)
				setActive(var_16_25:Find("circle/Battle/Done"), var_16_24 == var_0_3)
			end

			setActive(var_16_25:Find("circle/bk/Inactive"), var_16_24 == var_0_1)
			setActive(var_16_25:Find("circle/bk/Active"), var_16_24 == var_0_2)
			setActive(var_16_25:Find("circle/bk/Readed"), var_16_24 == var_0_3)
			setActive(var_16_25:Find("info/bk/BG/Inactive"), var_16_24 == var_0_1)
			setActive(var_16_25:Find("info/bk/BG/Active"), var_16_24 ~= var_0_1)

			local var_16_33 = var_16_25:Find("condition")

			if var_16_33 then
				local var_16_34 = arg_16_0.storyNodeStatus[var_16_23]
				local var_16_35 = var_16_34.hasTaskCondition and not var_16_34.taskConditionFinished

				setActive(var_16_33, var_16_35)

				if var_16_35 then
					local var_16_36 = var_16_34.taskConditionTextKey
					local var_16_37 = var_16_36 and i18n(var_16_36) or ""
					local var_16_38 = var_16_33:Find("Text") or var_16_33:Find("text")

					if var_16_38 then
						setText(var_16_38, var_16_37)
					else
						setText(var_16_33, var_16_37)
					end
				end
			end

			onButton(arg_16_0, var_16_25, function()
				if var_16_24 == var_0_1 then
					return
				end

				local var_34_0 = var_16_22:GetStoryName()

				arg_16_0:PlayStory(var_34_0, function()
					arg_16_0:UpdateView(true)
					arg_16_0:Move2UnlockStory()
				end, true)
			end)
		end
	end

	local var_16_39 = arg_16_0.storyReadCount
	local var_16_40 = arg_16_0.storyReadMax

	setText(arg_16_0.progressText, var_16_39 .. "/" .. var_16_40)
	setActive(arg_16_0.storyAward, tobool(arg_16_0.storyTask))

	if arg_16_0.storyTask then
		local var_16_41 = arg_16_0.storyTask:getConfig("award_display")
		local var_16_42 = Drop.New({
			type = var_16_41[1][1],
			id = var_16_41[1][2],
			count = var_16_41[1][3]
		})

		updateDrop(arg_16_0.storyAward:Find("IconTpl"), var_16_42)

		local var_16_43 = arg_16_0.storyTask:getTaskStatus()

		setActive(arg_16_0.storyAward:Find("get"), var_16_43 == 1)
		setActive(arg_16_0.storyAward:Find("got"), var_16_43 == 2)
		onButton(arg_16_0, arg_16_0.storyAward, function()
			arg_16_0.coreStoryPage:emit(BaseUI.ON_DROP, var_16_42)
		end)
	end
end

function var_0_0.DequeItem(arg_37_0, arg_37_1, arg_37_2)
	local var_37_0 = arg_37_0.pools[arg_37_1]:Dequeue()

	table.insert(arg_37_0.activeItems, {
		template = arg_37_1,
		active = var_37_0
	})
	setActive(var_37_0, true)
	setParent(var_37_0, arg_37_0.storyContainer)

	local var_37_1 = var_37_0:GetComponent(typeof(Animation))

	if var_37_1 then
		var_37_1.enabled = not arg_37_2
	end

	return var_37_0
end

function var_0_0.Move2UnlockStory(arg_38_0)
	local var_38_0 = arg_38_0.spStoryNodes
	local var_38_1

	for iter_38_0 = #var_38_0, 1, -1 do
		local var_38_2 = var_38_0[iter_38_0]
		local var_38_3 = var_38_2:GetConfigID()
		local var_38_4 = arg_38_0.storyNodeStatus[var_38_3]

		if var_38_4.status > var_0_1 and (not var_38_4.reuqire or not var_38_2:GetCleanAnimator()) then
			var_38_1 = var_38_3

			break
		end
	end

	if not var_38_1 then
		for iter_38_1 = 1, #var_38_0 do
			local var_38_5 = var_38_0[iter_38_1]:GetConfigID()

			if arg_38_0.storyNodeTFsById[var_38_5] then
				var_38_1 = var_38_5

				break
			end
		end
	end

	if not var_38_1 then
		setAnchoredPosition(arg_38_0.storyContainer, {
			x = 0
		})

		return
	end

	local var_38_6 = arg_38_0.storyNodeTFsById[var_38_1].nodeTF
	local var_38_7 = arg_38_0.storyNodeTpl.rect.width
	local var_38_8 = var_38_6.anchoredPosition.x + var_38_7 * 0.5 - arg_38_0.storyContainer.parent.rect.width * 0.5
	local var_38_9 = math.clamp(var_38_8, 0, math.max(0, arg_38_0.storyContainer.rect.width - arg_38_0.storyContainer.parent.rect.width))

	setAnchoredPosition(arg_38_0.storyContainer, {
		x = -var_38_9
	})
end

function var_0_0.SwitchStoryMapAndBGM(arg_39_0)
	local var_39_0 = arg_39_0.activity:getConfig("config_client").default_background
	local var_39_1 = arg_39_0.activity:getConfig("config_client").default_bgm
	local var_39_2
	local var_39_3 = arg_39_0.spStoryNodes

	for iter_39_0 = 1, #var_39_3 do
		local var_39_4 = var_39_3[iter_39_0]
		local var_39_5 = var_39_4:GetConfigID()

		if arg_39_0.storyNodeStatus[var_39_5].status == var_0_3 then
			local var_39_6 = var_39_4:GetCleanAnimator()

			var_39_0 = var_39_4:GetCleanBG() ~= "" and var_39_4:GetCleanBG() or var_39_0

			if var_39_4:GetCleanBGM() ~= "" then
				var_39_1 = var_39_4:GetCleanBGM() or var_39_1
			end
		else
			break
		end
	end

	if var_39_0 ~= nil and var_39_0 ~= "" then
		arg_39_0:SwitchBG({
			{
				BG = var_39_0
			}
		})
	end

	if var_39_1 ~= nil and var_39_1 ~= "" then
		pg.BgmMgr.GetInstance():Push(arg_39_0.__cname, var_39_1)
	end
end

function var_0_0.SwitchBG(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	if not arg_40_1 or #arg_40_1 <= 0 then
		existCall(arg_40_2)

		return
	elseif arg_40_3 then
		-- block empty
	elseif table.equal(arg_40_0.currentBG, arg_40_1) then
		return
	end

	arg_40_0.currentBG = arg_40_1

	SetActive(arg_40_0.bg, true)
	arg_40_0._loader:GetImageSprite("bg/" .. arg_40_1[1].BG, "", arg_40_0.bg, false)
end

function var_0_0.TrySubmitTask(arg_41_0)
	local var_41_0 = true

	for iter_41_0, iter_41_1 in ipairs(arg_41_0.spStoryNodes) do
		local var_41_1 = iter_41_1:GetStoryName()

		if var_41_1 and var_41_1 ~= "" then
			var_41_0 = var_41_0 and pg.NewStoryMgr.GetInstance():IsPlayed(var_41_1)
		end

		if not var_41_0 then
			break
		end
	end

	arg_41_0:UpdateStoryTask()

	if var_41_0 and arg_41_0.storyTask and arg_41_0.storyTask:getTaskStatus() == 1 then
		arg_41_0.coreStoryPage:emit(ActivityMediator.ON_TASK_SUBMIT, arg_41_0.storyTask)

		return
	end
end

function var_0_0.PlayStory(arg_42_0, arg_42_1, arg_42_2, arg_42_3)
	if not arg_42_1 then
		return existCall(arg_42_2)
	end

	local var_42_0 = pg.NewStoryMgr.GetInstance()
	local var_42_1 = var_42_0:IsPlayed(arg_42_1)

	seriesAsync({
		function(arg_43_0)
			if var_42_1 and not arg_42_3 then
				return arg_43_0()
			end

			local var_43_0 = tonumber(arg_42_1)

			if var_43_0 and var_43_0 > 0 then
				arg_42_0.coreStoryPage:emit(ActivityMediator.GO_PERFORM_COMBAT, {
					stageId = var_43_0,
					exitCallback = arg_42_2
				})
			else
				var_42_0:Play(arg_42_1, arg_43_0, arg_42_3)
			end
		end,
		function(arg_44_0, ...)
			existCall(arg_42_2, ...)
		end
	})
end

function var_0_0.UpdateStoryTask(arg_45_0)
	local var_45_0 = arg_45_0.activity:getConfig("config_client").task_id
	local var_45_1 = getProxy(TaskProxy):getTaskVO(var_45_0)

	if not var_45_1 then
		errorMsg("Missing Activity Task ID : " .. var_45_0)
	end

	arg_45_0.storyTask = var_45_1 or Task.New({
		id = var_45_0
	})
end

function var_0_0.OnSubmitTaskDone(arg_46_0)
	arg_46_0:UpdateView()
end

function var_0_0.RefreshNodeTitle(arg_47_0, arg_47_1, arg_47_2)
	setScrollText(arg_47_1:Find("info/bk/title_form/title"), arg_47_2)
end

function var_0_0.RefreshUnlockDesc(arg_48_0, arg_48_1, arg_48_2, arg_48_3)
	setScrollText(arg_48_1:Find("info/bk/title_form/title"), arg_48_3)
end

function var_0_0.Show(arg_49_0)
	var_0_0.super.Show(arg_49_0)
	arg_49_0:OverlayPanel(arg_49_0._tf)
	arg_49_0:OverlayPanel(arg_49_0.topPage, {
		stopTop = true
	})
end

function var_0_0.Hide(arg_50_0)
	arg_50_0:UnOverlayPanel(arg_50_0.topPage, arg_50_0._tf)
	arg_50_0:UnOverlayPanel(arg_50_0._tf, arg_50_0._parentTf)
	var_0_0.super.Hide(arg_50_0)

	local var_50_0 = arg_50_0.viewComponent
	local var_50_1 = arg_50_0.coreStoryPage

	if var_50_0 and not var_50_0.exited and var_50_1 then
		var_50_1:emit(ActivityMainScene.FLUSH_TABS)

		if var_50_1.refreshStoryPoint then
			var_50_1:refreshStoryPoint()
		end
	end
end

function var_0_0.OnDestroy(arg_51_0)
	arg_51_0:RecyclePools()

	for iter_51_0, iter_51_1 in pairs(arg_51_0.pools) do
		iter_51_1:Clear()
	end
end

return var_0_0
