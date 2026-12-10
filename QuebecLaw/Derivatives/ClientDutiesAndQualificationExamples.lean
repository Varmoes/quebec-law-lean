import QuebecLaw.Derivatives.ClientDutiesAndQualification

namespace QuebecLaw.Derivatives.ClientDutiesAndQualification

example : riskDisclosureExempt70 true true = true := by decide
example : riskDisclosureExempt70 false true = false := by decide
example : firstTradeDisclosureSufficient70 .french true true false false = false := by decide
example : firstTradeDisclosureSufficient70 .english true true false false = true := by decide
example : equivalenceRoute87 .french true false true false = true := by decide
example : equivalenceRoute87 .english true false true false = false := by decide
example : complaintPolicySummarySufficient75 true true true false false true = true := by decide
example : complaintNoticeSufficient76 11 true true true = false := by decide
example : conciliationConditions77_1 61 true false = false := by decide
example : registrationChangePermitted78 true false true = true := by decide
example : authorityRevocationAvailable81_1 true false true = false := by decide
example : qualificationRequired82 true true true = false := by decide
example : marketingAuthorized83 false true true = false := by decide
example : marketingAuthorized83 false true false = true := by decide
example : cessationNoticeSufficient84 true 29 = false := by decide
example : cessationNoticeSufficient84 true 30 = true := by decide
example : filingRefusalAvailable88 true true true = false := by decide

end QuebecLaw.Derivatives.ClientDutiesAndQualification
