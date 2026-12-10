import QuebecLaw.HistoricalSharedServices.Provisions001To037

namespace QuebecLaw.HistoricalSharedServices.Provisions001To037

private def verified : HistoricalContext := ⟨fun _ => True⟩
private def unverified : HistoricalContext := ⟨fun _ => False⟩

example : ¬ publicBodyUnderAct verified True True True := by
  simp [publicBodyUnderAct]
example : mayObtainCentreService verified True True := by
  simp [mayObtainCentreService, verified]
example : ¬ interBodyServiceAgreementAuthorized verified True True False := by
  simp [interBodyServiceAgreementAuthorized]
example : transactionRequiresGovernmentAuthorization verified False False False False False True := by
  simp [transactionRequiresGovernmentAuthorization, verified]
example : boardCompositionComplies verified True True 11 6 1 := by
  simp [boardCompositionComplies, verified]
example : ¬ boardCompositionComplies verified True True 11 6 0 := by
  simp [boardCompositionComplies]
example : boardMeetingQuorumMet verified True 11 6 := by
  simp [boardMeetingQuorumMet, verified]
example : ¬ boardMeetingQuorumMet verified True 11 5 := by
  simp [boardMeetingQuorumMet]
example : ¬ boardMeetingNoticeWaived verified False True True := by
  simp [boardMeetingNoticeWaived]
example : ¬ signatureFacsimileHasForce verified True True False := by
  simp [signatureFacsimileHasForce]
example : ¬ centreHasLegalPersonality unverified := by
  simp [centreHasLegalPersonality, unverified]

end QuebecLaw.HistoricalSharedServices.Provisions001To037
