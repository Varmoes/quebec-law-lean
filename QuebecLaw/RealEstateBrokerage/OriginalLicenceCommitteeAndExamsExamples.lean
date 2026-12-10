import QuebecLaw.RealEstateBrokerage.OriginalLicenceCommitteeAndExams

namespace QuebecLaw.RealEstateBrokerage.OriginalLicenceCommitteeAndExams

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

example : LicensingDivisionCompositionSatisfied True 20100501 True True 3 := by
  simp [LicensingDivisionCompositionSatisfied, OriginalVersionApplies]

example : ¬ LicensingDivisionCompositionSatisfied True 20100501 True True 4 := by
  simp [LicensingDivisionCompositionSatisfied]

example : ¬ LicensingDecisionFormalitiesSatisfied True 20100501 True True True True False := by
  simp [LicensingDecisionFormalitiesSatisfied]

example : AgencyExecutiveQualificationSatisfied True 20100501 True True False True True := by
  simp [AgencyExecutiveQualificationSatisfied, OriginalVersionApplies]

end QuebecLaw.RealEstateBrokerage.OriginalLicenceCommitteeAndExams
