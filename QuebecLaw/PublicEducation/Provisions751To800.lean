import Std

namespace QuebecLaw.PublicEducation.Provisions751To800

/-- I-13.3, s. 459.7. -/
def ministerialDecisionIntervention (verifiedApplicableVersion : Prop)
    (englishCentre commencementVerified statutoryTrigger ministerNotified responsePeriodExpired responseWithin15Days ministerSatisfied : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((englishCentre → commencementVerified) ∧ statutoryTrigger ∧ ministerNotified ∧ responsePeriodExpired ∧ (¬ responseWithin15Days ∨ ¬ ministerSatisfied))

/-- I-13.3, s. 460. -/
def certificationExemptionScope (verifiedApplicableVersion : Prop)
    (ministerDeterminedStudentOrClass ministerSetConditionsMet ruleConcernsStudiesOrPriorLearningCertification : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDeterminedStudentOrClass ∧ ministerSetConditionsMet ∧ ruleConcernsStudiesOrPriorLearningCertification)

/-- I-13.3, s. 461. -/
def ministerialCorePrograms (verifiedApplicableVersion : Prop)
    (preschoolPrograms compulsoryElementaryAndSecondaryPrograms listedElectivePrograms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (preschoolPrograms ∧ compulsoryElementaryAndSecondaryPrograms ∧ listedElectivePrograms)

/-- I-13.3, s. 461.1. -/
def fourYearOldPreschoolOrganization (verifiedApplicableVersion : Prop)
    (centresConsulted reachedAgeFourInPrecedingTwelveMonths referenceDatePrescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centresConsulted ∧ reachedAgeFourInPrecedingTwelveMonths ∧ referenceDatePrescribed)

/-- I-13.3, s. 462. -/
def approvedTeachingMaterialsScope (verifiedApplicableVersion : Prop)
    (forMinisterialStudyProgram vocationalTraining adultEducation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (forMinisterialStudyProgram ∧ ¬ vocationalTraining ∧ ¬ adultEducation)

/-- I-13.3, s. 463. -/
def ministerialElectiveAndVocationalLists (verifiedApplicableVersion : Prop)
    (listsElectiveSubjects listsVocationalPrograms assignsCredits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listsElectiveSubjects ∧ listsVocationalPrograms ∧ assignsCredits)

/-- I-13.3, s. 464. -/
def freeAccessToProgramsAndLists (verifiedApplicableVersion : Prop)
    (statutoryRecipient freeAccess : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryRecipient → freeAccess)

/-- I-13.3, s. 465. -/
def vocationalAdmissionConditions (verifiedApplicableVersion : Prop)
    (ministerialAdmissionConditions conformToBasicRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerialAdmissionConditions → conformToBasicRegulations)

/-- I-13.3, s. 466. -/
def unlistedAdultEducationExpenses (verifiedApplicableVersion : Prop)
    (unlistedCentre adultEducationExpense qualifyingForDirectMinisterialSubsidy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (unlistedCentre → adultEducationExpense → ¬ qualifyingForDirectMinisterialSubsidy)

/-- I-13.3, s. 467. -/
def unlistedVocationalProgramExpenses (verifiedApplicableVersion : Prop)
    (programUnlistedForCentre expenditureOnProgram qualifyingForMinisterialSubsidy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (programUnlistedForCentre → expenditureOnProgram → ¬ qualifyingForMinisterialSubsidy)

/-- I-13.3, s. 468. -/
def regionalProvincialInstitutionCreation (verifiedApplicableVersion : Prop)
    (qualifyingRegionalOrProvincialInstitution agreementWithEveryCentreConcerned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingRegionalOrProvincialInstitution ∧ agreementWithEveryCentreConcerned)

/-- I-13.3, s. 469. -/
def learningRecognitionCriteria (verifiedApplicableVersion : Prop)
    (ministerSetsCriteriaForLearningOutsideBasicRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerSetsCriteriaForLearningOutsideBasicRegulation)

/-- I-13.3, s. 470. -/
def examResultRevisionScope (verifiedApplicableVersion : Prop)
    (ministerImposedExam postExamErrorOrAmbiguity broughtToMinistersAttention aimsToAvoidUnduePenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerImposedExam ∧ postExamErrorOrAmbiguity ∧ broughtToMinistersAttention ∧ aimsToAvoidUnduePenalty)

/-- I-13.3, s. 471. -/
def awardOfficialCredentials (verifiedApplicableVersion : Prop)
    (qualifiesForPrescribedOrDeterminedCredential ministerAwards : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesForPrescribedOrDeterminedCredential → ministerAwards)

/-- I-13.3, s. 472. -/
def annualBudgetRulesApproval (verifiedApplicableVersion : Prop)
    (centresConsulted rulesEstablishedAnnually submittedToTreasuryBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centresConsulted ∧ rulesEstablishedAnnually ∧ submittedToTreasuryBoard)

/-- I-13.3, s. 473. -/
def nonresidentFeeBudgetRuleScope (verifiedApplicableVersion : Prop)
    (quebecNonresident serviceNotFreeUnderSection31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecNonresident ∧ serviceNotFreeUnderSection31)

/-- I-13.3, s. 473.1. -/
def budgetSubsidyAuthorization (verifiedApplicableVersion : Prop)
    (eligibleCentreOrMontrealCommittee satisfiesPrescribedOrMinisterialCriteria : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCentreOrMontrealCommittee ∧ satisfiesPrescribedOrMinisterialCriteria)

/-- I-13.3, s. 474. -/
def propertySubsidyConditions (verifiedApplicableVersion : Prop)
    (eligibleCentreOrMontrealCommittee ministerialConditionsMet statutoryPropertyGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCentreOrMontrealCommittee ∧ ministerialConditionsMet ∧ statutoryPropertyGround)

/-- I-13.3, s. 475. -/
def fiscalBalanceSubsidyAmount (verifiedApplicableVersion : Prop)
    (localNeeds schoolTaxProceeds subsidy : Int) : Prop :=
  verifiedApplicableVersion ∧ (subsidy = localNeeds - schoolTaxProceeds)

/-- I-13.3, s. 475.0.1. -/
def localNeedsReconciliationScope (verifiedApplicableVersion : Prop)
    (montrealIslandCentre : Prop) (taxPlusSubsidy localNeeds : Int) : Prop :=
  verifiedApplicableVersion ∧ (taxPlusSubsidy ≠ localNeeds ∧ ¬ (montrealIslandCentre ∧ localNeeds < taxPlusSubsidy))

/-- I-13.3, s. 475.1. -/
def montrealSubsidyRecipient (verifiedApplicableVersion : Prop)
    (montrealIslandCentre fiscalBalanceSubsidyOrRevenueLossCompensation paidToMontrealCommittee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (montrealIslandCentre → fiscalBalanceSubsidyOrRevenueLossCompensation → paidToMontrealCommittee)

/-- I-13.3, s. 475.2. -/
def schoolActivitySubsidyRule (verifiedApplicableVersion : Prop)
    (budgetRuleAllocatesSubsidy ministerConsidersFundsTwoActivitiesIncludingTransportPerCoveredStudent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (budgetRuleAllocatesSubsidy ∧ ministerConsidersFundsTwoActivitiesIncludingTransportPerCoveredStudent)

/-- I-13.3, s. 476. -/
def governmentSubsidyAuthorization (verifiedApplicableVersion : Prop)
    (eligibleCentreOrMontrealCommittee fundsVoted ministerialTermsMet statutoryPaymentPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCentreOrMontrealCommittee ∧ fundsVoted ∧ ministerialTermsMet ∧ statutoryPaymentPurpose)

/-- I-13.3, s. 477. -/
def subsidyWithholdingScope (verifiedApplicableVersion : Prop)
    (statutoryNoncompliance studentTransportationSubsidy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryNoncompliance ∧ ¬ studentTransportationSubsidy)

/-- I-13.3, s. 477.1. -/
def loanPrincipalSinkingFundScope (verifiedApplicableVersion : Prop)
    (loanSubsidizedUnder476 sumsIntendedForPrincipalRepayment managedByFinanceMinisterForSinkingFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (loanSubsidizedUnder476 ∧ sumsIntendedForPrincipalRepayment ∧ managedByFinanceMinisterForSinkingFund)

/-- I-13.3, s. 477.1.1. -/
def orderedImmovableTransferScope (verifiedApplicableVersion : Prop)
    (ministerRecommended governmentConsidersPublicInterestAndEffectiveManagement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerRecommended ∧ governmentConsidersPublicInterestAndEffectiveManagement)

/-- I-13.3, s. 477.1.2. -/
def transferOrderCompensation (verifiedApplicableVersion : Prop)
    (orderDeterminesWhetherPaid compensationPayable amountDetermined otherConditionsDetermined : Prop) : Prop :=
  verifiedApplicableVersion ∧ (orderDeterminesWhetherPaid ∧ (compensationPayable → amountDetermined) ∧ otherConditionsDetermined)

/-- I-13.3, s. 477.1.3. -/
def preRecommendationObservations (verifiedApplicableVersion : Prop)
    (writtenObservationsAllowed : Prop) (daysGranted : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenObservationsAllowed ∧ 30 ≤ daysGranted)

/-- I-13.3, s. 477.1.4. -/
def deedEndDate (verifiedApplicableVersion : Prop)
    (effectiveOnFollowingJulyFirst endsOnJune30 : Prop) (governmentDeterminedDate endDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((effectiveOnFollowingJulyFirst → endsOnJune30) ∧ (¬ effectiveOnFollowingJulyFirst → endDate + 1 = governmentDeterminedDate))

/-- I-13.3, s. 477.1.5. -/
def transferLandRegistrationNotice (verifiedApplicableVersion : Prop)
    (transferUnder47711 noticeStatesFacts describesImmovable sentToLandRegistrar : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferUnder47711 → noticeStatesFacts ∧ describesImmovable ∧ sentToLandRegistrar)

end QuebecLaw.PublicEducation.Provisions751To800
