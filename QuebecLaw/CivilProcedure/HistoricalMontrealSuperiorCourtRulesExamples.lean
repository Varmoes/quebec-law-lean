import QuebecLaw.CivilProcedure.HistoricalMontrealSuperiorCourtRules

namespace QuebecLaw.CivilProcedure.HistoricalMontrealSuperiorCourtRules

def archivedCase : HistoricalContext := ⟨20150101, True, True⟩

example : ordinaryPostponementMotionConsiderable archivedCase 30 True := by
  simp [ordinaryPostponementMotionConsiderable, HistoricalContext.applies, archivedCase]

example : ¬ ordinaryPostponementMotionConsiderable archivedCase 31 True := by
  simp [ordinaryPostponementMotionConsiderable, HistoricalContext.applies, archivedCase]

example : summaryRollApplicationTiming archivedCase True False 900 := by
  simp [summaryRollApplicationTiming, HistoricalContext.applies, archivedCase]

example : ¬ summaryRollApplicationTiming archivedCase True False 961 := by
  simp [summaryRollApplicationTiming, HistoricalContext.applies, archivedCase]

example : proceedingStruckForRepeatedAdjournments archivedCase 2 True := by
  simp [proceedingStruckForRepeatedAdjournments, HistoricalContext.applies, archivedCase]

example : ¬ proceedingStruckForRepeatedAdjournments archivedCase 2 False := by
  simp [proceedingStruckForRepeatedAdjournments]

example : ¬ modifiesPriorMontrealRules ⟨20160616, True, True⟩ := by
  simp [modifiesPriorMontrealRules, HistoricalContext.applies]

example : ¬ modifiesPriorMontrealRules ⟨20150101, True, False⟩ := by
  simp [modifiesPriorMontrealRules, HistoricalContext.applies]

example : ¬ exceptionalPostponementMotionConsiderable archivedCase False True True := by
  simp [exceptionalPostponementMotionConsiderable]

end QuebecLaw.CivilProcedure.HistoricalMontrealSuperiorCourtRules
