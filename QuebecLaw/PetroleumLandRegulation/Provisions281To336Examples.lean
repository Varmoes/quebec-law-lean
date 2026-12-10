import QuebecLaw.PetroleumLandRegulation.Provisions281To336

namespace QuebecLaw.PetroleumLandRegulation.Provisions281To336

example : ¬ permanentClosureTimeReached ⟨True⟩ .low 19 False := by
  simp [permanentClosureTimeReached]

example : permanentClosureTimeReached ⟨True⟩ .moderate 10 False := by
  simp [permanentClosureTimeReached]

example : ¬ guaranteeFormComplies ⟨True⟩ .other True True := by
  simp [guaranteeFormComplies]

example : releaseAssessmentAndInspectionFees ⟨True⟩ 2 3201 := by
  simp [releaseAssessmentAndInspectionFees]

example : ¬ regulatoryOffence ⟨False⟩ True := by
  simp [regulatoryOffence]

end QuebecLaw.PetroleumLandRegulation.Provisions281To336
