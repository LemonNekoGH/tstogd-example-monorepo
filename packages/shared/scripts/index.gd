extends RefCounted

const Answer = preload("./answer.gd")

func value() -> float:
	return Answer.new().value()
