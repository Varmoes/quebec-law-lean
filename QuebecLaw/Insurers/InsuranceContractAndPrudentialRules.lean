namespace QuebecLaw.Insurers.InsuranceContractAndPrudentialRules

def divisionApplies61 (maritimeInsurance suretyship : Bool) : Bool :=
  !maritimeInsurance && !suretyship

def informationDutyTriggered62 (authorizedInsurer dealsWithoutRegisteredIntermediary
    groupPersonsInsuranceWithUnassistedEnrollment : Bool) : Bool :=
  authorizedInsurer && (dealsWithoutRegisteredIntermediary || groupPersonsInsuranceWithUnassistedEnrollment)

def informationSufficient62 (timelyForDecisionAndPerformance coverageAndExclusions
    civilCodeLossReportingAndPaymentDeadlines complaintInformationAndDeadline : Bool) : Bool :=
  timelyForDecisionAndPerformance && coverageAndExclusions &&
    civilCodeLossReportingAndPaymentDeadlines && complaintInformationAndDeadline

def temporaryCoverageRequired63 (authorizedInsurer individualPersonsInsuranceProposal
    completedWithoutRepresentativeInteraction : Bool) : Bool :=
  authorizedInsurer && individualPersonsInsuranceProposal && completedWithoutRepresentativeInteraction

def temporaryCoveragePeriodContinues63 (finalContractMade partyInformedOtherDeclined : Bool) :
    Bool :=
  !finalContractMade && !partyInformedOtherDeclined

def temporaryCancellationAvailable63 (informationRequestedForFinalContract
    thirtyDayPeriodExpired timelyReply : Bool) : Bool :=
  informationRequestedForFinalContract && thirtyDayPeriodExpired && !timelyReply

structure CancellationFacts64 where
  noRepresentativeInteractionAtConsentOrEnrollment : Bool
  receivedApplicablePolicyOrCertificate : Bool
  expiredAtRelevantTime : Bool
  coveredTravelStarted : Bool
  expiresWithinTenDaysAfterConsentOrEnrollment : Bool

def cancellationAvailable64 (f : CancellationFacts64) (daysFromReceipt : Nat) : Bool :=
  f.noRepresentativeInteractionAtConsentOrEnrollment && f.receivedApplicablePolicyOrCertificate &&
    daysFromReceipt <= 10 && !f.expiredAtRelevantTime && !f.coveredTravelStarted &&
    !f.expiresWithinTenDaysAfterConsentOrEnrollment

def cancellationBarred64_1 (cancellationLeavesClientOrInsuredWithoutCoverage
    lawRequiresCoverage : Bool) : Bool :=
  cancellationLeavesClientOrInsuredWithoutCoverage && lawRequiresCoverage

def insurerLiable65 (authorizedInsurer distributorOrAssignedNaturalPerson
    actTowardUnderwritingOrEnrollment : Bool) : Bool :=
  authorizedInsurer && distributorOrAssignedNaturalPerson && actTowardUnderwritingOrEnrollment

def distributorReportingSufficient66 (promptSubmissionToAuthority contractListDescribesCoverage
    distributorListNamesAddressesAndContracts promptNoticeOfChanges : Bool) : Bool :=
  promptSubmissionToAuthority && contractListDescribesCoverage &&
    distributorListNamesAddressesAndContracts && promptNoticeOfChanges

def equivalentWrittenProposal67 (proposalSubmittedThroughSpecifiedUnassistedNonWrittenMeans
    documentDescribesProposalAndDeliveredWithPolicy : Bool) : Bool :=
  proposalSubmittedThroughSpecifiedUnassistedNonWrittenMeans &&
    documentDescribesProposalAndDeliveredWithPolicy

def ceaseDirectDealingOrderAvailable68 (authorizedInsurer dealsWithoutRepresentative
    orderUnder465Or467 concernsSpecifiedContracts : Bool) : Bool :=
  authorizedInsurer && dealsWithoutRepresentative && orderUnder465Or467 &&
    concernsSpecifiedContracts

def periodicAnnuityAmountSufficient69 (amountDeterminateAtFormation
    determinableByVariablesAndMethodInContract : Bool) : Bool :=
  amountDeterminateAtFormation || determinableByVariablesAndMethodInContract

def seizureExemptionDesignationCondition70 (qualifiedDesignationUnderCivilCode2457Or2458 :
    Bool) : Bool :=
  qualifiedDesignationUnderCivilCode2457Or2458

def priorMinisterTransmissionSufficient71 (section84OperatorOrEnterprise
    transmittedToMinister : Bool) (daysInAdvance : Nat) : Bool :=
  !section84OperatorOrEnterprise || (transmittedToMinister && daysInAdvance >= 15)

def insurerDeterminedRiderPermitted71 (soleBenefitOfInsureds sentToAuthority
    section84OperatorOrEnterprise sentToMinister : Bool) : Bool :=
  soleBenefitOfInsureds && sentToAuthority && (!section84OperatorOrEnterprise || sentToMinister)

def regulatoryGroupContractConditionsApply72 (groupContractUnderwrittenByAuthorizedInsurer :
    Bool) : Bool :=
  groupContractUnderwrittenByAuthorizedInsurer

structure RegistrarAgreement72_2 where
  writtenAgreementWithRegistrar : Bool
  protectionAndDestructionMeasures : Bool
  swornDestructionDeclarationByPrivacyOfficer : Bool
  termsForSendingDeclarationToRegistrar : Bool

def collectionPermitted72_2 (authorizedInsurer necessaryRegulationSpecifiedInformation
    identifyingDeceasedInsuredUnderIndividualLifeContractToInformUnpaidBeneficiaries : Bool)
    (f : RegistrarAgreement72_2) : Bool :=
  authorizedInsurer && necessaryRegulationSpecifiedInformation &&
    identifyingDeceasedInsuredUnderIndividualLifeContractToInformUnpaidBeneficiaries &&
    f.writtenAgreementWithRegistrar && f.protectionAndDestructionMeasures &&
    f.swornDestructionDeclarationByPrivacyOfficer && f.termsForSendingDeclarationToRegistrar

def unmatchedInformationHandlingSufficient72_2 (usedOnlyForCollectionPurpose
    disclosedToThirdParty section18_3Applies destroyedWithoutDelay anonymized : Bool) : Bool :=
  usedOnlyForCollectionPurpose && (!disclosedToThirdParty || section18_3Applies) &&
    destroyedWithoutDelay && !anonymized

def chapterProvisionDisapplied73 (reinsuranceActivity clientBankOrOtherFinancialInstitution
    firstParagraph50OrDivisionIV : Bool) : Bool :=
  reinsuranceActivity || (clientBankOrOtherFinancialInstitution && !firstParagraph50OrDivisionIV)

def financialManagementSufficient74 (governanceAndLegalCompliance assetsAdequateAsLiabilitiesDue
    adequateCapitalForSustainability : Bool) : Bool :=
  governanceAndLegalCompliance && assetsAdequateAsLiabilitiesDue && adequateCapitalForSustainability

def prudentialPracticesDemonstrable75 (abilityToDemonstrateToAuthority : Bool) : Bool :=
  abilityToDemonstrateToAuthority

def coveredMarketValueLiabilityPermitted76 (authorizedForLifeInsurance
    segregatedFundPriorityForRelatedLiabilities : Bool) : Bool :=
  authorizedForLifeInsurance && segregatedFundPriorityForRelatedLiabilities

def complianceProgramOrderAvailable77 (authorityConsidersCapitalInadequate priorNotice
    quebecInsurer mayHinderHomeRegulator : Bool) (daysToSubmitObservations : Nat) : Bool :=
  authorityConsidersCapitalInadequate && priorNotice && daysToSubmitObservations >= 10 &&
    (quebecInsurer || !mayHinderHomeRegulator)

def programContentsSufficient78 (requiredMeasuresDescribed implementationDeadlinesSpecified :
    Bool) : Bool :=
  requiredMeasuresDescribed && implementationDeadlinesSpecified

def submissionRequired79 (programAdopted : Bool) : Bool :=
  programAdopted

def implementationRequired80 (programApprovedByAuthority : Bool) : Bool :=
  programApprovedByAuthority

def reportRequired81 (requiredToImplementProgram authorityRequiresReport : Bool) : Bool :=
  requiredToImplementProgram && authorityRequiresReport

def investmentPolicySufficient82 (adopted boardApproved matchesMaturities
    appropriateDiversification specifiesTypesAndLimits : Bool) : Bool :=
  adopted && boardApproved && matchesMaturities && appropriateDiversification &&
    specifiesTypesAndLimits

def investmentPolicyTransmissionRequired82 (authorityRequests : Bool) : Bool :=
  authorityRequests

def investmentPolicyObligationSatisfied83 (followsBoardApprovedPolicy : Bool) : Bool :=
  followsBoardApprovedPolicy

/-- Percentages are encoded as basis points. -/
def investmentsExceedLimit84 (valueShare votingShare : Nat) : Bool :=
  valueShare > 3000 || votingShare > 3000

def coOwnershipProhibited84 (insurerShare combinedWithAffiliates : Nat) : Bool :=
  insurerShare > 3000 && combinedWithAffiliates <= 5000

def investmentExceptionAvailable85 (controlAfterAcquisition immovableOwnershipAtLeastHalf
    governmentRegulationCase damageInsuranceFirmWithSection150Limits
    federationPermissionRequired federationPermissionGranted : Bool) : Bool :=
  (controlAfterAcquisition || immovableOwnershipAtLeastHalf || governmentRegulationCase ||
    damageInsuranceFirmWithSection150Limits) &&
    (!federationPermissionRequired || federationPermissionGranted)

def propertyAcquisitionException86 (obtainsOrPreservesAccessoryGuaranteeForFinancialTransaction :
    Bool) : Bool :=
  obtainsOrPreservesAccessoryGuaranteeForFinancialTransaction

def disposalRequiredNow87 (holdingContravenes84 marketConditionsPermitDisposal : Bool) : Bool :=
  holdingContravenes84 && marketConditionsPermitDisposal

end QuebecLaw.Insurers.InsuranceContractAndPrudentialRules
