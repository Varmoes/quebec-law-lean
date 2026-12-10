import QuebecLaw.LegalAid.HistoricalAdvocateTrialTariff

namespace QuebecLaw.LegalAid.HistoricalAdvocateTrialTariff

def archivedCase : HistoricalContext := ⟨20121001, True⟩

example : exclusiveCourtFeePayable archivedCase .exclusiveSuperiorCourt (.trial 2) 800 := by
  simp [exclusiveCourtFeePayable, HistoricalContext.applies, archivedCase,
    ExclusiveCourtService.amount]

example : ¬ juniorCounselFeePayable archivedCase True True 2 200 1 := by
  simp [juniorCounselFeePayable]

example : ¬ adjournmentAttendanceFeePayable archivedCase .exclusiveSuperiorCourt 3 0 75 := by
  simp [adjournmentAttendanceFeePayable]

example : otherIndictableFirstInstanceAmount .judgeAndJury 3 4 = 1565 := by decide
example : otherIndictableFirstInstanceAmount .judgeAlone 0 0 = 550 := by decide

example : summaryOrAbsoluteFirstInstanceFeePayable archivedCase .summary True 3 545 := by
  simp [summaryOrAbsoluteFirstInstanceFeePayable, summaryOrAbsoluteSubdivisionApplies,
    HistoricalContext.applies, archivedCase]

example : ¬ caseStatedFeePayable ⟨20130327, True⟩ True .appealHearing 430 := by
  simp [caseStatedFeePayable, appealSubdivisionApplies, HistoricalContext.applies]

end QuebecLaw.LegalAid.HistoricalAdvocateTrialTariff
