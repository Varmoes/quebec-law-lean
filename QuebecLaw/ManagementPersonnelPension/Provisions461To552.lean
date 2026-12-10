namespace QuebecLaw.ManagementPersonnelPension.Provisions461To552

/-- Verify the governing statutory and regulatory versions and the relevant case.
    Numeric calendar dates are encoded as YYYYMMDD where used for comparisons. -/
structure Applicability where
  verified : Prop

inductive CommencementReference where
  | ordinary | conservatory | tourismCorporation
  deriving DecidableEq, Repr

/-- R-12.1, s. 396. -/
def transitionMembershipUnderOrder (scope : Applicability)
    (nonUnionizableMemberUnderR10Order orderMadeWithinStatutoryWindow : Prop) (orderEffectDay relevantDay : Nat) : Prop :=
  scope.verified ∧ (nonUnionizableMemberUnderR10Order ∧ orderMadeWithinStatutoryWindow ∧ orderEffectDay ≤ relevantDay)

/-- R-12.1, s. 397. -/
def deemedMembershipQualification (scope : Applicability)
    (retainedDecember2000SpecialTitleRights ceasedR10Before2001 timelyQualifyingScheduleIOrR10Employment : Prop) : Prop :=
  scope.verified ∧ (retainedDecember2000SpecialTitleRights ∧ ceasedR10Before2001 ∧ timelyQualifyingScheduleIOrR10Employment)

/-- R-12.1, s. 398. -/
def previousExemptDaysCountTowardLimit (scope : Applicability)
    (memberOfPlan pre2001ImmediateSection21ContributionExemption : Prop) (daysPreviouslyExempt newNoContributionDays countedDays : Nat) : Prop :=
  scope.verified ∧ (memberOfPlan ∧ pre2001ImmediateSection21ContributionExemption ∧ countedDays = daysPreviouslyExempt + newNoContributionDays)

/-- R-12.1, s. 399. -/
def transitionalContributionRate (scope : Applicability)
    (section41Covered noDifferentRateUnderSection174 : Prop) (relevantDate rateBasisPoints : Nat) : Prop :=
  scope.verified ∧ (section41Covered ∧ noDifferentRateUnderSection174 ∧ rateBasisPoints = (if relevantDate ≤ 20011231 then 100 else 450))

/-- R-12.1, s. 400. -/
def firstActuarialValuation (scope : Applicability)
    (firstValuationUnder171 dataFinalizedDecember311999 concernsThenCoveredEmployeesAndBeneficiaries : Prop) : Prop :=
  scope.verified ∧ (firstValuationUnder171 ∧ dataFinalizedDecember311999 ∧ concernsThenCoveredEmployeesAndBeneficiaries)

/-- R-12.1, s. 401. -/
def employeeFundContinuesAndEmployerBalanceTransfers (scope : Applicability)
    (employeesFundRetainsExistingCaisseFund employersDecember2000CoveredBalancePaidToSection176Fund : Prop) : Prop :=
  scope.verified ∧ (employeesFundRetainsExistingCaisseFund ∧ employersDecember2000CoveredBalancePaidToSection176Fund)

/-- R-12.1, s. 402. -/
def formerInterestRateStillApplies (scope : Applicability)
    (rateCannotYetBeDeterminedUnder189 : Prop) : Prop :=
  scope.verified ∧ (rateCannotYetBeDeterminedUnder189)

/-- R-12.1, s. 403. -/
def specialPurposeFundContinues (scope : Applicability)
    (establishedUnderSection190 isContinuationOfFormerDecember2000Fund : Prop) : Prop :=
  scope.verified ∧ (establishedUnderSection190 ∧ isContinuationOfFormerDecember2000Fund)

/-- R-12.1, s. 404. -/
def firstThreeYearPeriod (scope : Applicability)
    (governedByFormerTitleOnDecember311999 retiredWhileCoveredByFormerOrNewPlan : Prop) (retirementDate : Nat) : Prop :=
  scope.verified ∧ (governedByFormerTitleOnDecember311999 ∧ retiredWhileCoveredByFormerOrNewPlan ∧ 20000101 ≤ retirementDate ∧ retirementDate ≤ 20021231)

/-- R-12.1, s. 405. -/
def firstInstrumentMayOperateFromJanuary2001 (scope : Applicability)
    (firstRegulationOrOrderUnderEnumeratedAuthority explicitlyProvidesRetroactiveEffect : Prop) : Prop :=
  scope.verified ∧ (firstRegulationOrOrderUnderEnumeratedAuthority ∧ explicitlyProvidesRetroactiveEffect)

/-- R-12.1, s. 406. -/
def formerScheduleVIInterestApplies (scope : Applicability)
    (relevantActInterest : Prop) (periodDate : Nat) : Prop :=
  scope.verified ∧ (relevantActInterest ∧ periodDate < 20010801)

/-- R-12.1, s. 407. -/
def formerReturnToWorkRulesContinue (scope : Applicability)
    (pensionerUnderFormerTitleIV01 pensionableR10EmploymentDecember312000 employmentContinuedAfterThatDate : Prop) : Prop :=
  scope.verified ∧ (pensionerUnderFormerTitleIV01 ∧ pensionableR10EmploymentDecember312000 ∧ employmentContinuedAfterThatDate)

/-- R-12.1, s. 408. -/
def formerSection8516AppliesWithAdaptations (scope : Applicability)
    (managementPlanPensioner previouslyBenefitedFromR10TemporaryDivision coveredManagementOrR10PensionableEmployment : Prop) : Prop :=
  scope.verified ∧ (managementPlanPensioner ∧ previouslyBenefitedFromR10TemporaryDivision ∧ coveredManagementOrR10PensionableEmployment)

/-- R-12.1, s. 409. -/
def benefitContinuesUnderFormerTitle (scope : Applicability)
    (r10BenefitPaidBefore1997 ceasedBefore1997WhileNonUnionizable afterDecember311996 : Prop) : Prop :=
  scope.verified ∧ (r10BenefitPaidBefore1997 ∧ ceasedBefore1997WhileNonUnionizable ∧ afterDecember311996)

/-- R-12.1, s. 410. -/
def transferredBenefitContinuesUnderManagementPlan (scope : Applicability)
    (qualifyingCessation benefitPaidBefore2001 pensionCreditOrPaidUpAnnuity afterDecember312000 : Prop) : Prop :=
  scope.verified ∧ (qualifyingCessation ∧ benefitPaidBefore2001 ∧ ¬ pensionCreditOrPaidUpAnnuity ∧ afterDecember312000)

/-- R-12.1, s. 411. -/
def formerRulesAtCessationContinue (scope : Applicability)
    (qualifyingCessation R10BenefitPayable : Prop) : Prop :=
  scope.verified ∧ (qualifyingCessation ∧ R10BenefitPayable)

/-- R-12.1, s. 412. -/
def post1996ServiceCreditMovesToManagementPlan (scope : Applicability)
    (ceasedWithin1997Through2000 governedByFormerTitleIV01 serviceCreditedOrCountedUnderR10 atJanuary12001 : Prop) : Prop :=
  scope.verified ∧ (ceasedWithin1997Through2000 ∧ governedByFormerTitleIV01 ∧ serviceCreditedOrCountedUnderR10 ∧ atJanuary12001)

/-- R-12.1, s. 413. -/
def pre1997ServiceCreditMovesToManagementPlan (scope : Applicability)
    (ceasedBefore1997WhileNonUnionizable serviceCreditedOrCountedUnderR10 atJanuary12001 : Prop) : Prop :=
  scope.verified ∧ (ceasedBefore1997WhileNonUnionizable ∧ serviceCreditedOrCountedUnderR10 ∧ atJanuary12001)

/-- R-12.1, s. 414. -/
def formerSection32ExtendsToAffectedPeople (scope : Applicability)
    (personCoveredBySection410Through413 : Prop) : Prop :=
  scope.verified ∧ (personCoveredBySection410Through413)

/-- R-12.1, s. 415. -/
def transitionContributionDifference (scope : Applicability)
    (coveredFormerTitleToTitleIEmployee serviceIn1997Through2000 interestAccruesFromJuly1AtAnnualCompounding statutoryCaisseFundRouting : Prop) (hypotheticalTitleI actualContributions principalTransferred : Int) : Prop :=
  scope.verified ∧ (coveredFormerTitleToTitleIEmployee ∧ serviceIn1997Through2000 ∧ interestAccruesFromJuly1AtAnnualCompounding ∧ statutoryCaisseFundRouting ∧ principalTransferred = hypotheticalTitleI - actualContributions)

/-- R-12.1, s. 416. -/
def formerRegulationsContinue (scope : Applicability)
    (inForceUnderR10June202001 correspondingProvisionAndAdaptationsVerified replacedUnderCorrespondingProvision : Prop) : Prop :=
  scope.verified ∧ (inForceUnderR10June202001 ∧ correspondingProvisionAndAdaptationsVerified ∧ ¬ replacedUnderCorrespondingProvision)

/-- R-12.1, s. 417. -/
def formerCommissionDecisionDeemed (scope : Applicability)
    (commissionDecisionUnderR10 beforeJune212001 personSpouseOrSuccessorCovered contextRequiresDifferentTreatment : Prop) : Prop :=
  scope.verified ∧ (commissionDecisionUnderR10 ∧ beforeJune212001 ∧ personSpouseOrSuccessorCovered ∧ ¬ contextRequiresDifferentTreatment)

/-- R-12.1, s. 418. -/
def priorApprovalSupportsTransitionPowers (scope : Applicability)
    (coveredNewPowerWithR10Correspondence priorApprovalUnderR10Section137SecondParagraph committeeHasNotRuled : Prop) (relevantDate : Nat) : Prop :=
  scope.verified ∧ (coveredNewPowerWithR10Correspondence ∧ priorApprovalUnderR10Section137SecondParagraph ∧ committeeHasNotRuled ∧ 20010101 ≤ relevantDate)

/-- R-12.1, s. 419. -/
def alreadyFiledApplicationDeemed (scope : Applicability)
    (eligibleR10Application employeeOrBeneficiaryMovedFromR10ToManagementPlan applicableCorrespondingProvision : Prop) : Prop :=
  scope.verified ∧ (eligibleR10Application ∧ employeeOrBeneficiaryMovedFromR10ToManagementPlan ∧ applicableCorrespondingProvision)

/-- R-12.1, s. 420. -/
def runningTimeLimitContinues (scope : Applicability)
    (runningR10TimeLimit coveredTransfereeOrSpouseSuccessor continuedUnderApplicableProvision : Prop) (elapsedUnderR10 elapsedRecognized : Nat) : Prop :=
  scope.verified ∧ (runningR10TimeLimit ∧ coveredTransfereeOrSpouseSuccessor ∧ continuedUnderApplicableProvision ∧ elapsedRecognized = elapsedUnderR10)

/-- R-12.1, s. 421. -/
def formerTransferAgreementDeemed (scope : Applicability)
    (formerCommissionAgreementUnderR10Section158 replacementMadeUnderNewSection203 : Prop) : Prop :=
  scope.verified ∧ (formerCommissionAgreementUnderR10Section158 ∧ ¬ replacementMadeUnderNewSection203)

/-- R-12.1, s. 422. -/
def formerTemporaryMeasuresApply (scope : Applicability)
    (managementPlanMember mayUseMeasureAfterDecember2000 statutoryContinuationOrReviewRoute : Prop) : Prop :=
  scope.verified ∧ (managementPlanMember ∧ mayUseMeasureAfterDecember2000 ∧ statutoryContinuationOrReviewRoute)

/-- R-12.1, s. 423. -/
def formerMiscellaneousAndFinalRulesContinue (scope : Applicability)
    (appliedToR10BeforeJune212001 correspondingProvisionInNewAct : Prop) : Prop :=
  scope.verified ∧ (appliedToR10BeforeJune212001 ∧ ¬ correspondingProvisionInNewAct)

/-- R-12.1, s. 424. -/
def formerDeathBenefitUntilPensionPayable (scope : Applicability)
    (employeeDied qualifyingFormerR10Election titleIV01PensionNowPayable : Prop) : Prop :=
  scope.verified ∧ (employeeDied ∧ qualifyingFormerR10Election ∧ ¬ titleIV01PensionNowPayable)

/-- R-12.1, s. 425. -/
def justiceAppointmentReferenceDeemed (scope : Applicability)
    (appointedUnderT16Section158 beforeJune212001 deedIndicatesT16Section162Applies : Prop) : Prop :=
  scope.verified ∧ (appointedUnderT16Section158 ∧ beforeJune212001 ∧ deedIndicatesT16Section162Applies)

/-- R-12.1, s. 426. -/
def officeQuebecAmeriquesScheduleReferenceEffective (scope : Applicability)
    (isScheduleIReferenceIntroducedBy361 : Prop) (relevantDate : Nat) : Prop :=
  scope.verified ∧ (isScheduleIReferenceIntroducedBy361 ∧ 20001001 ≤ relevantDate)

/-- R-12.1, s. 427. -/
def section409Effect (scope : Applicability)
    (relevantDate : Nat) : Prop :=
  scope.verified ∧ (19970101 ≤ relevantDate)

/-- R-12.1, s. 428. -/
def section424Effect (scope : Applicability)
    (relevantDate : Nat) : Prop :=
  scope.verified ∧ (20000101 ≤ relevantDate)

/-- R-12.1, s. 429. -/
def formerLibraryScheduleName (scope : Applicability)
    (section20Of2001Chapter11InForce : Prop) : Prop :=
  scope.verified ∧ (¬ section20Of2001Chapter11InForce)

/-- R-12.1, s. 430. -/
def planCommencement (scope : Applicability)
    (referenceKind : CommencementReference) (relevantDate correspondingR10ReferenceCommencement : Nat) : Prop :=
  scope.verified ∧ (match referenceKind with | .ordinary => 20010101 ≤ relevantDate | .conservatory | .tourismCorporation => correspondingR10ReferenceCommencement ≤ relevantDate)

/-- R-12.1, s. 411. A qualifying later payment can use this plan even where
    former R-10 rules govern calculation. -/
def laterBenefitPayableUnderManagementPlan (scope : Applicability)
    (qualifyingCessation establishedUnderFormerTitleIV01 payableAfterJanuary12001
      pensionCreditOrPaidUpAnnuity : Prop) : Prop :=
  scope.verified ∧ qualifyingCessation ∧ establishedUnderFormerTitleIV01 ∧
    payableAfterJanuary12001 ∧ ¬ pensionCreditOrPaidUpAnnuity

/-- R-12.1, s. 412, second paragraph. O.C. 787-97, ss. 4–5 control the qualifying period. -/
def chapterIAppliesAfterIncompleteQualificationPeriod (scope : Applicability)
    (coveredPost1996Cohort former24MonthPeriodIncomplete atCessation holdsManagementEmployment : Prop) :
    Prop :=
  scope.verified ∧ coveredPost1996Cohort ∧ former24MonthPeriodIncomplete ∧
    atCessation ∧ holdsManagementEmployment

/-- R-12.1, s. 413. Earlier transferred credits move back when covered R-10
    participation and pensionable employment resume, with s. 178 applicable. -/
def laterReturnToR10RestoresService (scope : Applicability)
    (serviceCreditedOrCountedUnderFirstParagraph joinsR10AfterDecember2000
      startsPensionableEmployment : Prop) : Prop :=
  scope.verified ∧ serviceCreditedOrCountedUnderFirstParagraph ∧ joinsR10AfterDecember2000 ∧
    startsPensionableEmployment

/-- R-12.1, s. 416, second paragraph. Both prescribed orders are verified separately. -/
def namedFormerRegulationApplies (scope : Applicability)
    (withinOrder1863_83Or690_96 appliedToR10December312000 adaptedCorrespondingReference : Prop) :
    Prop :=
  scope.verified ∧ withinOrder1863_83Or690_96 ∧ appliedToR10December312000 ∧
    adaptedCorrespondingReference

end QuebecLaw.ManagementPersonnelPension.Provisions461To552
