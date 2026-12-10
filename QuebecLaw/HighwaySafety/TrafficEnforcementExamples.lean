import QuebecLaw.HighwaySafety.TrafficEnforcement

namespace QuebecLaw.HighwaySafety.TrafficEnforcement

example : section509Fine true .driverSection443_1 = (600, 600) := rfl
example : section509Fine true .section474 = (90, 270) := rfl
example : section510Fine true .schoolBusOrMinibusDriverSection426 = (250, 750) := rfl
example : section510_1Fine (.paragraphFour .middle) = (175, 525) := rfl
example : section512_0_1Fine true true = (9000, 27000) := rfl
example : section513RegulatoryFine true .greatest = (700, 2100) := rfl
example : section513SpecialPermitWeightFine 1 = 600 := rfl
example : section513SpecialPermitWeightFine 3 = 800 := rfl
example : section513_1Fine false true = none := rfl
example : section516BaseFine 20 4 = some 70 := rfl
example : speedingFineRate 21 = 15 := rfl
example : speedingFineRate 45 = 20 := rfl
example : speedingFineRate 46 = 25 := rfl

example : ¬ excessiveSpeedCategory 95 60 := by
  unfold excessiveSpeedCategory
  decide

example : excessiveSpeedCategory 100 60 := by
  unfold excessiveSpeedCategory
  decide

example : section516_1Fine 100 2 = 200 := rfl
example : section516_1Fine 100 3 = 300 := rfl
example : inaccurateMassPenalty 2000 2000 = .full := rfl
example : inaccurateMassPenalty 1999 2000 = .reduced := rfl
example : section518Fine false true = (300, 600) := rfl
example : section518Fine true true = (600, 2000) := rfl

end QuebecLaw.HighwaySafety.TrafficEnforcement
