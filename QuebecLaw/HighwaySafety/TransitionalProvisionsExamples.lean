import QuebecLaw.HighwaySafety.TransitionalProvisions

namespace QuebecLaw.HighwaySafety.TransitionalProvisions

example : licenceConfiscationAuthorized True False True := ⟨trivial, Or.inr trivial⟩
example : officerObstructionFine true true = (600, 2000) := rfl
example : officerObstructionFine true false = (700, 2100) := rfl

example : confiscatedObjectMayBeReturned True True False True 90 := by
  unfold confiscatedObjectMayBeReturned
  decide

example : ¬ confiscatedObjectMayBeReturned True True False True 91 := by
  unfold confiscatedObjectMayBeReturned
  decide

example : ¬ transmittedInformationRetentionOffence True True False := by
  unfold transmittedInformationRetentionOffence
  decide

example : section645_4Fine false true = none := rfl
example : section646Fine false .highest = (350, 1050) := rfl
example : section646Fine true .highest = (700, 2100) := rfl
example : municipalTrafficFineRequired true (100, 200) = (175, 525) := rfl
example : noticeDeduction 18 4 = 72 := rfl
example : nextFiscalYearAdjustment 70 100 = .carryShortfall 30 := rfl
example : nextFiscalYearAdjustment 130 100 = .deductExcess 30 := rfl
example : nextFiscalYearAdjustment 100 100 = .noDifference := rfl

example : ¬ municipalAccidentAndOffenceReportConforms True True 91 := by
  unfold municipalAccidentAndOffenceReportConforms
  decide

end QuebecLaw.HighwaySafety.TransitionalProvisions
