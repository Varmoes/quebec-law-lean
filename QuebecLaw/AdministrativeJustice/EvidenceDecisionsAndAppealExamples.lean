import QuebecLaw.AdministrativeJustice.EvidenceDecisionsAndAppeal

namespace QuebecLaw.AdministrativeJustice.EvidenceDecisionsAndAppeal

example : ¬ noticedGroundReliancePermitted False False := by
  unfold noticedGroundReliancePermitted
  decide

example : noticedGroundReliancePermitted True False := by
  unfold noticedGroundReliancePermitted
  decide

example : ¬ clericalCorrectionPermitted True False True False True := by
  unfold clericalCorrectionPermitted
  decide

example : ¬ decisionReviewGround True False False True False := by
  unfold decisionReviewGround
  decide

example : courtOfQuebecAppealAvailable False True True True := by
  unfold courtOfQuebecAppealAvailable
  decide

example : ¬ leaveFilingSatisfied 31 True True False False True False := by
  unfold leaveFilingSatisfied
  decide

example : leaveFilingSatisfied 31 True True False False True True := by
  unfold leaveFilingSatisfied
  decide

end QuebecLaw.AdministrativeJustice.EvidenceDecisionsAndAppeal
