import QuebecLaw.PrivateSectorPrivacy.IndividualInformationRequests

namespace QuebecLaw.PrivateSectorPrivacy.IndividualInformationRequests

example : structuredReleaseRequired27 true true true true false true = false := by decide
private def unlawful : DisseminationFacts := ⟨true, true, true, false, false, false⟩
example : mayRequireDisseminationRemedy28_1 .deindex unlawful = true := by decide
example : mayRequireDisseminationRemedy28_1 .reindex unlawful = false := by decide
example : formalRequestEligible30 .personConcerned false true true = false := by decide
example : causeOfDeathDisclosureRequired31 true true true true = false := by decide
example : hereditaryConditionDisclosureRequired31 true true = true := by decide
example : responseSufficient32 30 true true = true := by decide
example : responseSufficient32 31 true true = false := by decide
example : feeConditions33 true true true false = false := by decide
example : otherEnterpriseMayRefuse37 true true true true false = false := by decide
example : directDemandRestricted38 13 true true = false := by decide
example : directDemandRestricted38 14 true false = false := by decide
example : mustRefuseDisclosure40 true true true true false true = false := by decide
example : mustRefuseDisclosure41 .french true true false true false = true := by decide
example : mustRefuseDisclosure41 .english true true false true false = false := by decide

end QuebecLaw.PrivateSectorPrivacy.IndividualInformationRequests
