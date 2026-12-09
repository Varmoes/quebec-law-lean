namespace QuebecLaw.Property

inductive DeclarationBoundParty where
  | coOwner | successor | signatory | other

def article1062_declarationBinds (registrationTime time : Nat) : DeclarationBoundParty → Prop
  | .coOwner | .successor | .signatory => registrationTime ≤ time
  | .other => False

def article1063_coOwnerMayDisposeOfFraction : Prop := True

def article1063_useAndEnjoymentPermitted
    (compliesWithBylaws impairsOtherOwnersRights impairsDestination : Prop) : Prop :=
  compliesWithBylaws ∧ ¬ impairsOtherOwnersRights ∧ ¬ impairsDestination

inductive CoOwnershipExpenseKind where
  | ordinaryCommonExpense | restrictedUseMaintenanceOrOrdinaryRepair
  | restrictedUseMajorRepairOrReplacement

inductive CoOwnershipExpenseApportionment where
  | fractionValueProportion | restrictedUseBeneficiaries | differentDeclarationApportionment
  deriving DecidableEq

def article1064_expenseApportionment (declarationProvidesDifferentApportionment : Bool) :
    CoOwnershipExpenseKind → CoOwnershipExpenseApportionment
  | .ordinaryCommonExpense => .fractionValueProportion
  | .restrictedUseMaintenanceOrOrdinaryRepair => .restrictedUseBeneficiaries
  | .restrictedUseMajorRepairOrReplacement =>
    if declarationProvidesDifferentApportionment then .differentDeclarationApportionment
    else .fractionValueProportion

def article1064_1_liabilityInsuranceRequired
    (hasThirdPartyLiabilityInsurance regulatoryMinimumMet : Prop) : Prop :=
  hasThirdPartyLiabilityInsurance ∧ regulatoryMinimumMet

inductive CoOwnershipFractionNoticeEvent where
  | acquisition | lease | otherOccupation

def article1065_noticeRequirement
    (syndicateNotified : Prop) (elapsedDays : Nat) (lesseeNameTermAndBylawsDeliveryDateGiven
      adaptedOccupationParticularsGiven : Prop) : CoOwnershipFractionNoticeEvent → Prop
  | .acquisition => syndicateNotified ∧ elapsedDays ≤ 15
  | .lease => syndicateNotified ∧ elapsedDays ≤ 15 ∧ lesseeNameTermAndBylawsDeliveryDateGiven
  | .otherOccupation => syndicateNotified ∧ elapsedDays ≤ 15 ∧ adaptedOccupationParticularsGiven

def article1066_interferenceBarred
    (syndicateDecidedWorkNecessaryForPreservation urgentWork : Prop) : Prop :=
  syndicateDecidedWorkNecessaryForPreservation ∨ urgentWork

def article1066_lesseeNoticeRequirements
    (article1922Applies article1922NoticeGiven article1931Applies article1931NoticeGiven : Prop) :
    Prop :=
  (article1922Applies → article1922NoticeGiven) ∧ (article1931Applies → article1931NoticeGiven)

def article1066_otherOccupantWrittenNotice
    (written specifiesNatureOfImprovementsAndNonUrgentWork specifiesStartAndEstimatedDuration
      vacancyRequired specifiesVacancyPeriod : Prop) : Prop :=
  written ∧ specifiesNatureOfImprovementsAndNonUrgentWork ∧ specifiesStartAndEstimatedDuration ∧
    (vacancyRequired → specifiesVacancyPeriod)

inductive WorkIndemnityPayer where
  | syndicate | coOwnersWhoPerformedWork
  deriving DecidableEq

def article1067_workIndemnityGround
    (coOwner sufferedWorkCausedPermanentValueLoss sufferedWorkCausedGraveDisturbanceOfEnjoyment sufferedWorkCausedDeterioration : Prop) :
    Prop :=
  coOwner ∧ (sufferedWorkCausedPermanentValueLoss ∨ sufferedWorkCausedGraveDisturbanceOfEnjoyment ∨
    sufferedWorkCausedDeterioration)

def article1067_indemnityPayer (orderedBySyndicate : Bool) : WorkIndemnityPayer :=
  if orderedBySyndicate then .syndicate else .coOwnersWhoPerformedWork

def article1068_prospectiveRevisionGround
    (applicantCoOwner withinFiveYearsOfDeclarationRegistration
      deviationFromDeclarationCriteriaExceedsOneTenth favorsAnotherOrPrejudicesApplicant : Prop) :
    Prop :=
  applicantCoOwner ∧ withinFiveYearsOfDeclarationRegistration ∧
    deviationFromDeclarationCriteriaExceedsOneTenth ∧ favorsAnotherOrPrejudicesApplicant

def article1068_1_certificateDuties (newBoardAppointedAfterDeveloperLosesControl
    sellerOfFraction sellerTimelyGaveCompliantCertificateToProspectiveBuyer
    coOwnerRequested syndicateGaveCertificateWithinFifteenDays : Prop) : Prop :=
  newBoardAppointedAfterDeveloperLosesControl →
    (sellerOfFraction → sellerTimelyGaveCompliantCertificateToProspectiveBuyer) ∧
    (coOwnerRequested → syndicateGaveCertificateWithinFifteenDays)

def article1068_2_informationDuty
    (promisorRequestedRelevantInformation disclosurePermittedByPrivacyRules
      suppliedDiligently atPromisorsExpense : Prop) : Prop :=
  (promisorRequestedRelevantInformation ∧ disclosurePermittedByPrivacyRules) →
    suppliedDiligently ∧ atPromisorsExpense

def article1068_2_ownerCopyDuty (givenToPromisor sameMaterialsSentToOwnerOrSuccessor : Prop) :
    Prop :=
  givenToPromisor → sameMaterialsSentToOwnerOrSuccessor

def article1069_acquirerLiableForAccruedChargesWithInterest
    (acquiredDividedFraction prospectiveAcquirerRequestedStatement
      statementProvidedWithinFifteenDays : Prop) : Prop :=
  acquiredDividedFraction ∧
    (prospectiveAcquirerRequestedStatement → statementProvidedWithinFifteenDays)

def article1069_statementProvisionRequirements
    (providedToProspectiveAcquirer requestMade priorNoticeToOwnerOrSuccessor
      adjustedToLastAnnualBudget : Prop) : Prop :=
  providedToProspectiveAcquirer → requestMade ∧ priorNoticeToOwnerOrSuccessor ∧ adjustedToLastAnnualBudget

inductive CoOwnershipRegisterItem where
  | coOwnerNamesAndMailingAddresses | meetingAndBoardMinutes | writtenResolutions
  | bylawsAndAmendments | financialStatements | declaration | syndicateContracts | cadastralPlan
  | availableBuildingPlansAndSpecifications | availableLocationCertificates
  | maintenanceLog | contingencyFundStudy | otherRelevantOrPrescribedMaterials

def article1070_registerRequirements
    (atDisposalOfCoOwners precisePrivatePortionDescriptions : Prop)
    (containsApplicableItem : CoOwnershipRegisterItem → Prop) : Prop :=
  atDisposalOfCoOwners ∧ precisePrivatePortionDescriptions ∧ ∀ item, containsApplicableItem item

def article1070_otherPersonalInformationAllowed (expressConsent : Prop) : Prop := expressConsent

def article1070_descriptionMayBeShared (portionsHaveSameCharacteristics : Prop) : Prop :=
  portionsHaveSameCharacteristics

def article1070_1_consultationRequirements
    (inPresenceOfDirectorOrDesignee reasonableHours followsBylaws followsApplicableRegulation : Prop) :
    Prop :=
  inPresenceOfDirectorOrDesignee ∧ reasonableHours ∧ followsBylaws ∧ followsApplicableRegulation

def article1070_1_coOwnerMayObtainCopies (coOwner reasonableCost : Prop) : Prop :=
  coOwner ∧ reasonableCost

inductive CoOwnershipFrenchDocumentKind where
  | register | documentAvailableToCoOwners | documentDrawnUpForCoOwner

def article1070_1_1_frenchRequired (_kind : CoOwnershipFrenchDocumentKind)
    (drawnUpInFrench : Prop) : Prop :=
  drawnUpInFrench

def article1070_1_1_languageOfficeAppliesAsCharterProvision : Prop := True

def article1070_2_maintenanceLogRequirements
    (boardObtainsLog describesPastAndRequiredMaintenance keptCurrent reviewedPeriodically
      compliesWithRegulatoryStandards : Prop) : Prop :=
  boardObtainsLog ∧ describesPastAndRequiredMaintenance ∧ keptCurrent ∧ reviewedPeriodically ∧
    compliesWithRegulatoryStandards

def article1071_contingencyFundRequirements
    (basedOnEstimatedMajorRepairsAndCommonPortionReplacement usedOnlyForThosePurposes
      partlyLiquid availableOnShortNotice capitalGuaranteed ownedBySyndicate
      useDeterminedByBoard : Prop) : Prop :=
  basedOnEstimatedMajorRepairsAndCommonPortionReplacement ∧ usedOnlyForThosePurposes ∧
    partlyLiquid ∧ availableOnShortNotice ∧ capitalGuaranteed ∧ ownedBySyndicate ∧ useDeterminedByBoard

def article1071_contingencyStudyRequirements
    (obtainedByBoard establishesNecessaryAmounts followsRegulatoryProfessionalAndIntervalStandards :
      Prop) : Prop :=
  obtainedByBoard ∧ establishesNecessaryAmounts ∧ followsRegulatoryProfessionalAndIntervalStandards

def article1071_postStudyContributionBasis
    (basedOnStudyRecommendations accountsForDevelopmentsAndAvailableFunds : Prop) : Prop :=
  basedOnStudyRecommendations ∧ accountsForDevelopmentsAndAvailableFunds

def article1071_preStudyContribution
    (developerHasNotObtainedStudy : Prop) (contribution reconstructionCost : Nat) : Prop :=
  developerHasNotObtainedStudy → 200 * contribution = reconstructionCost

def article1071_1_selfInsuranceFundRequirements
    (syndicateEstablishesAndOwns liquid availableOnShortNotice basedOnDeductibles
      reasonableAdditionalAmount : Prop) : Prop :=
  syndicateEstablishesAndOwns ∧ liquid ∧ availableOnShortNotice ∧ basedOnDeductibles ∧
    reasonableAdditionalAmount

def article1071_1_selfInsuranceFundUse (syndicatePolicyDeductible injuryToInsurableProperty
    contingencyFundCannotProvide insuranceIndemnityCannotProvide : Prop) : Prop :=
  syndicatePolicyDeductible ∨
    (injuryToInsurableProperty ∧ contingencyFundCannotProvide ∧ insuranceIndemnityCannotProvide)

def article1072_annualContributionRequirements
    (generalMeetingConsulted boardFixesAnnualContribution includesOperationsAndBothFunds
      followsSelfInsuranceMinimumRegulation eachOwnerPromptlyNotifiedAmountAndDueDate : Prop) :
    Prop :=
  generalMeetingConsulted ∧ boardFixesAnnualContribution ∧ includesOperationsAndBothFunds ∧
    followsSelfInsuranceMinimumRegulation ∧ eachOwnerPromptlyNotifiedAmountAndDueDate

def article1072_1_specialContributionRequiresConsultation
    (specialContributionDecided boardConsultedGeneralMeetingBeforeDecision : Prop) : Prop :=
  specialContributionDecided → boardConsultedGeneralMeetingBeforeDecision

def article1073_insurableInterestIncludesPrivatePortions : Prop := True

def article1073_propertyInsuranceRequirements
    (ordinaryRisksCovered reasonableDeductible wholeBuildingCoveredExceptIdentifiableImprovements
      compliantReconstructionCovered evaluatedByDesignatedProfessionalAtLeastEveryFiveYears : Prop) :
    Prop :=
  ordinaryRisksCovered ∧ reasonableDeductible ∧ wholeBuildingCoveredExceptIdentifiableImprovements ∧
    compliantReconstructionCovered ∧ evaluatedByDesignatedProfessionalAtLeastEveryFiveYears

inductive SyndicateLiabilityInsuredRole where
  | syndicate | director | manager | meetingPresident | meetingSecretary | otherMeetingOfficial

def article1073_thirdPartyLiabilityRequirements (insured : SyndicateLiabilityInsuredRole → Prop) :
    Prop :=
  ∀ role, insured role

def article1073_prescribedRiskCoveredByOperationOfLaw
    (prescribedRisk expressClearlyLegibleExclusionInPolicyOrRider : Prop) : Prop :=
  prescribedRisk ∧ ¬ expressClearlyLegibleExclusionInPolicyOrRider

def article1074_ownerBreachOpposableToSyndicate : Prop := False

inductive SyndicateInsuranceProtectedParty where
  | syndicate | coOwner | memberOfCoOwnerHousehold | personSyndicateMustInsure | other
  deriving DecidableEq

def article1074_1_promptRepairDuty (coveredPropertyLoss syndicateDoesNotClaimInsurance
    arrangesPromptRepair : Prop) : Prop :=
  (coveredPropertyLoss ∧ syndicateDoesNotClaimInsurance) → arrangesPromptRepair

def article1074_1_actionBarred (syndicateDoesNotClaimInsurance otherwiseIndemnifiableDamage : Prop) :
    SyndicateInsuranceProtectedParty → Prop
  | .coOwner | .memberOfCoOwnerHousehold | .personSyndicateMustInsure =>
    syndicateDoesNotClaimInsurance ∧ otherwiseIndemnifiableDamage
  | _ => False

def article1074_2_costRecoveryBarred (qualifyingDeductibleOrPropertyRepair
    recoveryThroughCommonExpenses damagesRecoverableFromLiableCoOwner : Prop) : Prop :=
  qualifyingDeductibleOrPropertyRepair ∧ ¬ recoveryThroughCommonExpenses ∧
    ¬ damagesRecoverableFromLiableCoOwner

def article1074_2_inconsistentStipulationDeemedUnwritten (inconsistent : Prop) : Prop :=
  inconsistent

def article1074_3_syndicateInsurancePrimary
    (separatelyInsuredBySyndicateAndCoOwner sameRisks sameProperty : Prop) : Prop :=
  separatelyInsuredBySyndicateAndCoOwner ∧ sameRisks ∧ sameProperty

def article1075_trusteePaymentRequirements
    (substantialLoss indemnityPaidToTrustee paidTrusteeNamedInConstitutiveAct
      noTrusteeNamedInConstitutiveAct syndicateDesignatedPaidTrusteeWithoutDelay : Prop) : Prop :=
  substantialLoss → indemnityPaidToTrustee ∧
    (paidTrusteeNamedInConstitutiveAct ∨
      (noTrusteeNamedInConstitutiveAct ∧ syndicateDesignatedPaidTrusteeWithoutDelay))

def article1075_indemnityUseRequirements
    (syndicateEndsCoOwnership usedForRepairOrRebuilding apportionedByFractionValue
      priorityAndHypothecaryCreditorsPaidUnderArticle2497
      balancesAndReportSentToLiquidator : Prop) : Prop :=
  (¬ syndicateEndsCoOwnership → usedForRepairOrRebuilding) ∧
    (syndicateEndsCoOwnership → apportionedByFractionValue ∧
      priorityAndHypothecaryCreditorsPaidUnderArticle2497 ∧ balancesAndReportSentToLiquidator)

def article1075_1_subrogationBarred (insured defendant : SyndicateInsuranceProtectedParty)
    (distinctPersons bodilyOrMoralInjury intentionalOrGrossFault : Prop) : Prop :=
  insured ≠ .other ∧ defendant ≠ .other ∧ distinctPersons ∧
    ¬ bodilyOrMoralInjury ∧ ¬ intentionalOrGrossFault

inductive SyndicateRealRightAsset where
  | fraction | commonPortion | otherRealRight

def article1076_mayAcquireOrAlienate (_asset : SyndicateRealRightAsset) (authorized : Prop) : Prop :=
  authorized

def article1076_acquiredPrivatePortionEffects
    (remainsPrivate syndicateCannotVote portionVotesExcludedFromTotal : Prop) : Prop :=
  remainsPrivate ∧ syndicateCannotVote ∧ portionVotesExcludedFromTotal

def article1076_1_movableHypothecRequiresPriorGeneralMeetingAuthorization
    (obtainedBeforeGrant : Prop) : Prop :=
  obtainedBeforeGrant

def article1077_syndicateLiable (victimCoOwnerOrThirdParty damagesCausedByCommonPortionDesignDefect
    damagesCausedByCommonPortionConstructionDefect damagesCausedByLackOfCommonPortionMaintenance :
      Prop) : Prop :=
  victimCoOwnerOrThirdParty ∧ (damagesCausedByCommonPortionDesignDefect ∨
    damagesCausedByCommonPortionConstructionDefect ∨ damagesCausedByLackOfCommonPortionMaintenance)

def article1078_judgmentExecutableAgainstSyndicate (moneyJudgmentAgainstSyndicate : Prop) : Prop :=
  moneyJudgmentAgainstSyndicate

def article1078_coOwnerExecutionShare (moneyJudgmentAgainstSyndicate coOwnedAtCauseOfAction : Prop)
    (judgmentAmount fractionWeight totalFractionWeight executionAmount : Nat) : Prop :=
  moneyJudgmentAgainstSyndicate ∧ coOwnedAtCauseOfAction ∧ 0 < totalFractionWeight ∧
    executionAmount * totalFractionWeight = judgmentAmount * fractionWeight

def article1078_contingencyFundExecutionException
    (debtForImmovableRepairOrCommonPortionReplacement : Prop) : Prop :=
  debtForImmovableRepairOrCommonPortionReplacement

def article1078_selfInsuranceFundExecutionException (recoversAnAmountForFundPurpose : Prop) :
    Prop :=
  recoversAnAmountForFundPurpose

inductive PrivatePortionOccupancyAgreement where
  | lease | loanForUse

def article1079_syndicateMaySeekTermination (_agreement : PrivatePortionOccupancyAgreement)
    (occupantFailedToPerformObligation causesSeriousInjuryToCoOwnerOrOtherOccupant
      bothAgreementPartiesNotified : Prop) : Prop :=
  occupantFailedToPerformObligation ∧ causesSeriousInjuryToCoOwnerOrOtherOccupant ∧
    bothAgreementPartiesNotified

end QuebecLaw.Property
