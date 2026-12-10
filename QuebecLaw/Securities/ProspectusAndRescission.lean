/-! Partial V-1.1 model of prospectus rules and rescission. -/
namespace QuebecLaw.Securities.ProspectusAndRescission

inductive ProspectusPreparer where
  | issuer | distributingPerson

def responsiblePreparer (firmUnderwriterDistribution : Bool) : ProspectusPreparer :=
  if firmUnderwriterDistribution then .issuer else .distributingPerson

def receiptConditionPermitted (undertakingOrOtherConditionImposedByAuthority : Prop) : Prop :=
  undertakingOrOtherConditionImposedByAuthority

inductive RefusalGround where
  | noncomplianceOrMisleadingOrMisrepresentation | unconscionableConsideration
  | insufficientResourcesForDistributionPurpose | insufficientOperatingResources
  | conductUnderminesIntegrity | preparerCertifierLacksCompetenceOrIntegrity
  | inadequateTrustArrangements | other

def RefusalGround.recognized : RefusalGround → Prop
  | .other => False
  | _ => True

inductive DistributionDocument where
  | prospectus (receiptIssued : Prop)
  | accompanyingDocument (filedAndMentionedInProspectus : Prop)
  | advertising (notProhibited faithfullyReflectsInformationWithoutDistortion : Prop)
  | other

def DistributionDocument.allowed : DistributionDocument → Prop
  | .prospectus received | .accompanyingDocument received => received
  | .advertising notProhibited faithful => notProhibited ∧ faithful
  | .other => False

def preliminaryReceiptRequired (preliminaryProspectusFiled : Prop) : Prop :=
  preliminaryProspectusFiled

inductive PreFinalAction where
  | forwardPreliminaryProspectus
  | advertise (notProhibited faithfullyReflectsPreliminaryInformationWithoutDistortion : Prop)
  | solicit (acceptedUndertaking : Prop)
  | other

def PreFinalAction.allowed : PreFinalAction → Prop
  | .forwardPreliminaryProspectus => True
  | .advertise notProhibited faithful => notProhibited ∧ faithful
  | .solicit acceptedUndertaking => ¬ acceptedUndertaking
  | .other => False

def additionalDistributionByAmendmentCompliant
    (amendmentFiledForThatPurpose regulatoryConditionsAndModalitiesMet : Prop) : Prop :=
  amendmentFiledForThatPurpose ∧ regulatoryConditionsAndModalitiesMet

def dealerDeliveryCompliant (prospectusAndAmendmentsSent : Prop)
    (workingDaysAfterSubscriptionOrPurchase : Nat) : Prop :=
  prospectusAndAmendmentsSent ∧ workingDaysAfterSubscriptionOrPurchase ≤ 2

inductive MailedDocument where
  | prospectusCopy | rescissionNotice | other

def MailedDocument.receiptPresumptionApplies : MailedDocument → Prop
  | .other => False
  | _ => True

/-- Section 11. Prospectus and prescribed application documents. Separate firm-underwriter responsibility rule. -/
def distributionProspectusCompliant
    (distributionPlanned prospectusPreparedByResponsiblePerson submittedForReceipt applicationIncludesPrescribedDocuments : Prop) : Prop :=
  distributionPlanned → prospectusPreparedByResponsiblePerson ∧ submittedForReceipt ∧ applicationIncludesPrescribedDocuments

/-- Section 12. Prospectus and receipt for distribution from Québec, with agreement or timely no-objection exception. -/
def outsideQuebecProspectusRequired
    (distributionFromQuebec toPersonsEstablishedOutsideQuebec authorityAgreed requiredInformationReceived noObjectionWithin15Days : Prop) : Prop :=
  distributionFromQuebec ∧ toPersonsEstablishedOutsideQuebec ∧ ¬ (authorityAgreed ∨ (requiredInformationReceived ∧ noObjectionWithin15Days))

/-- Section 12.1. Deemed receipt under Authority rule for a prescribed case. -/
def receiptDeemedIssued
    (validAuthorityRule prescribedCase applicableConditionsAndModalitiesMet : Prop) : Prop :=
  validAuthorityRule ∧ prescribedCase ∧ applicableConditionsAndModalitiesMet

/-- Section 13. Prescribed content and full, true and plain disclosure. -/
def prospectusDisclosureCompliant
    (prescribedInformationAndCertificates fullTrueAndPlainAllMaterialFacts : Prop) : Prop :=
  prescribedInformationAndCertificates ∧ fullTrueAndPlainAllMaterialFacts

/-- Section 14. Issue absent refusal cases or public-interest exception, subject to possible conditions. -/
def receiptMustIssue
    (section15Refusal regulatoryException contraryToPublicInterest : Prop) : Prop :=
  ¬ (section15Refusal ∨ regulatoryException ∨ contraryToPublicInterest)

/-- Section 15. Seven refusal grounds. -/
def receiptMustBeRefused
    (authorityConsidersRefusalNecessaryForGround : Prop) (ground : RefusalGround) : Prop :=
  authorityConsidersRefusalNecessaryForGround ∧ ground.recognized

/-- Section 16. Only receipted prospectus, referenced filed documents or conforming advertising documents. -/
def distributionDocumentAllowed
    (document : DistributionDocument) : Prop :=
  document.allowed

/-- Section 17. Final prospectus advertising cross-reference and public availability. -/
def finalProspectusAdReferenceCompliant
    (referenceAsPrescribed givesTermsOfPublicAvailability : Prop) : Prop :=
  referenceAsPrescribed ∧ givesTermsOfPublicAvailability

/-- Section 18. Simplified prospectus for eligible reporting issuer. -/
def simplifiedProspectusAllowed
    (reportingIssuer regulatoryConditionsMet : Prop) : Prop :=
  reportingIssuer ∧ regulatoryConditionsMet

/-- Section 18.1. Both required and self-specified incorporation by reference. -/
def simplifiedProspectusIncorporationCompliant
    (includesAllRegulationRequiredDocuments includesAllOwnTermsReferenceDocuments : Prop) : Prop :=
  includesAllRegulationRequiredDocuments ∧ includesAllOwnTermsReferenceDocuments

/-- Section 19. Apply prospectus regime with necessary modifications. -/
def adaptedProspectusRulesApply
    (simplifiedProspectus : Prop) : Prop :=
  simplifiedProspectus

/-- Section 20. Preliminary filing and permissible omissions, with receipt due on filing. -/
def preliminaryProspectusCompliant
    (filedBeforeFinal containsFinalInformationExceptPermittedOmissions : Prop) : Prop :=
  filedBeforeFinal ∧ containsFinalInformationExceptPermittedOmissions

/-- Section 21. During preliminary-only window, forwarding, compliant advertising and solicitation without commitments. -/
def preFinalActionAllowed
    (preliminaryReceiptObtained finalReceiptObtained : Prop) (action : PreFinalAction) : Prop :=
  preliminaryReceiptObtained ∧ ¬ finalReceiptObtained ∧ action.allowed

/-- Section 22. Preliminary prospectus advertising reference and availability. -/
def preliminaryAdReferenceCompliant
    (referenceAsPrescribed givesTermsOfPreliminaryPublicAvailability : Prop) : Prop :=
  referenceAsPrescribed ∧ givesTermsOfPreliminaryPublicAvailability

/-- Section 25. Regulatory conditions for amendments. Separate predicate covers additional distributions. -/
def prospectusAmendmentCompliant
    (regulatoryConditionsAndModalitiesMet : Prop) : Prop :=
  regulatoryConditionsAndModalitiesMet

/-- Section 29. Delivery duty, two working days and two exceptions. -/
def dealerDeliveryRequired
    (coveredSubscriptionOrPurchaseOrder dealerSolelyClientAgent noDirectOrIndirectIssuerOrVendorRemuneration specifiedExchangeOrATSMutualFundOrder : Prop) : Prop :=
  coveredSubscriptionOrPurchaseOrder ∧ ¬ (dealerSolelyClientAgent ∧ noDirectOrIndirectIssuerOrVendorRemuneration) ∧ ¬ specifiedExchangeOrATSMutualFundOrder

/-- Section 30. Two-day notice following disclosure, effective by operation of law upon receipt. -/
def unilateralRescissionEffective
    (subscriptionOrPurchaseFromDealerInDistribution coveredDisclosureReceived noticeSentToDealer noticeReceivedByDealer : Prop) (daysFromDisclosureReceiptToSending : Nat) : Prop :=
  subscriptionOrPurchaseFromDealerInDistribution ∧ coveredDisclosureReceived ∧ noticeSentToDealer ∧ daysFromDisclosureReceiptToSending ≤ 2 ∧ noticeReceivedByDealer

/-- Section 31. Exclusion for dealer purchaser or disposition during period. -/
def rescissionExcluded
    (subscriberOrPurchaserIsDealer disposedOfSecuritiesDuringRescissionPeriod : Prop) : Prop :=
  subscriberOrPurchaserIsDealer ∨ disposedOfSecuritiesDuringRescissionPeriod

/-- Section 32. Ordinary-course receipt presumption for prospectus copy or notice of rescission. -/
def ordinaryMailReceiptPresumed
    (sentByMail : Prop) (document : MailedDocument) : Prop :=
  sentByMail ∧ document.receiptPresumptionApplies

end QuebecLaw.Securities.ProspectusAndRescission
