import Std.Internal.Rat

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions211To315

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-10, s. 85.2. Models the excess-over-three-percent index increase for qualifying section 85.1 service credited for a section 85.3 year. -/
def teachingServiceIndexIncrease (law : Applicability)
    (serviceCoveredByBothSections : Prop)
    (indexIncrease increase : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceCoveredByBothSections ∧ increase = (if 3/100 < indexIncrease then indexIncrease - 3/100 else 0))

/-- R-10, s. 85.3. Classifies the recognized reasons for leaving participation. -/
def qualifyingDepartureReason (law : Applicability)
    (marriage maternity pregnancy delivery adoption recognizedByJudgment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (marriage ∨ maternity ∨ pregnancy ∨ delivery ∨ (adoption ∧ recognizedByJudgment))

/-- R-10, s. 85.4. Models the December 31 adjustment of the statutory sum. -/
def annualTeachingCreditCharge (law : Applicability)
    (oldCharge scheduleRate newCharge : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (newCharge = oldCharge * (1 + scheduleRate))

/-- R-10, s. 85.5. Models the index increase exceeding three percent. -/
def section853IndexRate (law : Applicability)
    (pensionIndex rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rate = (if 3/100 < pensionIndex then pensionIndex - 3/100 else 0))

/-- R-10, s. 85.5.1. Models the baseline employee exclusions and agreement duration. -/
def reducedWorkAgreementPeriod (law : Applicability)
    (seasonal casual priorUse : Prop)
    (years : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ seasonal ∧ ¬ casual ∧ ¬ priorUse ∧ 1 ≤ years ∧ years ≤ 5)

/-- R-10, s. 85.5.1.1. Models the employment condition and writing deadline for each extension. -/
def extensionWritingDeadline (law : Applicability)
    (employmentAllows agreedInWriting : Prop)
    (monthsBeforeEnd : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentAllows ∧ agreedInWriting ∧ 6 < monthsBeforeEnd)

/-- R-10, s. 85.5.2. Models the ordinary deduction using the no-agreement counterfactual. -/
def ordinaryEmployerDeduction (law : Applicability)
    (ordinaryDeduction actualDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (actualDeduction = ordinaryDeduction)

/-- R-10, s. 85.5.3. Selects the classified pensionable salary basis for covered time. -/
def coveredPensionableSalary (law : Applicability)
    (insuranceApplies : Bool)
    (ordinarySalary insuredCounterfactual salary : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (salary = if insuranceApplies then insuredCounterfactual else ordinarySalary)

/-- R-10, s. 85.5.4. Models the trigger and prescribed recalculation requirement. -/
def failedAgreementRecalculation (law : Applicability)
    (regulatedNullity regulatedTermination prescribedRecalculation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((regulatedNullity ∨ regulatedTermination) ∧ prescribedRecalculation)

/-- R-10, s. 85.5.5. Bounds the extent of authorized retroactive effect of regulations under this division. -/
def regulationRetroactiveWindow (law : Applicability)
    (monthsBeforeMaking : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthsBeforeMaking ≤ 12)

/-- R-10, s. 85.6. Models the first-paragraph early retirement eligibility route. -/
def initialEarlyRetirementEligibility (law : Applicability)
    (age : Nat)
    (twoServiceYears memberAt1986Cutoff priorMeasuresBar retiredBy1990Cutoff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (62 ≤ age ∧ age < 65 ∧ twoServiceYears ∧ memberAt1986Cutoff ∧ ¬ priorMeasuresBar ∧ retiredBy1990Cutoff)

/-- R-10, s. 85.7. Models addition of the amount of the actuarial reduction. -/
def replacementOfActuarialReduction (law : Applicability)
    (retired entitledToReducedPension : Prop)
    (reduction addition : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (retired ∧ entitledToReducedPension ∧ addition = reduction)

/-- R-10, s. 85.9. Models the entitlement to acquired pension credit without actuarial reduction. -/
def creditWithoutReduction (law : Applicability)
    (acquiredCredit : Prop)
    (credit payable : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredCredit ∧ payable = credit)

/-- R-10, s. 85.10. Models ordinary annual indexing of the section 85.7 addition. -/
def ordinaryAdditionIndexRate (law : Applicability)
    (ordinaryAnnualAdjustment : Prop)
    (pensionIndex rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryAnnualAdjustment ∧ rate = (if 3/100 < pensionIndex then pensionIndex - 3/100 else 0))

/-- R-10, s. 85.13. Models exclusion of the section 85.7 addition from the spouse calculation. -/
def survivorCalculationBeforePayability (law : Applicability)
    (deathBeforePayability section43Or431Calculation excludesSection857 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deathBeforePayability ∧ section43Or431Calculation ∧ excludesSection857)

/-- R-10, s. 85.14. Models eligibility routes 1 to 3 once the division applies. -/
def normalAgeOrServiceRoutes (law : Applicability)
    (age serviceYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (65 ≤ age ∨ 35 ≤ serviceYears ∨ (62 ≤ age ∧ 10 ≤ serviceYears))

/-- R-10, s. 85.14.1. Models the application route for a pension when membership ends. -/
def pensionAfterMembershipEnds (law : Applicability)
    (age daysAfterEnd : Nat)
    (ceasedMember noOtherEligibility applied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedMember ∧ noOtherEligibility ∧ 55 ≤ age ∧ applied ∧ daysAfterEnd ≤ 180)

/-- R-10, s. 85.15. Models the monthly rate for section 85.14 routes 4 and 5. -/
def monthlyReductionIn1987Routes (law : Applicability)
    (coveredRoute : Prop)
    (wholeMonths : Nat)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRoute ∧ rate = (mkRat (Int.ofNat wholeMonths) 1)/200)

/-- R-10, s. 85.17. Models the baseline sunset and existing-user saving. -/
def ordinaryDivisionSunset (law : Applicability)
    (beforeSeptember1992 previousUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeSeptember1992 ∨ previousUse)

/-- R-10, s. 85.18. Classifies the two categories of benefit entering the actuarial valuation. -/
def valuationBenefitScope (law : Applicability)
    (divisionIII otherThan859 divisionIV incrementalIV : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((divisionIII ∧ otherThan859) ∨ (divisionIV ∧ incrementalIV))

/-- R-10, s. 85.19. Models the designation and valuation deadline. -/
def designatedValuationDeadline (law : Applicability)
    (designatedActuaries completedByJanuary1992 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedActuaries ∧ completedByJanuary1992)

/-- R-10, s. 85.19.1. Models the one-half premium principal transferred between the funds. -/
def premiumTransferPrincipal (law : Applicability)
    (employerPremium principal : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (principal = employerPremium/2)

/-- R-10, s. 85.20. Classifies sources included in the actuarial value. -/
def eligibleActuarialBenefitSources (law : Applicability)
    (divisionIII outside859FirstParagraph divisionIV incrementalIV : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((divisionIII ∧ outside859FirstParagraph) ∨ (divisionIV ∧ incrementalIV))

/-- R-10, s. 85.21. Models the limitation to unionized employee matters. -/
def restrictedFundingScope (law : Applicability)
    (unionizedContributions employerAmountsForUnionized valuationForUnionized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unionizedContributions ∨ employerAmountsForUnionized ∨ valuationForUnionized)

/-- R-10, s. 85.22. Models the threshold classification and receipt deadline. -/
def applicationDeadline1997 (law : Applicability)
    (potentiallyUnionized applicationReceivedByJuly11 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (potentiallyUnionized ∧ applicationReceivedByJuly11)

/-- R-10, s. 85.23. Models the threshold for the special later-exit route. -/
def preJulyEligibilityForLaterExit (law : Applicability)
    (conditionsOneThroughThree eligibleBeforeJuly2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conditionsOneThroughThree ∧ eligibleBeforeJuly2)

/-- R-10, s. 85.24. Models the July 2 baseline sunset and existing-user saving using a classified date. -/
def baseline1997Sunset (law : Applicability)
    (beforeEnd previousUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeEnd ∨ previousUse)

/-- R-10, s. 85.25. Models ordinary routes 1 and 2 to the temporary pension. -/
def ageAndServicePensionRoutes (law : Applicability)
    (potentiallyUnionized : Prop)
    (age serviceYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (potentiallyUnionized ∧ ((50 ≤ age ∧ 80 ≤ age + serviceYears) ∨ 60 ≤ age))

/-- R-10, s. 85.26. Models the monthly reduction rate for the two enumerated section 85.25 routes. -/
def retirementReductionRate (law : Applicability)
    (coveredRoute : Prop)
    (monthsToNearestUnreducedDate : Nat)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRoute ∧ rate = (mkRat (Int.ofNat monthsToNearestUnreducedDate) 1)/400)

/-- R-10, s. 85.27. Models the first-paragraph pension addition formula. -/
def additionForPaidUpAnnuityYears (law : Applicability)
    (averageSalary qualifyingYears addition : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (addition = 11/1000 * averageSalary * qualifyingYears)

/-- R-10, s. 85.28. Models the additional pension amount below age 65. -/
def temporaryPensionAddition (law : Applicability)
    (age : Nat)
    (qualifyingYears amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (age < 65 ∧ amount = 230 * qualifyingYears)

/-- R-10, s. 85.29. Classifies amounts subject to section 85.26. -/
def addedAmountsSubjectToReduction (law : Applicability)
    (firstParagraph8527 section8528 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstParagraph8527 ∨ section8528)

/-- R-10, s. 85.30. Models the source categories deemed acquired after June 30, 1982. -/
def additionalAmountsDeemedPost1982 (law : Applicability)
    (firstParagraph8527 orSection8528 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstParagraph8527 ∨ orSection8528)

/-- R-10, s. 85.31. Models both exclusions of the section 85.28 amount. -/
def temporaryAdditionExcludedFromSurvivorCalculation (law : Applicability)
    (section8528Amount excludedFromReduction excludedFromSurvivor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section8528Amount ∧ excludedFromReduction ∧ excludedFromSurvivor)

/-- R-10, s. 85.32. Models the first-paragraph spouse calculation date. -/
def deemedRetirementAtDeath (law : Applicability)
    (eligible deathBeforeMeasuresEnd : Prop)
    (deathDate deemedRetirementDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ deathBeforeMeasuresEnd ∧ deemedRetirementDate = deathDate)

/-- R-10, s. 85.33. Models request, designated actuaries and deadline. -/
def actuarialValuationRequest (law : Applicability)
    (requestedByCommittee designatedActuaries preparedByOctober1998 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requestedByCommittee ∧ designatedActuaries ∧ preparedByOctober1998)

/-- R-10, s. 85.34. Shares the classified statutory aggregate equally between employees and employers. -/
def equalActuarialShares (law : Applicability)
    (planCommitments planBenefits teachersCommitments civilServiceCommitments
      certainTeachersCommitments employeeShare employerShare : Rat) : Prop :=
  let aggregate := planCommitments + planBenefits + teachersCommitments +
    civilServiceCommitments + certainTeachersCommitments
  law.verifiedArchivedApplicability ∧ employeeShare = aggregate / 2 ∧ employerShare = aggregate / 2

/-- R-10, s. 85.35. Models the temporal condition for this division's application. -/
def preJuly2011RedemptionScope (law : Applicability)
    (creditUnderDivision applicationReceivedBeforeJuly2011 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnderDivision ∧ applicationReceivedBeforeJuly2011)

/-- R-10, s. 86. Models the baseline prior-plan membership exclusion. -/
def pastServicePriorMembershipThreshold (law : Applicability)
    (priorPlanMembership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ priorPlanMembership)

/-- R-10, s. 88. Models the annual pension credit formula using classified salary and QPP maximum. -/
def annualServiceCredit (law : Applicability)
    (annualSalary annualMaximum amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = annualSalary/50 - 7/1000 * (if annualSalary < annualMaximum then annualSalary else annualMaximum))

/-- R-10, s. 89. Models the default increase trigger. -/
def availableSumsCreditIncrease (law : Applicability)
    (sumsAvailable committeeProvidesOtherwise : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sumsAvailable ∧ ¬ committeeProvidesOtherwise)

/-- R-10, s. 90. Models the date used in computing premiums. -/
def premiumDeemedPayableDate (law : Applicability)
    (purchaseDate birthday65 deemedDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedDate = max purchaseDate birthday65)

/-- R-10, s. 91. Models the default commencement of the life annuity. -/
def defaultLifeAnnuityStart (law : Applicability)
    (retiredAtOtherAge : Bool)
    (retirementDate birthday65 payableFrom : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (payableFrom = if retiredAtOtherAge then retirementDate else birthday65)

/-- R-10, s. 92. Models the ordinary reduction of one-half percent per month before age 65. -/
def earlyCreditReduction (law : Applicability)
    (wholeMonths : Nat)
    (base reduced : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (reduced = base * (1 - (mkRat (Int.ofNat wholeMonths) 1)/200))

/-- R-10, s. 93. Models the ordinary increase of three-quarters percent per month. -/
def lateCreditIncrease (law : Applicability)
    (wholeMonths : Nat)
    (base increased : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (increased = base * (1 + 3 * (mkRat (Int.ofNat wholeMonths) 1)/400))

/-- R-10, s. 94. Classifies an agreement subject in principle to sections 90–93 with necessary modifications. -/
def transferAgreementDefaultRules (law : Applicability)
    (agreementUnder158 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementUnder158)

/-- R-10, s. 95. Models use of accrued leave with employer payment. -/
def sickLeavePaymentOption (law : Applicability)
    (accumulatedSickLeave employerPaysAllOrPart : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (accumulatedSickLeave ∧ employerPaysAllOrPart)

/-- R-10, s. 98. Models the baseline election and prior-service condition with contributions retained. -/
def electingEmployeePriorCredit (law : Applicability)
    (validElection previousServiceCredited noRefund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validElection ∧ previousServiceCredited ∧ noRefund)

/-- R-10, s. 99. Classifies events invoking prior plan entitlement provisions. -/
def preTransferPlanEntitlementEvents (law : Applicability)
    (disability death cessationOfEmployment cessationOfParticipation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (disability ∨ death ∨ cessationOfEmployment ∨ cessationOfParticipation)

/-- R-10, s. 100. Models the prior-service and duration threshold. -/
def underFifteenYearsCreditThreshold (law : Applicability)
    (priorCreditUnderRelevantProvision : Prop)
    (serviceYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorCreditUnderRelevantProvision ∧ serviceYears < 15)

/-- R-10, s. 100.1. Models one route applying the division to a previously obtained credit. -/
def timelyPollScope (law : Applicability)
    (creditObtainedThroughPoll pollBeforeJuly2011 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditObtainedThroughPoll ∧ pollBeforeJuly2011)

/-- R-10, s. 101. Models the poll-based gateway for participating employees. -/
def qualifyingPollParticipants (law : Applicability)
    (pollUnderRelevantSection becameMemberFollowingPoll : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pollUnderRelevantSection ∧ becameMemberFollowingPoll)

/-- R-10, s. 102. Models the prerequisite transfer of accumulated funds excluding voluntary additional contributions. -/
def fundsTransferPrerequisite (law : Applicability)
    (allNonVoluntaryFundsTransferred : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allNonVoluntaryFundsTransferred)

/-- R-10, s. 103. Classifies credits for qualified application of sections 90–93. -/
def applicationOfCreditTimingRules (law : Applicability)
    (creditUnder101 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnder101)

/-- R-10, s. 104. Models the fewer-than-15-years gateway. -/
def supplementalServiceCreditThreshold (law : Applicability)
    (creditedUnder101 : Prop)
    (years : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnder101 ∧ years < 15)

/-- R-10, s. 105. Models application of accrued funds to acquire credit. -/
def definedContributionFundUse (law : Applicability)
    (definedContributionPlan accruedEmployeeFundsAppliedToCredit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedContributionPlan ∧ accruedEmployeeFundsAppliedToCredit)

/-- R-10, s. 106. Models preservation of the classified best- or last-years salary basis. -/
def supplementalSalaryBasis (law : Applicability)
    (selectedBestOrLastYears creditUsesSameBasis : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (selectedBestOrLastYears ∧ creditUsesSameBasis)

/-- R-10, s. 107. Models continuation of prior indexing outside the adjustment period. -/
def supplementalIndexingCarryOver (law : Applicability)
    (oldPlanIndexed section103AdjustmentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (oldPlanIndexed ∧ ¬ section103AdjustmentPeriod)

/-- R-10, s. 108. Models the unfunded-liability gateway. -/
def unfundedLiabilityConditions (law : Applicability)
    (governmentNotSignatory classifiedUnfundedLiability notAmortizedAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentNotSignatory ∧ classifiedUnfundedLiability ∧ notAmortizedAsRequired)

/-- R-10, s. 109. Models the shortfall and payment conditions for topping up. -/
def premiumToMakeUpShortfall (law : Applicability)
    (currentCredit section88Credit : Rat)
    (paidComputedPremium : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (currentCredit < section88Credit ∧ paidComputedPremium)

/-- R-10, s. 109.1. Models the two dates for crediting service where contributions have not been refunded. -/
def managementServiceCreditDate (law : Applicability)
    (notRefunded ceasedUnder17 lostQualificationUnder16 : Prop)
    (cessationDate entryDate creditDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (notRefunded ∧ ((ceasedUnder17 ∧ creditDate = cessationDate + 1) ∨ (lostQualificationUnder16 ∧ creditDate = entryDate)))

/-- R-10, s. 109.2. Models the classified source population and prior plan. -/
def correctionalPlanSourceClassification (law : Applicability)
    (referredEmployeeOrPerson creditedUnderCorrectionalPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (referredEmployeeOrPerson ∧ creditedUnderCorrectionalPlan)

/-- R-10, s. 109.3. Models the two categories of service potentially subject to the section. -/
def reverseCreditedServiceCategories (law : Applicability)
    (creditedUnderThisPlan previouslyTransferredCredit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderThisPlan ∨ previouslyTransferredCredit)

/-- R-10, s. 109.4. Starts crediting service excluded under section 109.2 with the most recent eligible service. -/
def correctionalRedemptionServiceOrder (law : Applicability)
    (eligiblePreviouslyUncreditedService : Prop)
    (firstCreditedServiceDate latestEligibleServiceDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ eligiblePreviouslyUncreditedService ∧
    firstCreditedServiceDate = latestEligibleServiceDate

/-- R-10, s. 109.5. Models the refund gateway for historical service payments. -/
def refundGatewayForHistoricalRedemption (law : Applicability)
    (becameSubjectToSection25 paidUnderPre2005Section1158 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameSubjectToSection25 ∧ paidUnderPre2005Section1158)

/-- R-10, s. 109.6. Models the thirty-day payment deadline after notice. -/
def redemptionBalanceDeadline (law : Applicability)
    (becameSubjectWhileRedeeming : Prop)
    (daysAfterNotice : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameSubjectWhileRedeeming ∧ daysAfterNotice ≤ 30)

/-- R-10, s. 109.7. Models the transfer classification for a potential refund. -/
def correctionalTransferRefundGateway (law : Applicability)
    (actuariallyEquivalentTransferUnder23 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuariallyEquivalentTransferUnder23)

/-- R-10, s. 109.8. Models the prior-plan and actuarial-equivalence requirements. -/
def policePlanTransferBasis (law : Applicability)
    (creditedUnderPolicePlan actuarialEquivalence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedUnderPolicePlan ∧ actuarialEquivalence)

/-- R-10, s. 109.9. Starts crediting service excluded under section 109.8 with the most recent eligible service. -/
def policeRedemptionServiceOrder (law : Applicability)
    (eligiblePreviouslyUncreditedService : Prop)
    (firstCreditedServiceDate latestEligibleServiceDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ eligiblePreviouslyUncreditedService ∧
    firstCreditedServiceDate = latestEligibleServiceDate

/-- R-10, s. 109.10. Models the transfer condition for a potential excess refund. -/
def policeTransferRefundGateway (law : Applicability)
    (actuariallyEquivalentPoliceTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuariallyEquivalentPoliceTransfer)

/-- R-10, s. 110. Models the employment, period and funding conditions for credit. -/
def collegeSupportServiceCredit (law : Applicability)
    (supportStaff relevantPeriod supplementalMember trustContributor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supportStaff ∧ relevantPeriod ∧ (supplementalMember ∨ trustContributor))

private def compoundRepayment (principal : Rat) : Nat → Rat
  | 0 => principal
  | years + 1 => compoundRepayment principal years * (1 + 29/400)

/-- R-10, s. 111. Models annual compound interest on returned amounts for whole years. -/
def collegeContributionRepaymentInterest (law : Applicability)
    (reimbursed total : Rat)
    (completeYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (total = compoundRepayment reimbursed completeYears)

/-- R-10, s. 112. Models the service-credit eligibility and reimbursement exclusion. -/
def legalAidServiceCredit (law : Applicability)
    (coveredEmployer relevant1973To1975Service contributedToFund requestedReimbursement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEmployer ∧ relevant1973To1975Service ∧ contributedToFund ∧ ¬ requestedReimbursement)

/-- R-10, s. 113. Models the ordinary Canadian Forces service qualification and deadline. -/
def forcesServiceCreditOrdinaryRoute (law : Applicability)
    (monthsToApplication : Nat)
    (eligibleActiveService receivesFederalBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthsToApplication ≤ 12 ∧ eligibleActiveService ∧ ¬ receivesFederalBenefit)

/-- R-10, s. 114.1. Models the three covered staff categories using statutory classification. -/
def coveredPublicOfficeStaff (law : Applicability)
    (lieutenantGovernorStaff ministerStaff assemblyStaff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lieutenantGovernorStaff ∨ ministerStaff ∨ assemblyStaff)

/-- R-10, s. 115. Models the previous-plan, contribution and reimbursement conditions. -/
def formerAssemblyPlanCreditGateway (law : Applicability)
    (pre1992AssemblyPlan contributed contributionsRefunded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pre1992AssemblyPlan ∧ contributed ∧ contributionsRefunded)

/-- R-10, s. 115.1. Models the preliminary conditions for casual service redemption. -/
def casualEmploymentCreditGateway (law : Applicability)
    (casualUnderRegulation serviceInStatutoryPeriod coveredEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (casualUnderRegulation ∧ serviceInStatutoryPeriod ∧ coveredEmployer)

/-- R-10, s. 115.2. Models the contractual sick-leave route for payment. -/
def sickLeavePaymentForCasualRedemption (law : Applicability)
    (conditionsAllow accumulatedLeave employerPaysAllOrPart : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conditionsAllow ∧ accumulatedLeave ∧ employerPaysAllOrPart)

/-- R-10, s. 115.4. Models the relevant source fund and two exclusions. -/
def educationOfficersFundSource (law : Applicability)
    (contributedToOfficersFund contributedToTeachersPlan contributedToCivilServicePlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributedToOfficersFund ∧ ¬ contributedToTeachersPlan ∧ ¬ contributedToCivilServicePlan)

/-- R-10, s. 115.5. Models redemption repayment principal before interest. -/
def repaymentPrincipal (law : Applicability)
    (qualifiesUnder1154ParagraphOneTwo : Prop)
    (previousRefund principal : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiesUnder1154ParagraphOneTwo ∧ principal = previousRefund)

/-- R-10, s. 115.5.1. Models role, minimum teaching experience and fund participation. -/
def qualifiedTeachingExperienceThreshold (law : Applicability)
    (substituteTeacher publicServantUnderContract participatedInOfficersFund : Prop)
    (monthsTaught : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ ((substituteTeacher ∨ publicServantUnderContract) ∧ participatedInOfficersFund ∧ 4 ≤ monthsTaught)

/-- R-10, s. 115.6. Models the two statutory application routes into section 100. -/
def section100ExtensionToTeachingApplicants (law : Applicability)
    (applicationUnder1154And1155 applicableManagementPlan applicationUnder148 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationUnder1154And1155 ∨ (applicableManagementPlan ∧ applicationUnder148))

/-- R-10, s. 115.10. Models successive plan membership, valid election and existing service credits. -/
def governmentPlanElectionCredit (law : Applicability)
    (participatesInSection10Plan electsUnderThatPlan priorServiceCredited : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatesInSection10Plan ∧ electsUnderThatPlan ∧ priorServiceCredited)

/-- R-10, s. 115.10.1. Models centre-employment and post-September 3 service requirements. -/
def researchCentreServiceThreshold (law : Applicability)
    (heldSection62CentreEmployment serviceAfterSeptember1991 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldSection62CentreEmployment ∧ serviceAfterSeptember1991)

/-- R-10, s. 115.10.2. Models the sick-leave payment option when employment conditions allow. -/
def sickLeavePaymentForCentreRedemption (law : Applicability)
    (conditionsAllow accumulatedLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conditionsAllow ∧ accumulatedLeave)

/-- R-10, s. 115.10.3. Models the two classifications excluded from Divisions I and III. -/
def researchCentreExclusion (law : Applicability)
    (centreEmployee memberRespectingPastCentreService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (centreEmployee ∨ memberRespectingPastCentreService)

/-- R-10, s. 115.10.4. Models the two routes to qualifying Schedule I designation. -/
def newlyDesignatedEmployerGateway (law : Applicability)
    (employedByDesignatedBody byStatuteAfterJune2011 byOrderAfterJune2011 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employedByDesignatedBody ∧ (byStatuteAfterJune2011 ∨ byOrderAfterJune2011))

/-- R-10, s. 115.10.5. Models the sick-leave payment option when employment conditions allow. -/
def sickLeavePaymentForNewEmployerRedemption (law : Applicability)
    (conditionsAllow accumulatedLeave : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conditionsAllow ∧ accumulatedLeave)

end QuebecLaw.GovernmentEmployeesRetirement.Provisions211To315
