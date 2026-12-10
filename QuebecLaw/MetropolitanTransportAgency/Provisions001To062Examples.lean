import QuebecLaw.MetropolitanTransportAgency.Provisions001To062

namespace QuebecLaw.MetropolitanTransportAgency.Provisions001To062

example : agencyBoardComposition True 20160520 7 4 3 := by
  simp [agencyBoardComposition, historicalScope]

example : ¬ agencyBoardQuorum True 20170601 4 := by
  simp [agencyBoardQuorum, historicalScope]

example : ¬ agencyBoardQuorum False 20160520 4 := by
  simp [agencyBoardQuorum, historicalScope]

example : alienatedPropertyNoticeThreshold True 20160520 1000000 := by
  simp [alienatedPropertyNoticeThreshold, historicalScope]

example : grantedPropertyMinisterialAuthorizationRequired True 20160520 True 2500000 := by
  simp [grantedPropertyMinisterialAuthorizationRequired, historicalScope]

example : defaultMunicipalAssessmentBase True 20160520 2000 400 500 1100 := by
  simp [defaultMunicipalAssessmentBase, historicalScope]

example : ¬ municipalOppositionNoticeTimely True 20160520 16 := by
  simp [municipalOppositionNoticeTimely, historicalScope]

end QuebecLaw.MetropolitanTransportAgency.Provisions001To062
