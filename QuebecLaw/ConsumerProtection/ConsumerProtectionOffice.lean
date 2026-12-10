namespace QuebecLaw.ConsumerProtection.ConsumerProtectionOffice

def bylawEffective304 (internalBylaw governmentApproved
    effectivePublicationOrSpecifiedDateReached : Bool) : Bool :=
  internalBylaw && governmentApproved && effectivePublicationOrSpecifiedDateReached

inductive InquiryMeasure where
  | commissionerPowerOtherThanImprisonment
  | orderImprisonment

def inquiryPower305 (supervisedMatter : Bool) (measure : InquiryMeasure) : Bool :=
  match measure with
  | .commissionerPowerOtherThanImprisonment => supervisedMatter
  | .orderImprisonment => false

def delegateImmunity305 (supervisedMatter authorizedGenerallyOrSpecifically : Bool) : Bool :=
  supervisedMatter && authorizedGenerallyOrSpecifically

def delegateCertificateRequired305 (authorizedInvestigator requested : Bool) : Bool :=
  authorizedInvestigator && requested

def inspectionEntry306 (presidentPerformingDuties coveredEstablishment reasonableTime : Bool) :
    Bool :=
  presidentPerformingDuties && coveredEstablishment && reasonableTime

def inspectionIdentificationRequired306 (presidentInspecting requested : Bool) : Bool :=
  presidentInspecting && requested

def informationDemand306_1 (investigationOrInspection relevantToSupervisedAdministration :
    Bool) : Bool :=
  investigationOrInspection && relevantToSupervisedAdministration

def copyOriginalProbativeValue306_1 (examinedOrProduced
    presidentCertifiedAsCopyOfOriginal : Bool) : Bool :=
  examinedOrProduced && presidentCertifiedAsCopyOfOriginal

def merchantReportDemand306_2 (merchant activitiesOrReserveOrTrustAccounts : Bool) : Bool :=
  merchant && activitiesOrReserveOrTrustAccounts

def prohibitedInterference307 (presidentOrAuthorizedPerson performingDuties hinders
    misleadsByConcealmentOrMisrepresentation refusesInformationOrDocument entitledToObtain :
    Bool) : Bool :=
  presidentOrAuthorizedPerson && performingDuties &&
    (hinders || misleadsByConcealmentOrMisrepresentation ||
      (refusesInformationOrDocument && entitledToObtain))

def exemptionMayBeGranted308 (merchant prescribedSecurityDelivered : Bool) : Bool :=
  merchant && prescribedSecurityDelivered

def exemptionMayBeRefusedOnSpecifiedGround308 (adaptedGround325_326_327 : Bool) : Bool :=
  adaptedGround325_326_327

def trustInjunctionApplication310 (fundsSubjectToTrust reasonToBelievePossibleMisappropriation
    depositControlOrCustodyInQuebec : Bool) : Bool :=
  fundsSubjectToTrust && reasonToBelievePossibleMisappropriation && depositControlOrCustodyInQuebec

inductive AdvertisingActor where
  | merchant
  | manufacturer
  | advertiser
  | other

private def coveredAdvertisingActor : AdvertisingActor → Bool
  | .other => false
  | _ => true

def advertisingContentDemand311 (actor : AdvertisingActor) (usesAdvertising : Bool) : Bool :=
  coveredAdvertisingActor actor && usesAdvertising

def advertisingTruthDemand312 (actor : AdvertisingActor) : Bool :=
  coveredAdvertisingActor actor

def creditRatesInformation313 (merchantMakesCoveredCreditContracts
    concernsConsumerCreditRatesOrCriteria : Bool) : Bool :=
  merchantMakesCoveredCreditContracts && concernsConsumerCreditRatesOrCriteria

def undertakingMayBeAccepted314 (voluntary governingMerchantConsumerRelations
    presidentBelievesSupervisedBreach promisesComplianceWithThatLaw : Bool) : Bool :=
  voluntary &&
    (governingMerchantConsumerRelations ||
      (presidentBelievesSupervisedBreach && promisesComplianceWithThatLaw))

inductive IllustratedUndertakingTerm315 where
  | publicationOrDistribution
  | consumerCompensation
  | investigationAndOtherCosts
  | securityForConsumerIndemnification
  deriving DecidableEq

def illustratedTerms315 : List IllustratedUndertakingTerm315 :=
  [.publicationOrDistribution, .consumerCompensation, .investigationAndOtherCosts,
    .securityForConsumerIndemnification]

def undertakingExtension315_1 (governmentOrder undertakingUnder314
    allMerchantsInSameSector territoryAllOrPartOfQuebec : Bool) : Bool :=
  governmentOrder && undertakingUnder314 && allMerchantsInSameSector &&
    territoryAllOrPartOfQuebec

inductive InjunctionSubject316 where
  | prohibitedTitleIIPractice
  | merchantProhibitedContractTerm
  | merchantNoncomplianceWith19_1
  | merchantUnpermittedActivity

inductive InjunctionApplicant316 where
  | president
  | consumerAdvocacyBody (incorporatedAtLeastOneYear : Bool)
  | other

def applicantStanding316 : InjunctionApplicant316 → Bool
  | .president => true
  | .consumerAdvocacyBody incorporatedAtLeastOneYear => incorporatedAtLeastOneYear
  | .other => false

def courtMayDecide316 (_ : InjunctionSubject316) (applicant : InjunctionApplicant316)
    (attachedNoticeNotifiedToPresident : Bool) : Bool :=
  match applicant with
  | .president => true
  | .consumerAdvocacyBody incorporatedAtLeastOneYear =>
    incorporatedAtLeastOneYear && attachedNoticeNotifiedToPresident
  | .other => false

def contemptApplication316 (applicant : InjunctionApplicant316)
    (grantedUnder316 injunctionDisobeyed : Bool) : Bool :=
  applicantStanding316 applicant && grantedUnder316 && injunctionDisobeyed

inductive AdditionalCourtOrder317 where
  | reimburseInvestigationCosts
  | publishAndDistributeJudgmentAndCorrections

def additionalCourtOrder317 (_ : AdditionalCourtOrder317) (permanentInjunctionGranted : Bool) :
    Bool :=
  permanentInjunctionGranted

def interventionOfRight318 (proceedingRelatesToSupervisedLaw beforeJudgment : Bool) : Bool :=
  proceedingRelatesToSupervisedLaw && beforeJudgment

inductive PresidentialOrder318_1 where
  | ceaseProhibitedPractice (personEngages : Bool)
  | ceaseAllowingProhibitedPractice (personAllows : Bool)
  | preserveEvidenceAsPotentialSubject (personIsOrCouldBeSubject evidenceOfBreachOrOffence : Bool)
  | preserveEvidenceOfPotentialSubject (otherIsOrCouldBeSubject evidenceOfOthersBreachOrOffence : Bool)
  | destroyRelatedElement (elementRelatedToBreachOrOffence : Bool)
  | amendOrRevoke (orderIssuedUnderFirstParagraph : Bool)

def orderAuthorized318_1 (titleII : Bool) : PresidentialOrder318_1 → Bool
  | .ceaseProhibitedPractice engages => titleII && engages
  | .ceaseAllowingProhibitedPractice allows => titleII && allows
  | .preserveEvidenceAsPotentialSubject subject evidence => titleII && subject && evidence
  | .preserveEvidenceOfPotentialSubject subject evidence => titleII && subject && evidence
  | .destroyRelatedElement related => titleII && related
  | .amendOrRevoke issued => issued

end QuebecLaw.ConsumerProtection.ConsumerProtectionOffice
