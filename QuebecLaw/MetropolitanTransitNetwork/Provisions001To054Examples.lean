import QuebecLaw.MetropolitanTransitNetwork.Provisions001To054

namespace QuebecLaw.MetropolitanTransitNetwork.Provisions001To054

example : withinNetworkTerritory False True False := by simp [withinNetworkTerritory]

example : ¬ ministerAuthorizationRequiredToAlienate True 2500000 := by
  simp [ministerAuthorizationRequiredToAlienate]

example : ministerAuthorizationRequiredToAlienate True 2500001 := by
  simp [ministerAuthorizationRequiredToAlienate]

example : ¬ constructionAuthorizationContributionGate True true := by
  simp [constructionAuthorizationContributionGate]

example : ¬ publicCallMayBeWaived True True True False := by
  simp [publicCallMayBeWaived]

example : capitalProgramAmendmentSubmissionDeadline 30 := by
  simp [capitalProgramAmendmentSubmissionDeadline]

example : ¬ boardSizeAndIndependence 15 6 := by simp [boardSizeAndIndependence]
example : boardSizeAndIndependence 15 7 := by simp [boardSizeAndIndependence]

example : ¬ boardAppointmentTermAndRenewalGate false 5 2 := by
  simp [boardAppointmentTermAndRenewalGate]

example : boardQuorum True 8 15 := by simp [boardQuorum]
example : ¬ boardQuorum False 8 15 := by simp [boardQuorum]

end QuebecLaw.MetropolitanTransitNetwork.Provisions001To054
