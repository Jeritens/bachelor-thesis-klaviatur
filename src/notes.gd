class_name Notes
enum Note{
	C,
	C_SHARP,
	D,
	D_SHARP,
	E,
	F,
	F_SHARP,
	G,
	G_SHARP,
	A,
	A_SHARP,
	B,
}
enum Scale{
	MAJOR,
	MINOR,
}

#TODO move to a fitting  file later, rename to spell?
enum Action{
	ORB,
	PUNCH,
	BEAM,
	WAVE,
	AREA_OF_EFFECT,
	CROWD_CONTROL,
	WALL,
	CLEAR
}

static func note_to_string(note: Note):
	return Note.keys()[note]

static func note_by_index(index: int):
	return Note[Note.keys()[index]]

static func scale_to_string(scale: Scale):
	return Scale.keys()[scale]
