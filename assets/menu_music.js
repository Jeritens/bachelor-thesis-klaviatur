//scale caster title music
//strudel.cc
setcpm(130 / 4)

const key = "D:major"
const bank_bd = "casiosk1"
const bank = "casiovl1"

const kick = s("bd").struct("1 0 1 0").bank(bank_bd).gain(3)
const highhat = s("hh").struct("1*8").bank(bank).gain(1.5)
const snare = s("sd").struct("0 1 0 1").bank(bank).gain(2)

const bridge_bass = n("0 4 0 4 0 4 0 4".add("<0 2 5 4>").add("-7")).sound("z_square").scale(key).legato(".2")
const bridge_melody = n("0 2 4 2".add("<0 2 5 4>")).struct("1(<5 7>,8)*2").sound("z_square").scale(key).legato("0.4")

const bass = n("0 4 0 4 0 4 0 4".add("<0 2 5 4>/2").add("-7")).sound("z_square").scale(key).legato(".2")

const melody = n(`<
[[0,2] [0,2] [[0,2] 3] [2 1]]
[[0,2] [0,2] [[0,2] 3] [2 1]]

[[2,4] [2,4] [[2,4] 5] [4 3]]
[[2,4] [2,4] [[2,4] 5] [4 3]]

[[5,7] [5,7] [[5,7] 8]  9] 
[[5,7] [5,7] [[5,7] 8]  9] 

[[4,6] [4,6] [[4,6] 7]  8] 
[[4,6] [4,6] [[4,6] 7]  8] 

[[[2,7] [2,7]] [[2,7] 6] [5 -][6 -]]
[[[2,7] [2,7]] [[2,7] 6] [5 -][4 -]]

[[[2,6] [2,6]] [[2,6] 5] [4 -][5 -]]
[[[2,6] [2,6]] [[2,6] 5] [4 -][3 -]]

[[[5,7] [5,7]] [[5,7] 6] [9 -][6 -]]
[[[5,7] [5,7]] [[5,7] 6] [8 -][6 -]]

[[[4,6] [4,6]] [[4,6] 5] [7 -][5 -]]
[[[4,6] [4,6]] [[4,6] 5] 4 - ]
>`).scale(key).sound("z_square").legato("0.4").gain(0.6)

arrange(
    [16, stack(kick, highhat, snare, bass, melody)],
    [8, stack(kick, highhat, snare, bridge_bass, bridge_melody)],
).postgain(0.3)
