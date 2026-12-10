import QuebecLaw.DepositProtection.OriginalSupervisoryInformation

namespace QuebecLaw.DepositProtection.OriginalSupervisoryInformation

example : classifiedConfidential1 true true (.riskProfileRating true) = true := by decide
example : classifiedConfidential1 true true (.riskProfileRating false) = false := by decide
example : classifiedConfidential1 true false (.institutionReportOrSelfAssessment true) =
    false := by decide
example : proceedingWithin32_12_2 .authority .businessCorporationsAct false = false := by decide
example : proceedingWithin32_12_2 .minister .businessCorporationsAct true = true := by decide
example : proceedingWithin32_12_2 .other .administrationOrEnforcementOfDepositInstitutionsAct true =
    false := by decide
example : institutionMayUseAsEvidence2 true true true false true = true := by decide
example : institutionMayUseAsEvidence2 true true true false false = false := by decide
example : originalVersionApplies 20200610 true = false := by decide
example : originalVersionApplies 20200611 true = true := by decide
example : originalVersionApplies 20200611 false = false := by decide

end QuebecLaw.DepositProtection.OriginalSupervisoryInformation
