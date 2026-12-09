import QuebecLaw.Family.AccessToFiliationOrigins

namespace QuebecLaw.Family

example : originsRecordsConfidentialByDefault .publicBody true false = true := rfl
example : courtMayAllowOriginsRecordsConsultation .research true true false true = false := rfl
example : OriginsRequester.eligible (.personBornWithThirdPersonContribution 13 false) = false :=
  by decide
example : OriginsRequester.eligible (.personBornWithThirdPersonContribution 13 true) = true :=
  by decide
example : OriginsRequester.eligible (.descendantOfPersonBornWithThirdPersonContribution
    14 true false) = false := by decide

private def vetoFacts : OriginsDisclosureFacts where
  requester := .descendantOfPersonBornWithThirdPersonContribution 14 true true
  requestToDesignatedAuthority := true
  sourceAvailableAndApplicableRequirementsMet := true
  contributorDeceased := false
  contactStatus := .veto
  contactDisclosurePermittedUnderForeignSurrogacyRule := true

example : vetoFacts.disposition .contributorName = .discloseNameSubjectToContactTerms := rfl
example : vetoFacts.disposition .qualifyingDocumentCopy = .provideCopyWithContactDetailsRemoved :=
  rfl
example : vetoFacts.disposition .contactInformation = .unavailable := rfl
example : OriginsDisclosureFacts.disposition
    { vetoFacts with contactStatus := .unrestricted, contributorDeceased := true }
    .contactInformation = .unavailable := rfl
example : parentMustExplainThirdPersonContributionAndDisclosureRules true = true := rfl
example : authorityMustConfirmOriginsAndExplainDisclosureRules 14 true true false = false := rfl
example : authorityMustNotifyContributorOfFirstRequest true = true := rfl
example : originDisclosureCreatesContactVetoByLaw true true false true = true := rfl
example : contributorMustBeOfferedVetoChoice true true = true := rfl
example : contributorMayWithdrawVetoByNotification true false = false := rfl
example : disclosureConditionViolationEngagesLiabilityAndMayLeadToPunitiveDamages true true =
    true := rfl
example : foreignSurrogacyContactRulePermitsDisclosure true false .permitsWithoutConsent =
    true := rfl
example : foreignSurrogacyContactRulePermitsDisclosure true true .barsDisclosure = false := rfl
example : authorityMustOfferOriginsSupportAndRefer true false = false := rfl

end QuebecLaw.Family
