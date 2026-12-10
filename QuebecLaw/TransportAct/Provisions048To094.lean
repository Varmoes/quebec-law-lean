namespace QuebecLaw.TransportAct.Provisions048To094

/-- T-12, s. 21. -/
def commissionMemberConflictForfeitureApplies
    (conflictingDirectOrIndirectInterest obtainedByGiftOrSuccession promptlyDivested : Prop) : Prop :=
  conflictingDirectOrIndirectInterest ∧ ¬ (obtainedByGiftOrSuccession ∧ promptlyDivested)

/-- T-12, s. 22. -/
def commissionDecisionFormalitiesSatisfied (prompt written reasoned filedInRecords : Prop) : Prop :=
  prompt ∧ written ∧ reasoned ∧ filedInRecords

/-- T-12, s. 23. -/
def commissionDecisionEffectiveDay (signingDay : Nat) (specifiedLaterDay : Option Nat) : Nat :=
  specifiedLaterDay.elim signingDay (max signingDay)

/-- T-12, s. 24. -/
def commissionMinutesAuthentic (approved certifiedByAuthorizedPerson : Prop) : Prop :=
  approved ∧ certifiedByAuthorizedPerson

/-- T-12, s. 24.1. -/
def commissionActSigningGate (signedByPresident signedByPermittedMemberOrOfficer : Prop) : Prop :=
  signedByPresident ∨ signedByPermittedMemberOrOfficer

/-- T-12, s. 25. -/
def commissionPresidentFormOfficial
    (noFormPrescribedByRegulation presidentPrescribedForm gazettePublished : Prop) : Prop :=
  noFormPrescribedByRegulation ∧ presidentPrescribedForm ∧ gazettePublished

/-- T-12, s. 26. -/
def commissionPersonnelGoodFaithImmunity
    (commissionMemberOfficerOrEmployee officialActInFunctions goodFaith : Prop) : Prop :=
  commissionMemberOfficerOrEmployee ∧ officialActInFunctions ∧ goodFaith

/-- T-12, s. 27. -/
def commissionReviewOrInjunctionBarApplies
    (coveredProceedingAgainstCommissionOrMember questionOfJurisdiction : Prop) : Prop :=
  coveredProceedingAgainstCommissionOrMember ∧ ¬ questionOfJurisdiction

/-- T-12, s. 28. -/
def commissionDutiesAndCostsRevenueDepositRequired (sumDerivedFromDutiesOrCosts : Prop) : Prop :=
  sumDerivedFromDutiesOrCosts

/-- T-12, s. 29. -/
def commissionAnnualReportTablingDeadlineSatisfied
    (assemblyInSessionOnReceipt : Bool) (daysAfterReceiptOrNextOpening : Nat) : Prop :=
  daysAfterReceiptOrNextOpening ≤ (if assemblyInSessionOnReceipt then 30 else 10)

/-- T-12, s. 30. -/
def commissionBooksAuditDutySatisfied (auditorGeneralAuditsCommissionBooksAndAccounts : Prop) : Prop :=
  auditorGeneralAuditsCommissionBooksAndAccounts

/-- T-12, s. 31. -/
def commissionSubjectMatterJurisdiction
    (governedBySectionFiveRegulation governedBySection89Ordinance : Prop) : Prop :=
  governedBySectionFiveRegulation ∨ governedBySection89Ordinance

/-- T-12, s. 32. -/
def commissionPermittingPowerWithinScope (listedPermitPower regulationAllows : Prop) : Prop :=
  listedPermitPower ∧ regulationAllows

/-- T-12, s. 32.1. -/
def commissionPermitRefusalRequired
    (unableToProveConditionsOrStandards reasonableGroundsUnderSection5point1 : Prop) : Prop :=
  unableToProveConditionsOrStandards ∨ reasonableGroundsUnderSection5point1

/-- T-12, s. 33. -/
def commissionTerritorialDivisionAuthority (withinApplicableRegulations : Prop) : Prop :=
  withinApplicableRegulations

/-- T-12, s. 34. -/
def commissionPermitRightsClassificationInitiative
    (actsOnOwnInitiative interestedPersonRequests : Prop) : Prop :=
  actsOnOwnInitiative ∨ interestedPersonRequests

/-- T-12, s. 34.1. -/
def commissionManagementPrincipleAuthority (withinProceduralAndInternalRules : Prop) : Prop :=
  withinProceduralAndInternalRules

/-- T-12, s. 35. -/
def dangerousCarrierOrderProceduralGate
    (informedOfPublicHealthOrSafetyDanger requiredWrittenNotice receivedInvestigatorObservations subjectToHeavyVehicleAct : Prop) (daysAllowedForCarrierObservations : Nat) : Prop :=
  informedOfPublicHealthOrSafetyDanger ∧
    ¬ subjectToHeavyVehicleAct ∧ requiredWrittenNotice ∧ receivedInvestigatorObservations ∧ 10 ≤ daysAllowedForCarrierObservations

/-- T-12, s. 35.1. -/
def commissionTransportInformationCollectionDuty
    (transportInformationPrescribedByRegulation : Prop) : Prop :=
  transportInformationPrescribedByRegulation

/-- T-12, s. 35.2. -/
def commissionMediationReferralGate
    (expedient circumstancesPermit disputeWithinCommissionMandate partiesConsent bothPaidFees : Prop) : Prop :=
  expedient ∧ circumstancesPermit ∧ disputeWithinCommissionMandate ∧ partiesConsent ∧ bothPaidFees

/-- T-12, s. 35.3. -/
def mediationStatementsExcludedWithoutPartyConsent
    (saidOrWrittenInMediation coveredForum partiesConsent : Prop) : Prop :=
  saidOrWrittenInMediation ∧ coveredForum ∧ ¬ partiesConsent

/-- T-12, s. 35.4. -/
def mediatedAgreementEnforceableAsDecision
    (validSignedDocument mediatorIsCommissionMember commissionHomologated : Prop) : Prop :=
  validSignedDocument ∧ (mediatorIsCommissionMember ∨ commissionHomologated)

/-- T-12, s. 35.5. -/
def mediatorSubmissionSatisfied
    (agreementReached agreementSentToCommission reportSentToCommission : Prop) : Prop :=
  (agreementReached → agreementSentToCommission) ∧ (¬ agreementReached → reportSentToCommission)

/-- T-12, s. 35.6. -/
def commissionMediatorOfficialActImmunity (officialActInFunctions goodFaith : Prop) : Prop :=
  officialActInFunctions ∧ goodFaith

/-- T-12, s. 36. -/
def remuneratedTransportPermitRequired
    (paidTransportService publicBodyWithinConstitutingAct heavyVehicleExceptionApplies : Prop) : Prop :=
  paidTransportService ∧ ¬ publicBodyWithinConstitutingAct ∧ ¬ heavyVehicleExceptionApplies

/-- T-12, s. 36.1. -/
def governmentTransportBrokeragePermitRequired
    (brokerageUnderGovernmentContract regulatoryException noLicensedServiceAtRelevantPlace : Prop) : Prop :=
  brokerageUnderGovernmentContract ∧ ¬ regulatoryException ∧ ¬ noLicensedServiceAtRelevantPlace

/-- T-12, s. 36.3. -/
def brokeragePermitZoneSatisfied
    (zoneEstablishedByCommission withinRegionDefinedByRegulation : Prop) : Prop :=
  zoneEstablishedByCommission ∧ withinRegionDefinedByRegulation

/-- T-12, s. 37. -/
def ordinaryPermitTermAndExpirySatisfied (years : Nat) (expiresLastDayOfMarch : Prop) : Prop :=
  years ≤ 1 ∧ expiresLastDayOfMarch

/-- T-12, s. 37.1. -/
def permitDeemedRenewedForYear
    (regulationDoesNotProvideOtherwise feesPaidBeforeExpiry registrationMarkerNumberGivenBeforeExpiry : Prop) : Prop :=
  regulationDoesNotProvideOtherwise ∧
    feesPaidBeforeExpiry ∧ registrationMarkerNumberGivenBeforeExpiry

/-- T-12, s. 37.1.1. -/
def legacyBusPermitReinstatementApplicationTimely
    (eligibleLegacyOrReplacementPermit : Prop) (monthsAfterExpiry : Nat) : Prop :=
  eligibleLegacyOrReplacementPermit ∧ monthsAfterExpiry ≤ 12

/-- T-12, s. 37.2. -/
def deemedRenewalAlterationNoticeSatisfied
    (applicablePriorWrittenNotice : Prop) (daysForObservations : Nat) : Prop :=
  applicablePriorWrittenNotice ∧ 10 ≤ daysForObservations

/-- T-12, s. 37.3. -/
def ordinaryRenewalApplicationKeepsPermitInForce
    (renewableOutside37point1 filedBeforeExpiry decisionNotYetEnforceable : Prop) : Prop :=
  renewableOutside37point1 ∧ filedBeforeExpiry ∧ decisionNotYetEnforceable

/-- T-12, s. 38. -/
def temporaryTransportPermitDurationSatisfied (days : Nat) : Prop :=
  days ≤ 45

/-- T-12, s. 38.1. -/
def commissionMaySetPermittedServiceSuspensionPeriods (issuesPermit : Prop) : Prop :=
  issuesPermit

/-- T-12, s. 38.2. -/
def experimentalPermitPurposeAndAuthoritySatisfied
    (authorizedByGovernmentRegulation testingPurposeWithinStatute : Prop) : Prop :=
  authorizedByGovernmentRegulation ∧ testingPurposeWithinStatute

/-- T-12, s. 39.1. -/
def brokeragePermitCompanyGate
    (nonProfitLegalPerson cooperative registeredBulkTruckOperators regulatoryIssuanceAndRepresentativenessSatisfied quebecEstablishmentCompliant lawfulAgreementException : Prop) : Prop :=
  (nonProfitLegalPerson ∨ cooperative) ∧
    registeredBulkTruckOperators ∧ regulatoryIssuanceAndRepresentativenessSatisfied ∧ (quebecEstablishmentCompliant ∨ lawfulAgreementException)

/-- T-12, s. 40. -/
def carrierPermitDisciplineGroundFromUnauthorizedServiceChange
    (carrierDiscontinuesLimitsOrExtendsService priorCommissionAuthorization : Prop) : Prop :=
  carrierDiscontinuesLimitsOrExtendsService ∧ ¬ priorCommissionAuthorization

/-- T-12, s. 40.1. -/
def carrierPermitActionNoticeSatisfied
    (requiredWrittenNotice : Prop) (daysAllowedForObservations : Nat) : Prop :=
  requiredWrittenNotice ∧ 10 ≤ daysAllowedForObservations

/-- T-12, s. 40.2. -/
def commissionAuthorizationRequiredToReturnOrReissueRegistration
    (coveredSection40Order returnOrReissueToFormerHolder : Prop) : Prop :=
  coveredSection40Order ∧ returnOrReissueToFormerHolder

/-- T-12, s. 40.3. -/
def busPermitNonserviceRevocationRequired
    (busPermit authorizedServiceNotProvided demonstratedCauseNotAttributable : Prop) (daysWithoutService : Nat) : Prop :=
  busPermit ∧
    authorizedServiceNotProvided ∧ ¬ demonstratedCauseNotAttributable ∧ 30 ≤ daysWithoutService

/-- T-12, s. 41. -/
def carrierSystemTransferAlsoTransfersPermit
    (underlyingOwnershipOrControlTransferred assignorOrTransfereeApplies commissionGrantsTransfer : Prop) : Prop :=
  underlyingOwnershipOrControlTransferred ∧ assignorOrTransfereeApplies ∧ commissionGrantsTransfer

/-- T-12, s. 42. -/
def transportServicePermitPerformanceSatisfied
    (providesAuthorizedServices prescribedConditionsAndMeansSatisfied : Prop) : Prop :=
  providesAuthorizedServices ∧ prescribedConditionsAndMeansSatisfied

/-- T-12, s. 42.1. -/
def brokerMayClaimPaymentOnBehalfOfSubscribers
    (brokeragePermitHolder actsInRepresentedSubscribersNames qualifyingTransportServices : Prop) : Prop :=
  brokeragePermitHolder ∧ actsInRepresentedSubscribersNames ∧ qualifyingTransportServices

/-- T-12, s. 42.2. -/
def brokerMayMakeCommissionRepresentations
    (holdsBrokeragePermit concernWithinStatutoryList : Prop) : Prop :=
  holdsBrokeragePermit ∧ concernWithinStatutoryList

/-- T-12, s. 43. -/
def permitServiceChangeRequiresPriorApproval
    (discontinuesReducesExtendsOrChangesConditions : Prop) : Prop :=
  discontinuesReducesExtendsOrChangesConditions

end QuebecLaw.TransportAct.Provisions048To094
