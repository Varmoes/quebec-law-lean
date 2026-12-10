import QuebecLaw.QuebecPensionPlan.CroatiaSchedules

namespace QuebecLaw.QuebecPensionPlan.CroatiaSchedules

example : continuedHomeCoverageForPosting True True False 60 := by
  unfold continuedHomeCoverageForPosting
  decide

example : ¬ continuedHomeCoverageForPosting True True False 61 := by
  unfold continuedHomeCoverageForPosting
  decide

example : continuedHomeCoverageForPosting True True True 61 := by
  unfold continuedHomeCoverageForPosting
  decide

example : totalizedCoverageUnits True True True 20 12 4 28 := by
  unfold totalizedCoverageUnits
  decide

example : ¬ totalizedCoverageUnits True True True 20 12 4 32 := by
  unfold totalizedCoverageUnits
  decide

example : quebecRecognitionOfCroatianYear True True True True 90 := by
  unfold quebecRecognitionOfCroatianYear
  decide

example : ¬ quebecRecognitionOfCroatianYear True True True True 89 := by
  unfold quebecRecognitionOfCroatianYear
  decide

example : ¬ quebecRecognitionOfCroatianYear False True True True 90 := by
  unfold quebecRecognitionOfCroatianYear
  decide

example : travelStaffGoverningParty True .quebec .croatia .quebec (some .croatia) true := by
  unfold travelStaffGoverningParty
  decide

example : treatyEntryMonth True 11 12 := by
  unfold treatyEntryMonth
  decide

end QuebecLaw.QuebecPensionPlan.CroatiaSchedules
