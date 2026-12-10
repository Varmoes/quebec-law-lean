namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions526To627

/-- Verify the specific operative version, including historical provisions
    that continue to govern the claimant, pension or transaction. -/
structure Applicability where
  verified : Prop

inductive ArchiveLanguage where
  | fr | en
  deriving DecidableEq, Repr

inductive TemporaryRetirementCriterion where
  | factorEightyAt55 | age60 | factorNinety | age55
  deriving DecidableEq, Repr

def temporaryRetirementCriterionMet (criterion : TemporaryRetirementCriterion)
    (unitsPerYear ageUnits serviceUnits : Nat) : Prop :=
  match criterion with
  | .factorEightyAt55 => 55 * unitsPerYear ≤ ageUnits ∧ 80 * unitsPerYear ≤ ageUnits + serviceUnits
  | .age60 => 60 * unitsPerYear ≤ ageUnits
  | .factorNinety => 90 * unitsPerYear ≤ ageUnits + serviceUnits
  | .age55 => 55 * unitsPerYear ≤ ageUnits

inductive InterestPrincipalKind where
  | ordinary | redemption | qualifyingTransfer
  deriving DecidableEq, Repr

inductive RightsOverrideProvision where
  | section98 | section115_4 | other
  deriving DecidableEq, Repr

/-- R-10, s. 215.0.1. -/
def legacyNonUnionizableTitleApplies (scope : Applicability)
    (participatingNonUnionizableDecember311988 statutoryPriorMeasureCondition applicationRetirementAndCessationBeforeExpiry currentlyNonUnionizable coveredTransitionToUnionizable : Prop) : Prop :=
  scope.verified ∧ (participatingNonUnionizableDecember311988 ∧ statutoryPriorMeasureCondition ∧ applicationRetirementAndCessationBeforeExpiry ∧ (currentlyNonUnionizable ∨ coveredTransitionToUnionizable))

/-- R-10, s. 215.0.2. -/
def specialBenefitsLostOnReturn (scope : Applicability)
    (pensionerWithCoveredSpecialBenefits reemploymentUnderCoveredPlan electsBenefitsInsteadOfSalary : Prop) : Prop :=
  scope.verified ∧ (pensionerWithCoveredSpecialBenefits ∧ reemploymentUnderCoveredPlan ∧ ¬ electsBenefitsInsteadOfSalary)

/-- R-10, s. 215.0.3. -/
def legacyMeasureCommencementOrder (scope : Applicability)
    (coveredChapterMeasure governmentOrder : Prop) (monthsRetroactive : Nat) : Prop :=
  scope.verified ∧ (coveredChapterMeasure ∧ governmentOrder ∧ monthsRetroactive ≤ 3)

/-- R-10, s. 215.0.4. -/
def legacyNonUnionizableDecisionContestation (scope : Applicability)
    (decisionUnderTitle followsProcedureUnderAct : Prop) : Prop :=
  scope.verified ∧ (decisionUnderTitle ∧ followsProcedureUnderAct)

/-- R-10, s. 215.5.0.1. -/
def legacyFactorEightyPension (scope : Applicability)
    (nonUnionizableParticipantAtRetirement : Prop) (unitsPerYear ageUnits serviceUnits : Nat) : Prop :=
  scope.verified ∧ (nonUnionizableParticipantAtRetirement ∧ 0 < unitsPerYear ∧ 59 * unitsPerYear ≤ ageUnits ∧ 80 * unitsPerYear ≤ ageUnits + serviceUnits)

/-- R-10, s. 215.5.0.2. -/
def legacyOneThirdPercentReduction (scope : Applicability)
    (coveredSection33Branch underDecember1999Versions verifiedApplicableMonthCount : Prop) (months threeTimesReductionBasisPoints : Nat) : Prop :=
  scope.verified ∧ (coveredSection33Branch ∧ underDecember1999Versions ∧ verifiedApplicableMonthCount ∧ threeTimesReductionBasisPoints = 100 * months)

/-- R-10, s. 215.5.0.4. -/
def legacyPensionCreditReductionMonths (scope : Applicability)
    (coveredTitleCriteria : Prop) (pensionReduced : Bool) (pensionReductionMonths creditReductionMonths : Nat) : Prop :=
  scope.verified ∧ (coveredTitleCriteria ∧ creditReductionMonths = (if pensionReduced then pensionReductionMonths else 0))

/-- R-10, s. 215.5.0.5. -/
def pensionCreditOneThirdPercentReduction (scope : Applicability)
    (coveredSection92Credit : Prop) (months threeTimesReductionBasisPoints : Nat) : Prop :=
  scope.verified ∧ (coveredSection92Credit ∧ threeTimesReductionBasisPoints = 100 * months)

/-- R-10, s. 215.5.1. -/
def legacyUnreducedPensionAt60 (scope : Applicability)
    (nonUnionizableMember retiresUnderDecember1999Section33Paragraph4 participatingAtRetirement : Prop) (ageYears : Nat) : Prop :=
  scope.verified ∧ (nonUnionizableMember ∧ retiresUnderDecember1999Section33Paragraph4 ∧ participatingAtRetirement ∧ 60 ≤ ageYears)

/-- R-10, s. 215.6. -/
def legacyFundingTotal (scope : Applicability)
    (qualifyingBenefitsForNonUnionizableEmployees : Prop) (actual1987Through1989 counterfactual1987Through1989 actual1990 counterfactual1990 extraContributions1991And1992 totalFunding : Int) : Prop :=
  scope.verified ∧ (qualifyingBenefitsForNonUnionizableEmployees ∧ totalFunding = actual1987Through1989 - counterfactual1987Through1989 + (actual1990 - counterfactual1990) + extraContributions1991And1992)

/-- R-10, s. 215.7. -/
def legacyValuationJuly1995 (scope : Applicability)
    (valuationAsOfJuly11995 designatedActuaries section2156BenefitsAndFundingValued basicHealthInsuranceEmployerPaymentsIncluded : Prop) : Prop :=
  scope.verified ∧ (valuationAsOfJuly11995 ∧ designatedActuaries ∧ section2156BenefitsAndFundingValued ∧ basicHealthInsuranceEmployerPaymentsIncluded)

/-- R-10, s. 215.7.1. -/
def legacyHealthPremiumTransfer (scope : Applicability)
    (coveredMeasureBeneficiary stillCoveredByBasicHealthInsurance governmentFixedDate interestHandled : Prop) (employerPremium transferredPrincipal : Nat) : Prop :=
  scope.verified ∧ (coveredMeasureBeneficiary ∧ stillCoveredByBasicHealthInsurance ∧ governmentFixedDate ∧ interestHandled ∧ 2 * transferredPrincipal = employerPremium)

/-- R-10, s. 215.9. -/
def historicalCreditTransferCaps (scope : Applicability)
    (coveredSection2152ReductionForCredit86Or100Or104 : Prop) (preJuly1982Value laterValue preJulyTransfer laterTransfer : Nat) : Prop :=
  scope.verified ∧ (coveredSection2152ReductionForCredit86Or100Or104 ∧ 12 * preJulyTransfer ≤ 5 * preJuly1982Value ∧ 2 * laterTransfer ≤ laterValue)

/-- R-10, s. 215.9.1. -/
def equalFundShareForCreditTransfers (scope : Applicability)
    (coveredUnmadeReductionUnder215504Or215505 correctCreditAndEmployerFunds : Prop) (employeeShare employerShare : Nat) : Prop :=
  scope.verified ∧ (coveredUnmadeReductionUnder215504Or215505 ∧ correctCreditAndEmployerFunds ∧ employeeShare = employerShare)

/-- R-10, s. 215.10. -/
def historicalValuationTreatment (scope : Applicability)
    (withinSpecifiedBenefitAndFundingCategory : Prop) (valuationDate : Nat) (included : Prop) : Prop :=
  scope.verified ∧ (withinSpecifiedBenefitAndFundingCategory ∧ (valuationDate = 19901231 → ¬ included) ∧ (19901231 < valuationDate → included))

/-- R-10, s. 215.11. -/
def legacyTitleAdministration (scope : Applicability)
    (administeredByRetraiteQuebec : Prop) : Prop :=
  scope.verified ∧ (administeredByRetraiteQuebec)

/-- R-10, s. 215.11.1. -/
def nonUnionizable1997IncentiveApplies (scope : Applicability)
    (applicationReceivedByOctober101997 nonUnionizableMemberDecember311996 priorMeasureConditionMet qualifyingEarlierEmployerAgreementWaived ceasedAndRetiredBeforeOctober21997 : Prop) : Prop :=
  scope.verified ∧ (applicationReceivedByOctober101997 ∧ nonUnionizableMemberDecember311996 ∧ priorMeasureConditionMet ∧ qualifyingEarlierEmployerAgreementWaived ∧ ceasedAndRetiredBeforeOctober21997)

/-- R-10, s. 215.11.2. -/
def nonUnionizable1997ExtendedRetirement (scope : Applicability)
    (conditions1Through3Of215111Met eligibleBeforeOctober11997 retiredByOctober11997 timelyRedemptionApplication retiredByThirtyDaysAfterNewEstimate validLaterRegulatoryRoute : Prop) : Prop :=
  scope.verified ∧ (conditions1Through3Of215111Met ∧ eligibleBeforeOctober11997 ∧ (retiredByOctober11997 ∨ (timelyRedemptionApplication ∧ retiredByThirtyDaysAfterNewEstimate) ∨ validLaterRegulatoryRoute))

/-- R-10, s. 215.11.3. -/
def nonUnionizable1997Continuance (scope : Applicability)
    (beneficiaryAlreadyUsedMeasure stillWithinOctober11997Window chapterExceptionApplies : Prop) : Prop :=
  scope.verified ∧ (beneficiaryAlreadyUsedMeasure ∨ stillWithinOctober11997Window ∨ chapterExceptionApplies)

/-- R-10, s. 215.11.4. -/
def retirementMeasureDecisionContestation (scope : Applicability)
    (decisionUnderTitle followsPlanProcedure : Prop) : Prop :=
  scope.verified ∧ (decisionUnderTitle ∧ followsPlanProcedure)

/-- R-10, s. 215.11.5. -/
def nonUnionizable1997PensionCriteria (scope : Applicability)
    (nonUnionizableEmployee participatingAtRetirement : Prop) (unitsPerYear ageUnits serviceUnits : Nat) (criterion : TemporaryRetirementCriterion) : Prop :=
  scope.verified ∧ (nonUnionizableEmployee ∧ participatingAtRetirement ∧ 0 < unitsPerYear ∧ temporaryRetirementCriterionMet criterion unitsPerYear ageUnits serviceUnits)

/-- R-10, s. 215.11.6. -/
def nonUnionizable1997Reduction (scope : Applicability)
    (coveredCriterion3Or4 verifiedMonthsToFirstUnreducedCriterion : Prop) (months reductionBasisPoints : Nat) : Prop :=
  scope.verified ∧ (coveredCriterion3Or4 ∧ verifiedMonthsToFirstUnreducedCriterion ∧ reductionBasisPoints = 25 * months)

/-- R-10, s. 215.11.7. -/
def nonUnionizable1997DeathDeeming (scope : Applicability)
    (employeeCouldUseMeasure diedBeforeMeasureCeasedForEmployee : Prop) : Prop :=
  scope.verified ∧ (employeeCouldUseMeasure ∧ diedBeforeMeasureCeasedForEmployee)

/-- R-10, s. 215.11.8. -/
def nonUnionizableAdditionalBenefits (scope : Applicability)
    (qualifiesUnderApplicablePensionAmountProvision adaptedAdditionalBenefitRulesFollowed : Prop) (original amount8527 amount8528 total : Nat) : Prop :=
  scope.verified ∧ (qualifiesUnderApplicablePensionAmountProvision ∧ adaptedAdditionalBenefitRulesFollowed ∧ total = original + amount8527 + amount8528)

/-- R-10, s. 215.11.9. -/
def nonUnionizable1997Valuation (scope : Applicability)
    (committeeUnder1731Requested byDesignatedActuaries preparedByDecember311998 relevantCommitmentsAndBenefitsValued specifiedAdministrationAndIncentivesIncluded : Prop) : Prop :=
  scope.verified ∧ (committeeUnder1731Requested ∧ byDesignatedActuaries ∧ preparedByDecember311998 ∧ relevantCommitmentsAndBenefitsValued ∧ specifiedAdministrationAndIncentivesIncluded)

/-- R-10, s. 215.11.10. -/
def nonUnionizable1997ValuationShared (scope : Applicability)
    (coveredAdditionalCommitmentsAndBenefits : Prop) (employeeShare employerShare total : Nat) : Prop :=
  scope.verified ∧ (coveredAdditionalCommitmentsAndBenefits ∧ employeeShare = employerShare ∧ employeeShare + employerShare = total)

/-- R-10, s. 215.11.11. -/
def legacyCommissionAdministers (scope : Applicability)
    (administeredByNamedCommission : Prop) : Prop :=
  scope.verified ∧ (administeredByNamedCommission)

/-- R-10, s. 215.11.12. -/
def offsetChapterEligibility (scope : Applicability)
    (ceasedParticipationInListedPlan entitledReducedPension retirementNextDay : Prop) : Prop :=
  scope.verified ∧ (ceasedParticipationInListedPlan ∧ entitledReducedPension ∧ retirementNextDay)

/-- R-10, s. 215.11.13. -/
def participantOffsetPayment (scope : Applicability)
    (qualifiesUnder2151112 taxLimitsMet permittedSourceOfMoney actuarialCalculationAtRetirement : Prop) (paymentDaysAfterCessation amountPaid fullAmount : Nat) : Prop :=
  scope.verified ∧ (qualifiesUnder2151112 ∧ taxLimitsMet ∧ permittedSourceOfMoney ∧ actuarialCalculationAtRetirement ∧ paymentDaysAfterCessation ≤ 60 ∧ 0 < amountPaid ∧ amountPaid ≤ fullAmount)

/-- R-10, s. 215.11.14. -/
def employerOffsetPayment (scope : Applicability)
    (qualifiesUnder2151112 employerAppliesToRetraiteQuebec paidByPlanCessationDate : Prop) (employerPayment fullAmount : Nat) : Prop :=
  scope.verified ∧ (qualifiesUnder2151112 ∧ employerAppliesToRetraiteQuebec ∧ paidByPlanCessationDate ∧ employerPayment ≤ fullAmount)

/-- R-10, s. 215.11.15. -/
def offsetAddedToBenefit (scope : Applicability)
    (offsetUnder2151113Or2151114 appliedToPaymentsIndexingOrCredit appropriateAllocation : Prop) (oldBenefit offset newBenefit : Nat) : Prop :=
  scope.verified ∧ (offsetUnder2151113Or2151114 ∧ appliedToPaymentsIndexingOrCredit ∧ appropriateAllocation ∧ newBenefit = oldBenefit + offset)

/-- R-10, s. 215.11.16. -/
def offsetFundsRemitted (scope : Applicability)
    (paymentUnder2151113Or2151114 routedToCaisseFundOrRevenueFundAccordingToPlan : Prop) : Prop :=
  scope.verified ∧ (paymentUnder2151113Or2151114 → routedToCaisseFundOrRevenueFundAccordingToPlan)

/-- R-10, s. 215.11.17. -/
def rehiredPensionerOffsetTreatment (scope : Applicability)
    (coveredPensionerAndPensionableEmployment underlyingBenefitDiscontinued correspondingProportionalOffsetStops indexOrIncreaseWhenApplicable paymentResumes reinstatedWithRecomputedBenefit : Prop) : Prop :=
  scope.verified ∧ (coveredPensionerAndPensionableEmployment ∧ (underlyingBenefitDiscontinued → correspondingProportionalOffsetStops ∧ indexOrIncreaseWhenApplicable) ∧ (paymentResumes → reinstatedWithRecomputedBenefit))

/-- R-10, s. 215.11.18. -/
def reviewDoesNotRecalculateOffset (scope : Applicability)
    (reviewOfPensionInPayment amountAddedUnder2151113Or2151114 : Prop) : Prop :=
  scope.verified ∧ (reviewOfPensionInPayment ∧ amountAddedUnder2151113Or2151114)

/-- R-10, s. 215.11.19. -/
def offsetChapterDeathExclusion (scope : Applicability)
    (diedBeforeBenefitPayable : Prop) : Prop :=
  scope.verified ∧ (diedBeforeBenefitPayable)

/-- R-10, s. 215.12. -/
def specialMeasuresForRegulatedCategory (scope : Applicability)
    (coveredByRetraiteQuebecAdministeredPlan belongsToRegulatedCategory measureAppliesToCategory : Prop) : Prop :=
  scope.verified ∧ (coveredByRetraiteQuebecAdministeredPlan ∧ belongsToRegulatedCategory ∧ measureAppliesToCategory)

/-- R-10, s. 215.13. -/
def specialMeasureRegulationAuthority (scope : Applicability)
    (governmentRegulation statutoryHeadOfAuthority : Prop) : Prop :=
  scope.verified ∧ (governmentRegulation ∧ statutoryHeadOfAuthority)

/-- R-10, s. 215.14. -/
def specialMeasurePeriodDetermination (scope : Applicability)
    (governmentDetermination setsCommencementOrAnotherPeriod setsExpiry hasAlreadyUsedMeasure : Prop) : Prop :=
  scope.verified ∧ (governmentDetermination ∧ (setsCommencementOrAnotherPeriod ∨ (setsExpiry ∧ ¬ hasAlreadyUsedMeasure)))

/-- R-10, s. 215.15. -/
def specialMeasureFinancing (scope : Applicability)
    (coveredChapterMeasure financedInPrescribedMannerForApplicableCategory : Prop) : Prop :=
  scope.verified ∧ (coveredChapterMeasure → financedInPrescribedMannerForApplicableCategory)

/-- R-10, s. 215.16. -/
def specialMeasuresDecisionContestation (scope : Applicability)
    (retraiteQuebecDecisionUnderTitle followsProcedureForPlanConcerned : Prop) : Prop :=
  scope.verified ∧ (retraiteQuebecDecisionUnderTitle ∧ followsProcedureForPlanConcerned)

/-- R-10, s. 215.17. -/
def specialMeasureRegulationSafeguards (scope : Applicability)
    (allNamedCommitteesConsultedByRetraiteQuebec draftAndEffectsReportSubmitted : Prop) (daysBeforeAdoption monthsRetroactive : Nat) : Prop :=
  scope.verified ∧ (allNamedCommitteesConsultedByRetraiteQuebec ∧ draftAndEffectsReportSubmitted ∧ 30 ≤ daysBeforeAdoption ∧ monthsRetroactive ≤ 12)

/-- R-10, s. 215.18. -/
def specialMeasureAdministration (scope : Applicability)
    (retraiteQuebecAdministersTitle participantAffectedBySpecialMeasure measureTakenIntoAccountInPlanAdministration : Prop) : Prop :=
  scope.verified ∧ (retraiteQuebecAdministersTitle ∧ (participantAffectedBySpecialMeasure → measureTakenIntoAccountInPlanAdministration))

/-- R-10, s. 215.19. -/
def planAdministrationByRetraiteQuebec (scope : Applicability)
    (pensionPlanEstablishedUnderAct administeredByRetraiteQuebec : Prop) : Prop :=
  scope.verified ∧ (pensionPlanEstablishedUnderAct → administeredByRetraiteQuebec)

/-- R-10, s. 216. -/
def planClaimRequiresApplication (scope : Applicability)
    (applicationToRetraiteQuebec : Prop) : Prop :=
  scope.verified ∧ (applicationToRetraiteQuebec)

/-- R-10, s. 216.1. -/
def redemptionProposalSurvives (scope : Applicability)
    (acceptedBeforeSixtyDayExpiry lumpSumExigible lumpSumPaidBeforeExpiry : Prop) : Prop :=
  scope.verified ∧ (acceptedBeforeSixtyDayExpiry ∧ (lumpSumExigible → lumpSumPaidBeforeExpiry))

/-- R-10, s. 216.1.1. -/
def redemptionReviewSuspendsAcceptanceAndPayment (scope : Applicability)
    (reviewRequestedDuringValidity finalDecisionPending : Prop) : Prop :=
  scope.verified ∧ (reviewRequestedDuringValidity ∧ finalDecisionPending)

/-- R-10, s. 216.2. -/
def pre1990RedeemedBenefitCap (scope : Applicability)
    (serviceBefore1990 : Prop) (redeemedBenefit federalDefinedBenefitLimit : Nat) : Prop :=
  scope.verified ∧ (serviceBefore1990 → redeemedBenefit ≤ federalDefinedBenefitLimit)

/-- R-10, s. 216.3. -/
def absenceCreditRegulation (scope : Applicability)
    (applicableYearAndAbsenceCategory verifiedTypeAndTotalLimitsMet : Prop) : Prop :=
  scope.verified ∧ (applicableYearAndAbsenceCategory ∧ verifiedTypeAndTotalLimitsMet)

/-- R-10, s. 217. -/
def interestRuleUnderSchedules (scope : Applicability)
    (ordinaryUndefinedInterest compoundedAnnually scheduleVIRateForEachPeriod : Prop) : Prop :=
  scope.verified ∧ (ordinaryUndefinedInterest → compoundedAnnually ∧ scheduleVIRateForEachPeriod)

/-- R-10, s. 218. -/
def contributionInterestMultiplier (scope : Applicability)
    (section50Contribution ratePeriodThroughDecember311990 usedForR92Section71 : Prop) (rateBasisPoints tenTimesAppliedRate : Nat) : Prop :=
  scope.verified ∧ (section50Contribution ∧ ¬ usedForR92Section71 ∧ (ratePeriodThroughDecember311990 → tenTimesAppliedRate = 9 * rateBasisPoints) ∧ (¬ ratePeriodThroughDecember311990 → tenTimesAppliedRate = 10 * rateBasisPoints))

/-- R-10, s. 219. -/
def contributionInterestStart (scope : Applicability)
    (kind : InterestPrincipalKind) (startDate coveredYearMembershipMidpoint redemptionPaymentDate coveredTransferDate : Nat) : Prop :=
  scope.verified ∧ (startDate = (match kind with | .ordinary => coveredYearMembershipMidpoint | .redemption => redemptionPaymentDate | .qualifyingTransfer => coveredTransferDate))

/-- R-10, s. 220. -/
def scheduleAmendmentOrder (scope : Applicability)
    (governmentOrder authorizedSchedule simultaneousMatchingR121ScheduleIIAmendment : Prop) (isScheduleIOrII : Bool) (monthsRetroactive : Nat) : Prop :=
  scope.verified ∧ (governmentOrder ∧ authorizedSchedule ∧ monthsRetroactive ≤ 12 ∧ (isScheduleIOrII → simultaneousMatchingR121ScheduleIIAmendment))

/-- R-10, s. 221.1. -/
def legacyPregnancyLeaveCredit (scope : Applicability)
    (coveredLeaveDateAndHistory relevantBranchFirst : Prop) (creditedContributoryDays : Nat) : Prop :=
  scope.verified ∧ (coveredLeaveDateAndHistory ∧ (relevantBranchFirst → creditedContributoryDays ≤ 90) ∧ (¬ relevantBranchFirst → creditedContributoryDays ≤ 130))

/-- R-10, s. 222. -/
def inalienablePlanSum (scope : Applicability)
    (sumPaidOrReimbursedUnderTitleIOrIVThroughIV2 : Prop) : Prop :=
  scope.verified ∧ (sumPaidOrReimbursedUnderTitleIOrIVThroughIV2)

/-- R-10, s. 222.1. -/
def legacyElectionCancellation (scope : Applicability)
    (employee1986OrOfficer1988ElectionWindow r12Eligibility usedBeforeFormerMeasureExpiry : Prop) : Prop :=
  scope.verified ∧ (employee1986OrOfficer1988ElectionWindow ∧ r12Eligibility ∧ usedBeforeFormerMeasureExpiry)

/-- R-10, s. 223. -/
def planInformationDisclosureGate (scope : Applicability)
    (coveredInformation healthMinistryRecipient salaryOrContributionData revenueMinisterRecipient isPaymentToContributor neededForRecipientActs accessAct67Through68Complied : Prop) : Prop :=
  scope.verified ∧ (coveredInformation ∧ ((healthMinistryRecipient ∧ ¬ salaryOrContributionData) ∨ (revenueMinisterRecipient ∧ isPaymentToContributor)) ∧ (neededForRecipientActs → accessAct67Through68Complied))

/-- R-10, s. 223.1. -/
def specifiedRightsOverrideScope (scope : Applicability)
    (quebecCharterSection10 constitutionSection15 : Prop) (planSection : RightsOverrideProvision) : Prop :=
  scope.verified ∧ ((quebecCharterSection10 ∨ constitutionSection15) ∧ (planSection = .section98 ∨ planSection = .section115_4))

/-- R-10, s. 224. -/
def formerScheduleDesignationsContinue (scope : Applicability)
    (includedInFormerScheduleIIOrIIIBeforeJuly1983 samePurpose : Prop) : Prop :=
  scope.verified ∧ (includedInFormerScheduleIIOrIIIBeforeJuly1983 ∧ samePurpose)

/-- R-10, s. 225. -/
def historicalAgreementDeemedUnder158 (scope : Applicability)
    (coveredR10R11OrR12Agreement before1983Chapter24Changes : Prop) : Prop :=
  scope.verified ∧ (coveredR10R11OrR12Agreement ∧ before1983Chapter24Changes)

/-- R-10, s. 226. -/
def january1984ContributionRevision (scope : Applicability)
    (coveredPlan onJanuary11984 usesDecember311981ActuarialValuation : Prop) : Prop :=
  scope.verified ∧ (coveredPlan ∧ onJanuary11984 ∧ usesDecember311981ActuarialValuation)

/-- R-10, s. 227. -/
def successorCommissionAcquiresRightsAndObligations (scope : Applicability)
    (itemIsFormerCommissionRightOrObligation : Prop) : Prop :=
  scope.verified ∧ (itemIsFormerCommissionRightOrObligation)

/-- R-10, s. 228. -/
def formerChairAndViceChairContinue (scope : Applicability)
    (heldFormerChairOrDeputyOffice : Prop) : Prop :=
  scope.verified ∧ (heldFormerChairOrDeputyOffice)

/-- R-10, s. 229. -/
def formerCommissionIdentificationMayBeUsed (scope : Applicability)
    (documentPreparedWithFormerName replacedWithNewName : Prop) : Prop :=
  scope.verified ∧ (documentPreparedWithFormerName ∧ ¬ replacedWithNewName)

/-- R-10, s. 230. -/
def formerCommissionMembersTemporarilyServe (scope : Applicability)
    (appointedUnderPreJuly1983Section17 newCommitteeEstablished : Prop) : Prop :=
  scope.verified ∧ (appointedUnderPreJuly1983Section17 ∧ ¬ newCommitteeEstablished)

/-- R-10, s. 231. -/
def earlierDecisionAppealContinues (scope : Applicability)
    (formerSection142ReexaminationDecision formerSection143ReviewApplied : Prop) : Prop :=
  scope.verified ∧ (formerSection142ReexaminationDecision ∧ formerSection143ReviewApplied)

/-- R-10, s. 232. -/
def supplementalPlanCessationRule (scope : Applicability)
    (cessationInCoveredEmployment afterJune301983 formerSection14CircumstancesMet : Prop) : Prop :=
  scope.verified ∧ (cessationInCoveredEmployment ∧ (afterJune301983 ∨ formerSection14CircumstancesMet))

/-- R-10, s. 233.1. -/
def legacyRedemptionRuleContinues (scope : Applicability)
    (acceptedProposalBeforeJune12001 applicableHistoricalProvision ordinaryOrManagementPersonnelRoute : Prop) : Prop :=
  scope.verified ∧ (acceptedProposalBeforeJune12001 ∧ applicableHistoricalProvision ∧ ordinaryOrManagementPersonnelRoute)

/-- R-10, s. 234. -/
def pre2010ComputationalProvisions (scope : Applicability)
    (qualifyingEmployeePensionAndHistoricalEvent qualifyingSpousePensionWithNoEarlierGrant : Prop) : Prop :=
  scope.verified ∧ (qualifyingEmployeePensionAndHistoricalEvent ∨ qualifyingSpousePensionWithNoEarlierGrant)

/-- R-10, s. 235. -/
def section81HistoricalEffect (scope : Applicability)
    (relevantDate : Nat) : Prop :=
  scope.verified ∧ (19730701 ≤ relevantDate)

/-- R-10, s. 236. -/
def historicOverdeductionRecovery (scope : Applicability)
    (applicationReceivedAfterJune301983 coveredOverdeductionDueOnOrAfterJuly11983 : Prop) : Prop :=
  scope.verified ∧ (applicationReceivedAfterJune301983 ∧ coveredOverdeductionDueOnOrAfterJuly11983)

/-- R-10, s. 236.1. -/
def deemedHistoricalParticipationCessation (scope : Applicability)
    (ceasedEmployeeStatus whileOutOfPensionableService ceasedParticipationBefore1989 : Prop) (employeeStatusEndDay deemedCessationDay : Nat) : Prop :=
  scope.verified ∧ (ceasedEmployeeStatus ∧ whileOutOfPensionableService ∧ ceasedParticipationBefore1989 ∧ deemedCessationDay = employeeStatusEndDay)

/-- R-10, s. 236.2. -/
def pre1989RefundAndPensionRulesContinue (scope : Applicability)
    (employeeStatusCeasedBeforeJanuary11989 : Prop) : Prop :=
  scope.verified ∧ (employeeStatusCeasedBeforeJanuary11989)

/-- R-10, s. 236.5. -/
def pre1991RulesContinue (scope : Applicability)
    (planCeasedForEmployeeBefore1991 employeeDiedBefore1991 : Prop) : Prop :=
  scope.verified ∧ (planCeasedForEmployeeBefore1991 ∨ employeeDiedBefore1991)

/-- R-10, s. 237. -/
def responsibleMinisterDesignation (scope : Applicability)
    (governmentDesignatedResponsibleMinister : Prop) : Prop :=
  scope.verified ∧ (governmentDesignatedResponsibleMinister)

/-- R-10, s. 215.0.2. The pensioner who retains covered benefits forgoes salary. -/
def specialBenefitsRetainedWithoutSalary (scope : Applicability)
    (qualifyingRetiredEmployee electsToRetainBenefits waivesEmploymentSalary : Prop) : Prop :=
  scope.verified ∧ qualifyingRetiredEmployee ∧ electsToRetainBenefits ∧ waivesEmploymentSalary

/-- R-10, s. 215.6. Exact scale equations, with any rounding supplied outside the model. -/
def legacyContributionComponents (scope : Applicability)
    (employee1990 employer1990 employee1991 extra1991 employee1992 extra1992 : Nat) : Prop :=
  scope.verified ∧ employer1990 * 10000 = employee1990 * 7345 ∧
    extra1991 * 10000 = employee1991 * 1009 ∧ extra1992 * 10000 = employee1992 * 602

/-- R-10, s. 215.9. FR uses “à raison de 30%”; EN says “up to 30%”.
    Applicability must be verified before selecting the archived reading. -/
def historicalEmployeeTransferShare (scope : Applicability) (edition : ArchiveLanguage)
    (employeeFundDraw totalActuarialValue : Nat) : Prop :=
  scope.verified ∧
    (match edition with
    | .fr => 100 * employeeFundDraw = 30 * totalActuarialValue
    | .en => 100 * employeeFundDraw ≤ 30 * totalActuarialValue)

/-- R-10, s. 216. Even absent application, pay by age-71 year-end, or from retirement
    where pensionable employment continues on that year-end date. -/
def age71PaymentTiming (scope : Applicability) (benefitPayable : Prop)
    (stillPensionablyEmployedAtYearEnd : Bool) (age71YearEnd retirementDay paymentDay : Nat) :
    Prop :=
  scope.verified ∧ benefitPayable ∧
    (if stillPensionablyEmployedAtYearEnd then paymentDay = retirementDay
      else paymentDay ≤ age71YearEnd)

/-- R-10, s. 216.1. Assessed separately for unpaid service under instalments. -/
def unpaidRedemptionServiceDeemedNeverApplied (scope : Applicability)
    (installmentOverdue noticeFromRetraiteQuebec unpaidAfterThirtyDays : Prop) : Prop :=
  scope.verified ∧ installmentOverdue ∧ noticeFromRetraiteQuebec ∧ unpaidAfterThirtyDays

/-- R-10, s. 217. Unless otherwise provided, use the rate in force the day
    before the relevant period begins. -/
def scheduleVIIInterestReferenceDate (scope : Applicability)
    (noContraryRateRule : Prop) (referenceDay periodBegins : Nat) : Prop :=
  scope.verified ∧ noContraryRateRule ∧ referenceDay + 1 = periodBegins

/-- R-10, s. 223.1. The section 98 dates differ by the overridden instrument. -/
def section98RightsOverrideDate (scope : Applicability)
    (againstQuebecCharterSection10 : Bool) (relevantDate : Nat) : Prop :=
  scope.verified ∧ (if againstQuebecCharterSection10 then 19750627 else 19850417) ≤ relevantDate

end QuebecLaw.GovernmentEmployeesRetirement.Provisions526To627
