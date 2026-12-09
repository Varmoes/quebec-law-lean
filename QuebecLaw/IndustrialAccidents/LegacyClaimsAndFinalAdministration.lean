namespace QuebecLaw.IndustrialAccidents

def section571ReviewOfficeBecomesReviewBoard
    (establishedUnderOSHActSection171 jurisdictionUnderFormerActSection63Paragraph4 : Bool) :
    Bool :=
  establishedUnderOSHActSection171 && jurisdictionUnderFormerActSection63Paragraph4

def section571PendingMatterContinuesWithoutRenewal
    (coveredReviewOffice matterPendingOnAugust19_1985 : Bool) : Bool :=
  coveredReviewOffice && matterPendingOnAugust19_1985

inductive LegacyWorkersCompensationOffenceSource where
  | formerAct
  | regulationUnderFormerAct

def section572PenalProceedingMayBeInstitutedOrContinued (_source : LegacyWorkersCompensationOffenceSource)
    (offenceEstablished : Bool) : Bool :=
  offenceEstablished

def section573EmployerMayElectChapterTen
    (commissionConsideredEmployerPersonallyBound notAlreadyCoveredByChapterTen
      notifiedCommissionInWritingWithinSixMonthsOfChapterTenCommencement : Bool) : Bool :=
  commissionConsideredEmployerPersonallyBound && notAlreadyCoveredByChapterTen &&
    notifiedCommissionInWritingWithinSixMonthsOfChapterTenCommencement

def section574CommissionMayPayAndSeekReimbursement
    (commissionConsideredEmployerPersonallyLiable insuranceOrDepositInsufficient : Bool) : Bool :=
  commissionConsideredEmployerPersonallyLiable && insuranceOrDepositInsufficient

def section574HasDeclaratoryStatus : Bool := true

def section574_1FavourableFinalJudgmentPreserved
    (contestedLiabilityDecisionBeforeNovember14_2006 finalJudgmentDeniesPersonalLiability : Bool) :
    Bool :=
  contestedLiabilityDecisionBeforeNovember14_2006 && finalJudgmentDeniesPersonalLiability

def section574_1PersonalLiabilityContinues
    (qualifyingRecurrenceRelapseOrAggravationOfInjuryFromPersonalLiabilityPeriod
      commissionAgreedToChargeObligationToFund favourableFinalJudgmentPreserved : Bool) : Bool :=
  qualifyingRecurrenceRelapseOrAggravationOfInjuryFromPersonalLiabilityPeriod &&
    !commissionAgreedToChargeObligationToFund && !favourableFinalJudgmentPreserved

def section574_1HasDeclaratoryStatus : Bool := true

def section574_2AssessmentPowerApplies
    (employerConsideredPersonallyLiable qualifyingRecurrenceRelapseOrAggravationFromLiabilityPeriod :
      Bool) : Bool :=
  employerConsideredPersonallyLiable && qualifyingRecurrenceRelapseOrAggravationFromLiabilityPeriod

def section574_2AssessmentPowerDeemedAlwaysHeld : Bool := true

def section574_2AssessmentUsesAdaptedSection343 (assessmentUnderSection574_2 : Bool) : Bool :=
  assessmentUnderSection574_2

def section575MedicalExpertsAppointmentRegulationContinues
    (completingProcessingOfClaimByPersonEntitledUnderPriorAsbestosisAndSilicosisAct : Bool) :
    Bool :=
  completingProcessingOfClaimByPersonEntitledUnderPriorAsbestosisAndSilicosisAct

inductive LegacyDiseaseRecurrenceRegime where
  | formerAsbestosisAndSilicosisAct
  | currentActWithSections556And557Adapted
  deriving DecidableEq

def section576ApplicableRecurrenceRegime
    (receivedIndemnityBeforeChapterThreeDivisionOneCommencement
      recurrenceRelapseOrAggravationAfterCommencement
      receivesSupplementaryIndemnityUnderFormerActAtEvent : Bool) :
    Option LegacyDiseaseRecurrenceRegime :=
  if receivedIndemnityBeforeChapterThreeDivisionOneCommencement &&
      recurrenceRelapseOrAggravationAfterCommencement then
    if receivesSupplementaryIndemnityUnderFormerActAtEvent then some .formerAsbestosisAndSilicosisAct
    else some .currentActWithSections556And557Adapted
  else none

inductive LegacyDiseaseBenefitRecipient where
  | permanentlyDisabledWorker (commissionOrBoardRecognizedAsbestosisOrSilicosis : Bool)
  | recipientAfterDeath (commissionOrBoardRecognizedDeathFromAsbestosisOrSilicosis : Bool)

def section577LegacyBenefitPreserved (recipient : LegacyDiseaseBenefitRecipient)
    (receivedApplicableBenefitBeforeChapterThreeCommencement obtainedByFraud
      _laterDecisionOrJudgmentDeniedRight : Bool) : Bool :=
  receivedApplicableBenefitBeforeChapterThreeCommencement && !obtainedByFraud &&
    match recipient with
    | .permanentlyDisabledWorker recognized | .recipientAfterDeath recognized => recognized

def section577CostChargedToEmployersOfAllUnits (qualifyingLegacyBenefit : Bool) : Bool :=
  qualifyingLegacyBenefit

def section577HasDeclaratoryStatus : Bool := true

inductive LegacyCompensationAppealSubject where
  | rightToCompensation
  | amountOfCompensation
  | degreeOfImpairmentOfEarningCapacity

inductive LegacyCompensationAppealSource where
  | formerWorkersCompensationActSection65
  | formerAsbestosisAndSilicosisActSection12

def section579SocialAffairsCommissionDivisionRetainsJurisdiction
    (_subject : LegacyCompensationAppealSubject) (_source : LegacyCompensationAppealSource) :
    Bool := true

def section580FormerClassificationRegulationGovernsContestation
    (classificationOrAssessmentMadeBeforeJanuary1_1986 forYearBefore1986 : Bool) : Bool :=
  classificationOrAssessmentMadeBeforeJanuary1_1986 && forYearBefore1986

def section581LegacyClassificationBoardRetainsFinalJurisdiction
    (boardEstablishedUnderOSHActSection171
      classificationOrAssessmentMadeBeforeJanuary1_1986 forYearBefore1986 : Bool) : Bool :=
  boardEstablishedUnderOSHActSection171 && classificationOrAssessmentMadeBeforeJanuary1_1986 &&
    forYearBefore1986

def section581CommissionMayChangeComposition (isContinuedClassificationBoard : Bool) : Bool :=
  isContinuedClassificationBoard

/-- Historical day inputs in sections 582–588 and 593 use YYYYMMDD. -/
def section582Sections522And545Apply (inspectorRenderedDecision : Bool) (decisionDay : Nat) :
    Bool :=
  inspectorRenderedDecision && decide (19850819 ≤ decisionDay)

inductive LegacyInspectorOrderAuthority where
  | oshActSection19
  | oshActChapterTen
  | oshActChapterElevenDivisionFive

def section583RegionalChiefRetainsReviewJurisdiction (_authority : LegacyInspectorOrderAuthority)
    (chiefAppointedUnderOSHActSection177 : Bool) (inspectorDecisionDay : Nat) : Bool :=
  chiefAppointedUnderOSHActSection177 && decide (inspectorDecisionDay < 19850819)

def section583CommissionMayAppointReplacementChief (neededToExerciseRetainedJurisdiction : Bool) :
    Bool :=
  neededToExerciseRetainedJurisdiction

def section584InspectionReviewOfficeRetainsJurisdiction
    (inspectionReviewOfficeEstablishedUnderOSHActSection171
      applicationReviewsRegionalChiefInspectorDecision : Bool) : Bool :=
  inspectionReviewOfficeEstablishedUnderOSHActSection171 &&
    applicationReviewsRegionalChiefInspectorDecision

def section584CommissionMayChangeComposition (isContinuedInspectionReviewOffice : Bool) : Bool :=
  isContinuedInspectionReviewOffice

def section585OshActSections227And228Apply (penaltyOrMeasureImposed : Bool) (impositionDay : Nat) :
    Bool :=
  penaltyOrMeasureImposed && decide (19850819 ≤ impositionDay)

def section587Section535HasEffectOn (date : Nat) : Bool :=
  decide (19810101 ≤ date)

def section588Section537HasEffectOn (date archivesActSection81Commencement : Nat) : Bool :=
  decide (19800313 ≤ date ∧ date < archivesActSection81Commencement)

def section589CnesstAdministers : Bool := true

def section590MinisterOfLabourResponsibleForApplication : Bool := true

def section592CurrentYearReviewBoardListRequirement
    (boardOfDirectorsDrewUpRequiredSection176_2Lists withinThreeMonthsOfAssent : Bool) : Bool :=
  boardOfDirectorsDrewUpRequiredSection176_2Lists && withinThreeMonthsOfAssent

inductive LegacyCommissionRegulationAuthority where
  | section454Paragraph3
  | oshActSection223Paragraph40_1

def section593CommissionMayMakeRegulation (_authority : LegacyCommissionRegulationAuthority)
    (makingDay : Nat) : Bool :=
  decide (makingDay < 19850819)

def section593RegulationEffectiveDay
    (governmentApproved orderAndFinalTextPublishedInGazette : Bool)
    (gazettePublicationDay : Nat) (laterDayFixedInOrder : Option Nat) : Option Nat :=
  if governmentApproved && orderAndFinalTextPublishedInGazette then
    some (max gazettePublicationDay (laterDayFixedInOrder.getD gazettePublicationDay))
  else none

end QuebecLaw.IndustrialAccidents
