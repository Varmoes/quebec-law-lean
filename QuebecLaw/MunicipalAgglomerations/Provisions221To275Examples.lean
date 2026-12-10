import QuebecLaw.MunicipalAgglomerations.Provisions221To275

namespace QuebecLaw.MunicipalAgglomerations.Provisions221To275

example : ¬ AgglomerationDebtFinancingOverrideConsentGate True True False := by
  simp [AgglomerationDebtFinancingOverrideConsentGate]

example : ¬ MontrealListedOrdinaryFinancingSectionsExcluded 90 := by
  simp [MontrealListedOrdinaryFinancingSectionsExcluded]

example : agglomerationOrderCommencementDate 20260101 (some 20260131) = 20260131 := rfl

example : ¬ AgglomerationOrderLateAmendmentBarApplies True True := by
  simp [AgglomerationOrderLateAmendmentBarApplies]

end QuebecLaw.MunicipalAgglomerations.Provisions221To275
