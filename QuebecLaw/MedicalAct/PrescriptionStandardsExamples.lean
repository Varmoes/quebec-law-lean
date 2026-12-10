import QuebecLaw.MedicalAct.PrescriptionStandards

namespace QuebecLaw.MedicalAct.PrescriptionStandards

example : medicationValidityMonths none = 24 := rfl
example : medicationValidityMonths (some 18) = 18 := rfl
example : individualCore True True True False True True True := by simp [individualCore]
example : ¬ individualCore True True True False False True True := by simp [individualCore]
example : ¬ verbalIntermediary 2 True True := by simp [verbalIntermediary]
example : ¬ electronicTransmission True False := by simp [electronicTransmission]
example : collectiveReviewOnTime 36 := by simp [collectiveReviewOnTime]
example : ¬ collectiveReviewOnTime 37 := by simp [collectiveReviewOnTime]

end QuebecLaw.MedicalAct.PrescriptionStandards
