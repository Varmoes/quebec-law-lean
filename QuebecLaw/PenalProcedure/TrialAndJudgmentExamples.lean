import QuebecLaw.PenalProcedure.TrialAndJudgment

namespace QuebecLaw.PenalProcedure.TrialAndJudgment

example : ¬ venueAuthorized True True True .otherDistrict := by
  unfold venueAuthorized
  decide

example : ¬ remoteDepositionAuthorized True True True True False := by
  unfold remoteDepositionAuthorized
  decide

example : ¬ expertReportStandsForTestimony True True False := by
  unfold expertReportStandsForTestimony
  decide

example : ¬ defaultPermittedWhenBothAbsent True True False := by
  unfold defaultPermittedWhenBothAbsent
  decide

example : ¬ admissibleUnderSpecialEvidenceRule .other True True := by
  unfold admissibleUnderSpecialEvidenceRule
  decide

example : counselAppearanceNoticeSatisfied False True := Or.inr trivial

example : dispositionsForAcceptedAlternatePlea = (.acquitted, .declaredGuilty) := rfl

example : identifyingPublicationProhibited True True False True True 17 := by
  unfold identifyingPublicationProhibited
  decide

example : ¬ identifyingPublicationProhibited True True False True False 17 := by
  unfold identifyingPublicationProhibited
  decide

example : hearingMediaActivityProhibited .imageRecording = true := rfl

example : ¬ adjournmentWithinDetentionRule True False False 9 := by
  unfold adjournmentWithinDetentionRule
  decide

example : adjournmentWithinDetentionRule True False False 8 := by
  unfold adjournmentWithinDetentionRule
  decide

example : ¬ earlierTrialResumptionAuthorized True True True 10 10 := by
  unfold earlierTrialResumptionAuthorized
  decide

example : ordinaryEvidenceOrder true true = [.prosecution, .defence, .rebuttal] := rfl
example : ordinaryEvidenceOrder false false = [.prosecution] := rfl

end QuebecLaw.PenalProcedure.TrialAndJudgment
