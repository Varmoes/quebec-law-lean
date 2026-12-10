import QuebecLaw.MunicipalBribery.Provisions001To030

namespace QuebecLaw.MunicipalBribery.Provisions001To030

example : historicalMunicipalMisconductInquiryInitiationGate True 19871231 False True True 20 := by
  simp [historicalMunicipalMisconductInquiryInitiationGate, historicalMunicipalBriberyScope]

example : ¬ historicalMunicipalMisconductInquiryInitiationGate True 19880101 False True True 20 := by
  simp [historicalMunicipalMisconductInquiryInitiationGate, historicalMunicipalBriberyScope]

example : ¬ historicalMunicipalElectorPetitionSecurityAndAffidavitGate
    True 19800101 True True 4999 200 := by
  simp [historicalMunicipalElectorPetitionSecurityAndAffidavitGate]

example : ¬ historicalMunicipalInquiryAppealTimingGate True 19800101 True True 16 := by
  simp [historicalMunicipalInquiryAppealTimingGate]

end QuebecLaw.MunicipalBribery.Provisions001To030
