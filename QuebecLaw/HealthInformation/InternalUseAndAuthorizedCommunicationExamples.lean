import QuebecLaw.HealthInformation.InternalUseAndAuthorizedCommunication

namespace QuebecLaw.HealthInformation.InternalUseAndAuthorizedCommunication

example : internalUsePermitted62 false .necessaryForCollectionPurpose = false := by decide
example : internalUsePermitted62 true (.compatible false) = false := by decide
example : fundraisingUsePermitted63_1 true true true true true = false := by decide
example : automatedDecisionDutiesSatisfied65 true true false false false = false := by decide
example : structuredFormatRequired66 true true true false = false := by decide
example : directResearchDisclosureRequired70 true true false = false := by decide
example : statutoryDisclosurePermitted72 true true false = false := by decide
example : emergencyDisclosurePermitted74 true true true true false true = false := by decide
example : mandateDisclosureConditions77 true true false true false false = false := by decide
example : mandateDisclosureConditions77 true true false true true false = true := by decide
example : requestSufficient81 true true true true true true false = false := by decide
example : foreignAssessmentRequired83 true true false false = false := by decide
example : nonBodyAgreementSufficient84 true true true false = false := by decide
example : revocationPermitted86 true false false true = true := by decide

end QuebecLaw.HealthInformation.InternalUseAndAuthorizedCommunication
