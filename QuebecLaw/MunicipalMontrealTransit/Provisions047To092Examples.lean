import QuebecLaw.MunicipalMontrealTransit.Provisions047To092

namespace QuebecLaw.MunicipalMontrealTransit.Provisions047To092

example : ¬ boardCarrierCoverageSatisfied 20170601 True True := by
  simp [boardCarrierCoverageSatisfied, historicallyApplicable]
example : ¬ boardCarrierCoverageSatisfied 20160101 False True := by
  simp [boardCarrierCoverageSatisfied, historicallyApplicable]
example : early1984ExistingPermitRoute 19840331 True True True True := by
  simp [early1984ExistingPermitRoute, historicallyApplicable]
example : ¬ early1984ExistingPermitRoute 19840401 True True True True := by
  simp [early1984ExistingPermitRoute, historicallyApplicable]
example : boardAuthorizationDeemedAfterSilence 20160101 True True False 60 := by
  simp [boardAuthorizationDeemedAfterSilence, historicallyApplicable]
example : ¬ inspectorObstructionFineWithinRange 20160101 True 501 := by
  simp [inspectorObstructionFineWithinRange, historicallyApplicable]

end QuebecLaw.MunicipalMontrealTransit.Provisions047To092
