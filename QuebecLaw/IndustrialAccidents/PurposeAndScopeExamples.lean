import QuebecLaw.IndustrialAccidents.PurposeAndScope

namespace QuebecLaw.IndustrialAccidents.PurposeAndScope

example : CompensationComponent.deathBenefits ∈ compensationComponents true := by decide
example : hasReturnToWorkRight true false = false := by decide
example : domesticWorkerHoursQualify 419 false = false := by decide
example : domesticWorkerHoursQualify 419 true = true := by decide
example : domesticWorkerHoursQualify 420 false = true := by decide
example : occupationalDisease true false true = true := by decide
example : consolidation true true = false := by decide
example : executiveExclusionDisplaced true false = false := by decide
example : mayProvideAlternativeWorkerTerms true false = false := by decide
example : useGeneralMinimumWageAndNormalWeek true false = true := by decide
example : coveredInQuebec true false = false := by decide
example : coveredOutsideQuebec true true false false = true := by decide
example : coveredOutsideQuebec true false true false = false := by decide
example : coveredOutsideQuebec true false true true = true := by decide
example : territorialAgreementControls false true = false := by decide
example : dwellingTreatedAsEstablishment false true = false := by decide

end QuebecLaw.IndustrialAccidents.PurposeAndScope
