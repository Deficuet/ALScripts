local var_0_0 = {}

var_0_0.GAME_ID = 91
var_0_0.SCORE_TIME_BASE = 100000000
var_0_0.CAR_TPL = {
	"car_tp_1",
	"car_tp_2",
	"car_tp_3",
	"car_tp_4",
	"car_tp_5"
}
var_0_0.ITEM_TPL = {
	"banana_tpl",
	"tuidui_tpl",
	"yilaguan_tpl"
}
var_0_0.BOSS_TPL = "boss_tpl"
var_0_0.BIG_NUM = 10000000
var_0_0.ITEM_SIZE = 110
var_0_0.ADD_TASK = "add task"
var_0_0.USE_TASK = "use task"
var_0_0.SEND_TASK_ID = "send task id"
var_0_0.SET_CAMERA_AUTO = "CarRacingGame_SET_CAMERA_AUTO"
var_0_0.FIRST_CLICK_GAME = "CarRacingGame_FIRST_CLICK_GAME"

local function var_0_1(arg_1_0, arg_1_1)
	local var_1_0 = pg.gameset[arg_1_0]

	return var_1_0 and var_1_0.key_value or arg_1_1
end

var_0_0.CAR_RACING_MAP = {
	1,
	2,
	1,
	2,
	1
}
var_0_0.CAR_RACING_LEN = {
	678,
	1393
}
var_0_0.CAR_RACING_REDUCE_LEN = -140
var_0_0.KILLLER_MOVE_TALK_DISTANCE = 700
var_0_0.NORMAL_WIDTH = 1351
var_0_0.CAMERA_PIANYI_WIDTH = 500
var_0_0.CAMERA_SMOOTH_TIME = 0.1
var_0_0.CAMERA_AUTO_EDGE_PADDING = 160
var_0_0.CAMERA_AUTO_MAX_DISTANCE = 1400
var_0_0.CAMERA_AUTO_FOCUS_RATIO = 0.5
var_0_0.CAR_CONDITION = {
	speedup = 1,
	accelerate = 5,
	breakdown = 2,
	catch = 6,
	finish = 4,
	goline = 7,
	normal = 0,
	stop = 3
}
var_0_0.BOSS_STATE = {
	standing = 2,
	running = 0,
	catch = 1
}
var_0_0.CAR_SPEED_UP_TIME = 1

local function var_0_2(arg_2_0)
	return {
		car_condition_last = 2,
		car_condition = 0,
		obstacle_num_max = 2,
		car_speed_stop = 2,
		car_length_progress = 2000,
		id = arg_2_0,
		car_condition_start = {
			2,
			5
		},
		car_interval_time = {
			4,
			5
		},
		car_interval_time_ex = {
			3,
			4
		},
		car_condition_weight = {
			{
				0,
				20
			},
			{
				1,
				30
			},
			{
				2,
				20
			}
		},
		obstacle_coordinate = {
			{
				2,
				620
			}
		}
	}
end

var_0_0.CAR_CONFIG = {
	table.merge(var_0_2(1), {
		car_speed_normal = 100,
		car_speed_up = 300,
		obstacle_coordinate = {}
	}),
	table.merge(var_0_2(2), {
		car_speed_normal = 100,
		car_speed_up = 300,
		obstacle_coordinate = {}
	}),
	table.merge(var_0_2(3), {
		car_speed_normal = 100,
		car_speed_up = 300
	}),
	table.merge(var_0_2(4), {
		car_speed_normal = 100,
		car_speed_up = 300,
		obstacle_coordinate = {}
	}),
	(table.merge(var_0_2(5), {
		car_speed_normal = 100,
		car_speed_up = 300
	}))
}
var_0_0.OBSTACLE_CONFIG = {
	{
		id = 1,
		obstacle_weight = 40,
		obstacle_car_action = "pia",
		obstacle_car_stop = 2,
		obstacle_reload = {
			4,
			7
		}
	},
	{
		id = 2,
		obstacle_weight = 40,
		obstacle_car_action = "pia",
		obstacle_car_stop = 2,
		obstacle_reload = {
			4,
			7
		}
	},
	{
		id = 3,
		obstacle_weight = 40,
		obstacle_car_action = "pia",
		obstacle_car_stop = 2,
		obstacle_reload = {
			4,
			7
		}
	}
}
var_0_0.KILLER_CONFIG = {
	killer_speed = 130,
	killer_start = 2,
	killer_line_long = 100,
	killer_drag = 2,
	killer_reborn = 3
}

return var_0_0
