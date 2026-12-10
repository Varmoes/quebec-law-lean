import QuebecLaw.HighwaySafety.ImpoundmentAndRecovery

namespace QuebecLaw.HighwaySafety.ImpoundmentAndRecovery

example : refusalSuspensionDays true true = some 90 := rfl
example : refusalSuspensionDays false true = none := rfl

example : ¬ orientationSuspensionRequired False True True := by
  unfold orientationSuspensionRequired
  decide

example : ¬ roadsideImpoundAuthorized .section202_5_1 False True True := by
  unfold roadsideImpoundAuthorized suspensionBasisSupportsRoadsideImpound
  decide

example : roadsideImpoundExpensePayer true = .heavyVehicleOperator := rfl

example : ¬ societeReviewAvailable True 30 := by
  unfold societeReviewAvailable
  decide

example : reviewApplicationAttachmentsComplete True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ reviewEvidenceCanBeConsidered False .relevantMeetingRepresentationsOrInformation :=
  id

example : ¬ societeReviewDecisionTimely False 8 := by
  unfold societeReviewDecisionTimely
  decide

example : ¬ tribunalContestTimely 11 := by
  unfold tribunalContestTimely
  decide

example : article107StayAppliesToThisContest = false := rfl
example : reviewFeesMustBeReimbursed False True True := ⟨Or.inr trivial, trivial⟩
example : section202_7_1FineBounds = (200, 300) := rfl
example : section202_8FineBounds = (300, 600) := rfl

example : contravenesSection202_8 True False True := Or.inl trivial
example : section209_1ImpoundDays = 30 := rfl

example : ¬ sanctionedDriverSeizureAuthorized True False True := by
  unfold sanctionedDriverSeizureAuthorized
  decide

end QuebecLaw.HighwaySafety.ImpoundmentAndRecovery
