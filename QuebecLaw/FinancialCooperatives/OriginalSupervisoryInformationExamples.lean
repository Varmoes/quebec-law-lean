import QuebecLaw.FinancialCooperatives.OriginalSupervisoryInformation

namespace QuebecLaw.FinancialCooperatives.OriginalSupervisoryInformation

example : classifiedConfidential1 true true (.cooperativeReportOrSelfAssessment true) =
    true := by decide
example : classifiedConfidential1 true false (.riskProfileRating true) = false := by decide
example : classifiedConfidential1 true true (.riskProfileRating false) = false := by decide
example : coveredProceeding564_2_2 true .attorneyGeneral = true := by decide
example : coveredProceeding564_2_2 true .other = false := by decide
example : cooperativeMayUseAsEvidence2 true true true false false = false := by decide
example : cooperativeMayUseAsEvidence2 true true true false true = true := by decide
example : originalVersionApplies 20200610 true = false := by decide
example : originalVersionApplies 20200611 true = true := by decide
example : originalVersionApplies 20200611 false = false := by decide

end QuebecLaw.FinancialCooperatives.OriginalSupervisoryInformation
