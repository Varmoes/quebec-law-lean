import QuebecLaw.WildlifeConservation.MauricieReserve

namespace QuebecLaw.WildlifeConservation.MauricieReserve

example : boundaryStart1 = (5167750, 653000) := rfl
example : isStopover2 .camping false false = false := rfl
example : isStopover2 .excursion false true = true := rfl
example : ¬ permitValid8 True True True False True True := by simp [permitValid8]
example : dutyExemption13 11 True False True := by simp [dutyExemption13]
example : ¬ dutyExemption13 14 False True True := by simp [dutyExemption13]
example : ¬ gearPossessionBarred11 True True False True False := by simp [gearPossessionBarred11]
example : motorboatBarred12 True True False 1000 := by simp [motorboatBarred12]
example : ¬ motorboatBarred12 True True False 999 := by simp [motorboatBarred12]
example : scheduleAPlanFile .french = "C-61.1R26_FR_001_001.pdf" := rfl
example : PermitFormGroup.fishingCensus ∈ scheduleBPermitGroups := by simp [scheduleBPermitGroups]

end QuebecLaw.WildlifeConservation.MauricieReserve
