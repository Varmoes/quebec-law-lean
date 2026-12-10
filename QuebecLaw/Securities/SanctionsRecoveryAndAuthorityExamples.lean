import QuebecLaw.Securities.SanctionsRecoveryAndAuthority

namespace QuebecLaw.Securities.SanctionsRecoveryAndAuthority

example : reprimandAvailable273 true false = false := by decide
example : eachContraventionPenaltyWithinCap273_1 200000000 = true := by decide
example : eachContraventionPenaltyWithinCap273_1 200000001 = false := by decide
example : continuingContraventionCount273_1 3 = 3 := by decide
example : officeProhibitionAvailable273_3 true true false 6 = false := by decide
example : authorityPenaltyAvailable274_1 true true true = false := by decide
example : solidaryLiability275 true true true = false := by decide
example : recoveryCertificateAvailable275_3 true false true .noOrdinaryStageComplete =
    true := by decide
example : recoveryCertificateAvailable275_3 true false false (.tribunalConfirmation false true) =
    false := by decide
example : refundMayBeWithheld275_4 true true false = false := by decide
example : decisionEnforceable275_5 true false = false := by decide
example : officialActImmunity283 true true false = false := by decide
example : officeAddressPublicationSufficient293 true false = false := by decide

end QuebecLaw.Securities.SanctionsRecoveryAndAuthority
