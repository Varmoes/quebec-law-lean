namespace QuebecLaw.IndustrialAccidents

def section324_legalHypothecOnEmployerProperty (amountsDueUnderChapter : Prop) : Prop :=
  amountsDueUnderChapter

def section325_assessmentNoticeIsCommissionDecision (assessmentNoticeIncludingPenaltyAndInterest : Prop) :
    Prop :=
  assessmentNoticeIncludingPenaltyAndInterest

def section326_employerCostAllocationDuty (coveredAccidentDuringEmployment
    commissionAllocatesBenefitsCostToEmployer : Prop) : Prop :=
  coveredAccidentDuringEmployment → commissionAllocatesBenefitsCostToEmployer

def section326_redistributionGround (commissionOwnInitiative orEmployerApplied
    initialAllocationUndulyChargesThirdPersonAccident orOtherwiseUndulyBurdensEmployer : Prop) : Prop :=
  (commissionOwnInitiative ∨ orEmployerApplied) ∧
    (initialAllocationUndulyChargesThirdPersonAccident ∨ orOtherwiseUndulyBurdensEmployer)

def section326_employerApplicationRequirements (written statesReasons withinYearAfterAccident : Prop) :
    Prop :=
  written ∧ statesReasons ∧ withinYearAfterAccident

inductive AllUnitAllocationCategory where
  | grossAndWilfulNegligenceRecognizedUnder27 | employmentInjuryUnder31
  | specifiedCostsWithoutInabilityAfterManifestationDay | injuryFromSexualViolence

def section327_allUnitsAllocationRequired (finalAdmissibilityUnder27Or31
    injuryFromSexualViolence eligibleHealthEquipmentOrOtherCosts
    noInabilityBeyondManifestationDay nonAccidentNoiseHearingImpairment : Prop) :
    AllUnitAllocationCategory → Prop
  | .grossAndWilfulNegligenceRecognizedUnder27 | .employmentInjuryUnder31 =>
    finalAdmissibilityUnder27Or31 ∨ injuryFromSexualViolence
  | .specifiedCostsWithoutInabilityAfterManifestationDay =>
    eligibleHealthEquipmentOrOtherCosts ∧ noInabilityBeyondManifestationDay ∧
      ¬ nonAccidentNoiseHearingImpairment
  | .injuryFromSexualViolence => injuryFromSexualViolence

def section328_occupationalDiseaseAllocation
    (inducingEmploymentForEmployer benefitsAllocatedToEmployer : Prop) : Prop :=
  inducingEmploymentForEmployer → benefitsAllocatedToEmployer

def section328_multipleEmployerAllocationCriteria (multipleEmployersOfInducingWork
    allocationProportionalToDurationAndDanger : Prop) : Prop :=
  multipleEmployersOfInducingWork → allocationProportionalToDurationAndDanger

def section328_redistributionRequired (employerDisappeared allocationWouldUndulyBurdenEmployer
    allocatedToEmployersInUnitsOrSection312Paragraph2Reserve : Prop) : Prop :=
  (employerDisappeared ∨ allocationWouldUndulyBurdenEmployer) →
    allocatedToEmployersInUnitsOrSection312Paragraph2Reserve

inductive NoiseHearingImpairmentAllocation where
  | regulatedUnitGroupsBasedOnMostContributingWork | allEmployers
  deriving DecidableEq

def section328_nonAccidentNoiseHearingAllocation (regulatedGroupAllocationPossible : Bool) :
    NoiseHearingImpairmentAllocation :=
  if regulatedGroupAllocationPossible then .regulatedUnitGroupsBasedOnMostContributingWork
  else .allEmployers

def section329_mayAllocateAllOrPartToAllUnits (workerAlreadyDisabledAtInjuryManifestation
    commissionOwnInitiativeOrEmployerApplication : Prop) : Prop :=
  workerAlreadyDisabledAtInjuryManifestation ∧ commissionOwnInitiativeOrEmployerApplication

def section329_employerApplicationRequirements
    (written reasonsStated beforeEndOfThirdYearFollowingInjuryYear : Prop) : Prop :=
  written ∧ reasonsStated ∧ beforeEndOfThirdYearFollowingInjuryYear

def section329_mayIntervene (workerWithinSection329 proceedingUnderSection329
    beforeEndOfProofAndHearing : Prop) : Prop :=
  workerWithinSection329 ∧ proceedingUnderSection329 ∧ beforeEndOfProofAndHearing

def section330_mayAllocateToParagraph1OfSection312Reserve (benefitsDueBecauseOfDisaster : Prop) :
    Prop :=
  benefitsDueBecauseOfDisaster

def section330_1_designatedHealthProfessionalServiceCostsIncluded
    (professionalDesignatedUnderChapterSixDivisionOne : Prop) : Prop :=
  professionalDesignatedUnderChapterSixDivisionOne

def section331_writtenAllocationNoticeRequirement (costImputedToEmployer
    employerNotifiedInWriting : Prop) : Prop :=
  costImputedToEmployer → employerNotifiedInWriting

def section331_allocationNoticeIsCommissionDecision : Prop := True

def section331_1_entryAuthority (commissionOrAuthorizedInspector forChapterNineOrTen
    workplaceOrEmployerEstablishment reasonableTime : Prop) : Prop :=
  commissionOrAuthorizedInspector ∧ forChapterNineOrTen ∧ workplaceOrEmployerEstablishment ∧ reasonableTime

def section331_1_mayRequireRelevantDocuments (authorizedInspection relevantDocument
    forExaminationOrReproducingExtracts : Prop) : Prop :=
  authorizedInspection ∧ relevantDocument ∧ forExaminationOrReproducingExtracts

def section331_1_recordHolderDuty (custodyPossessionOrControl communicatedAndFacilitatedExamination :
    Prop) : Prop :=
  custodyPossessionOrControl → communicatedAndFacilitatedExamination

def section331_2_hinderingInspectionProhibited (hindersInspection : Prop) : Prop :=
  hindersInspection

def section331_3_inspectorIdentityDuty (requested identifiesSelf producesCommissionCertificate :
    Prop) : Prop :=
  requested → identifiesSelf ∧ producesCommissionCertificate

def section332_employerPersonallyLiable (interprovincialOrInternationalRailOrShippingEnterprise
    commissionAwardedBenefits accidentOfEmployee orOccupationalDiseaseFromInducingWorkAtEnterprise :
    Prop) : Prop :=
  interprovincialOrInternationalRailOrShippingEnterprise ∧ commissionAwardedBenefits ∧
    (accidentOfEmployee ∨ orOccupationalDiseaseFromInducingWorkAtEnterprise)

def section332_chapterNineAppliesOnlyToSection345Extent (withinSection345Extent : Prop) : Prop :=
  withinSection345Extent

def section332_otherCompatibleProvisionsApplyWithAdaptations (consistentWithDirectPaymentChapter :
    Prop) : Prop :=
  consistentWithDirectPaymentChapter

def section333_writtenNoticeRequirement (sentToCommission identifiesEmployer
    namesAndAddressesOfEachQuebecEstablishmentUsedForEnterprise : Prop)
    (daysAfterCommencement : Nat) : Prop :=
  sentToCommission ∧ identifiesEmployer ∧ namesAndAddressesOfEachQuebecEstablishmentUsedForEnterprise ∧
    daysAfterCommencement ≤ 14

inductive DirectPaymentSecurityContract where
  | insurance | suretyship | warranty

def section334_securityContractRequirements (_contract : DirectPaymentSecurityContract)
    (contractWithLegalPerson keptInForce coversBenefitsAnd343AssessmentOnDefault : Prop) : Prop :=
  contractWithLegalPerson ∧ keptInForce ∧ coversBenefitsAnd343AssessmentOnDefault

def section334_proofDeadlineRequirements (allowedDays : Nat) (proofFiledWithinCommissionDeadline :
    Prop) : Prop :=
  30 ≤ allowedDays ∧ proofFiledWithinCommissionDeadline

def section334_solvencyProofMayBeRequired (legalPersonOutsideListedStatutes : Prop) : Prop :=
  legalPersonOutsideListedStatutes

def section334_1_letterOfCreditRequirements (irrevocableIssuedByLegalPersonInFavourOfCommission
    coversBenefitsAndAssessmentNotOtherwiseSecured cashableOnChapterNineTransferUnder336
    otherCommissionConditionsMet : Prop) : Prop :=
  irrevocableIssuedByLegalPersonInFavourOfCommission ∧ coversBenefitsAndAssessmentNotOtherwiseSecured ∧
    cashableOnChapterNineTransferUnder336 ∧ otherCommissionConditionsMet

/-- This uses the French wording requiring filing before the 75th day preceding expiry. -/
def section334_1_replacementFilingRequirements (compliantReplacementLetterFiled
    proofOfReplacementContractEffectiveAtExpiryAndCoversOtherUnsecuredObligations : Prop)
    (daysBeforeExpiry : Nat) : Prop :=
  75 < daysBeforeExpiry ∧
    (compliantReplacementLetterFiled ∨ proofOfReplacementContractEffectiveAtExpiryAndCoversOtherUnsecuredObligations)

def section334_1_letterIssuerSolvencyProofMayBeRequired (issuerOutsideListedStatutes : Prop) :
    Prop :=
  issuerOutsideListedStatutes

def section335_terminationTimingRequirement (commissionReceivedWrittenNoticeFromTerminatingParty :
    Prop) (elapsedDays : Nat) : Prop :=
  commissionReceivedWrittenNoticeFromTerminatingParty ∧ 30 ≤ elapsedDays

def section336_initialNoticeDefaultMakesChapterNineApplicable (defaultUnder333 : Prop) : Prop :=
  defaultUnder333

def section336_mayBecomeSubjectToDirectPaymentChapter
    (writtenApplicationReceivedWithinSixMonthsOfStartOfDefault : Prop) : Prop :=
  writtenApplicationReceivedWithinSixMonthsOfStartOfDefault

def section336_chapterNineContinuesForPriorPeriod (timeBeforeApplicationReceipt : Prop) : Prop :=
  timeBeforeApplicationReceipt

def section336_securityDefaultTransfersToChapterNine
    (defaultUnder334Or334_1 commissionNoticeServed defaultNotRemediedWithinFifteenDays : Prop) :
    Prop :=
  defaultUnder334Or334_1 ∧ commissionNoticeServed ∧ defaultNotRemediedWithinFifteenDays

def section337_multiEmployerOccupationalDiseaseAllocation
    (inducingWorkForMultipleEmployers atLeastOnePersonallyLiable
      commissionDeterminesPayerAndSharesProportionateToDurationAndDanger : Prop) : Prop :=
  (inducingWorkForMultipleEmployers ∧ atLeastOnePersonallyLiable) →
    commissionDeterminesPayerAndSharesProportionateToDurationAndDanger

def section337_formerEmployerAnnualShareDuty
    (formerEmployerPersonallyLiableAndInducingWork writtenNoticeSent
      allocatedSharePaidToCommissionOrPayingEmployerWithinThirtyDaysOfSending : Prop) : Prop :=
  (formerEmployerPersonallyLiableAndInducingWork ∧ writtenNoticeSent) →
    allocatedSharePaidToCommissionOrPayingEmployerWithinThirtyDaysOfSending

def section338_commissionMayRecoverAsAssessment (requiredShareToCommissionUnpaid : Prop) :
    Prop :=
  requiredShareToCommissionUnpaid

def section338_employerMayRecoverByCivilAction (requiredShareToPayingEmployerUnpaid : Prop) :
    Prop :=
  requiredShareToPayingEmployerUnpaid

def section339_paymentMethodAgreementEffective (personallyLiableEmployerAndBeneficiaryAgree
    coveredIncomeIndemnityOrDeathBenefit commissionApproves : Prop) : Prop :=
  personallyLiableEmployerAndBeneficiaryAgree ∧ coveredIncomeIndemnityOrDeathBenefit ∧ commissionApproves

def section339_commissionMayRequirePaymentMethod (noApprovedAgreement
    methodConsistentWithChapterThreeDivisionSix : Prop) : Prop :=
  noApprovedAgreement ∧ methodConsistentWithChapterThreeDivisionSix

end QuebecLaw.IndustrialAccidents
