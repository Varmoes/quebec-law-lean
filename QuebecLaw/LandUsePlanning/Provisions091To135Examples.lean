import QuebecLaw.LandUsePlanning.Provisions091To135

open QuebecLaw.LandUsePlanning.Provisions091To135

example : ¬ publicMeetingPublicationTimely 14 True := by
  simp [publicMeetingPublicationTimely]

example : planAmendmentAdoptionTimely 20 18 20 := by
  unfold planAmendmentAdoptionTimely
  decide

example : ¬ metropolitanApprovalThresholdMet 4 6 True True False := by
  simp [metropolitanApprovalThresholdMet]

example : rcmMetropolitanEffectiveDate 20 21 15 false = 21 := rfl

example : rcmMetropolitanEffectiveDate 20 21 15 true = 15 := rfl

example : ¬ firstDraftMinisterOpinionTimely 121 false := by
  simp [firstDraftMinisterOpinionTimely]
