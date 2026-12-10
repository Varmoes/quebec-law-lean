import QuebecLaw.HighwaySafety.VehicleMassAndExceptions

namespace QuebecLaw.HighwaySafety.VehicleMassAndExceptions

example : singleWheelAxleReductionKg 13 364 true true = 1000 := rfl

example : singleWheelAxleReductionKg 13 365 true true = 0 := rfl

example : publicSnowOrIceRemovalAxleLimitKg .french 6 true = some 18000 := rfl

example : publicSnowOrIceRemovalAxleLimitKg .english 6 true = none := rfl

example : typeBMassTierKg 1850 3100 4000 5000 = 59000 := rfl

example : typeBMassTierKg 1851 3100 4000 5000 = 53000 := rfl

example : transitionalScheduleIVLimitKg 20291231 13 14499 = some 48000 := rfl

example : transitionalScheduleIVLimitKg 20291231 13 15000 = some 50000 := rfl

example : transitionalScheduleIVLimitKg 20300101 13 15000 = none := rfl

example : transitionalE7LimitKg .french 20351231 20251231 2400 true = some 15500 := rfl

example : transitionalE7LimitKg .english 20351231 20251231 2400 true = some 15000 := rfl

example : transitionalE7LimitKg .french 20360101 20251231 2400 true = none := rfl

end QuebecLaw.HighwaySafety.VehicleMassAndExceptions
