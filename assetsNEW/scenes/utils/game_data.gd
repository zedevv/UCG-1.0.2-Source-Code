extends Resource
class_name GameData



var worlds: Array[World] = []



var current_pthru: PthruData


func total_levels() -> int:
	var total: = 0
	for w in worlds:
		total += w.total_levels()
	return total

func total_prisms() -> int:
	return total_levels() * 5
