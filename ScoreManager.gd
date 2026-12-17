extends Node

var score: int = 0

func add_point():
	score += 1
	print("Score: ", score)

func reset_score():
	score = 0
