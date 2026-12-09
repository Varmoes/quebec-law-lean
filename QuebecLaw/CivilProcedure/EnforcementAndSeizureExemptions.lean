namespace QuebecLaw.CivilProcedure

inductive BailiffFundsSource where
  | seized
  | instalmentAgreement
  | propertyDisposition

/-- Article 687. -/
def bailiffHasSimpleAdministrationOfSeizedProperty : Bool := true

def bailiffFundsHeldInTrustUntilDistribution
    (_source : BailiffFundsSource) (notYetDistributed : Bool) : Bool :=
  notYetDistributed

inductive EnforcementExaminationTarget where
  | debtor (questionsOrDocumentsWithinStatutoryScope : Bool)
  | otherPerson (canInformOnPatrimonyOrRegisteredRights consents courtAuthorized : Bool)

/-- Article 688. -/
def enforcementExaminationPermitted
    (judgmentEnforceable byCreditorOrBailiff : Bool) (target : EnforcementExaminationTarget) :
    Bool :=
  judgmentEnforceable && byCreditorOrBailiff && match target with
    | .debtor inScope => inScope
    | .otherPerson informed consents authorized => informed && (consents || authorized)

/-- Article 689. -/
def enforcementExaminationArrangementsComply
    (natureExplained timeAndPlaceAgreed subpoenaServed : Bool) (subpoenaDaysBefore : Nat) :
    Bool :=
  natureExplained && (timeAndPlaceAgreed || (subpoenaServed && decide (5 ≤ subpoenaDaysBefore)))

def enforcementDepositionMustBeRecorded (partiesWaivedRecording : Bool) : Bool :=
  !partiesWaivedRecording

def enforcementExaminationDifficultyMustBePromptlyReferred (difficultyArises : Bool) : Bool :=
  difficultyArises

/-- Article 690. A premature seizure against the succession is null. -/
def seizureAgainstSuccessionMeetsDebtorDeathDelay
    (debtorDiedBeforeSeizure judgmentServedOnLiquidator : Bool) (daysSinceService : Nat) :
    Bool :=
  !debtorDiedBeforeSeizure || (judgmentServedOnLiquidator && decide (10 ≤ daysSinceService))

def judgmentMayBeExecutedInDeceasedCreditorsName (performancePurelyPersonal : Bool) : Bool :=
  !performancePurelyPersonal

/-- Article 691. Apply when execution is sought after the represented person gains capacity. -/
def executionAgainstNowCapablePersonMeetsArticle691
    (judgmentAgainstCoveredRepresentativeInThatCapacity nowCapable judgmentServedOnPerson : Bool)
    (daysSinceService : Nat) : Bool :=
  judgmentAgainstCoveredRepresentativeInThatCapacity && nowCapable && judgmentServedOnPerson &&
    decide (10 ≤ daysSinceService)

def favourableJudgmentMayBeExecutedInFormerRepresentativesName : Bool := true

/-- Article 692. -/
def executionNoticeMayPlaceCreditorInPossession
    (judgmentOrdersEvictionOrRemoval deliveryOrSurrenderDeadlineMissed : Bool) : Bool :=
  judgmentOrdersEvictionOrRemoval && deliveryOrSurrenderDeadlineMissed

def evictionExecutionMeetsArticle692
    (noticeServed includesRemovalOrCostsAndAbandonmentWarning holiday
      withinDecember24ThroughJanuary2 : Bool) (daysFromService : Nat) : Bool :=
  noticeServed && includesRemovalOrCostsAndAbandonmentWarning && decide (5 ≤ daysFromService) &&
    !holiday && !withinDecember24ThroughJanuary2

inductive AbandonedMovableDisposal where
  | saleForCreditor
  | donateToCharity
  | otherDisposal
  deriving DecidableEq

/-- Article 693. Options depend on sellability and ability to donate. -/
def abandonedMovableDisposalRoute
    (movableLeftOnEviction likelySale donationPossible : Bool) : Option AbandonedMovableDisposal :=
  if !movableLeftOnEviction then none
  else if likelySale then some .saleForCreditor
  else if donationPossible then some .donateToCharity
  else some .otherDisposal

inductive Article694Movable where
  | principalResidenceFurnishing (neededForFamilyUse : Bool)
  | chosenPersonalObject (debtorChoseToKeep : Bool)
  | workInstrument (neededForPersonalProfessionalActivities : Bool)
  | companionAnimal
  | essentialFoodFuelLinensOrClothing
  | disabilityAidOrIllnessTreatment
  | familyPapersPortraitsMedalsOrDecorations
  | other

/-- Article 694. Values are in whole currency units. The total includes the item under review.
    For personal objects it also includes qualifying furnishings and other chosen objects. -/
def article694MovableMayBeExempt
    (kind : Article694Movable) (eligibleHouseholdAndPersonalItemsTotal : Nat)
    (sellerPriceBalanceOrHypothecaryEnforcement : Bool) : Bool :=
  let householdAllowance := !sellerPriceBalanceOrHypothecaryEnforcement &&
    decide (eligibleHouseholdAndPersonalItemsTotal ≤ 7000)
  match kind with
  | .principalResidenceFurnishing needed => needed && householdAllowance
  | .chosenPersonalObject chosen => chosen && householdAllowance
  | .workInstrument needed => needed && !sellerPriceBalanceOrHypothecaryEnforcement
  | .other => false
  | _ => true

def waiverOfArticle694ExemptionIsNull : Bool := true

/-- Article 695. The alternative transportation finding is made by the bailiff. -/
def passengerVehicleExemptFromSeizure
    (necessaryForWorkIncomeOrActiveJobSearch necessaryForBasicNeedsCareOrEducation
      essentialTravelPossibleByQualifyingAlternative sellerBalanceOrHypothecaryExecution
      penalProcedureExecution : Bool) : Bool :=
  (necessaryForWorkIncomeOrActiveJobSearch || necessaryForBasicNeedsCareOrEducation) &&
    !essentialTravelPossibleByQualifyingAlternative && !sellerBalanceOrHypothecaryExecution &&
    !penalProcedureExecution

inductive Article696FirstParagraphProperty where
  | usedForReligiousWorship
  | debtorDocuments (debtorOperatesEnterprise payableToOrderOrBearerOrExcludedInstrument : Bool)
  | reimbursementOfIllnessDisabilityOrAccidentCosts
  | declaredExemptByLaw

def Article696FirstParagraphProperty.exempt : Article696FirstParagraphProperty → Bool
  | .debtorDocuments enterprise excluded => !enterprise && !excluded
  | _ => true

inductive Article696SecondParagraphProperty where
  | qualifyingDeathOrInjuryCompensation (incomeReplacement : Bool)
  | donorOrTestatorExemption (gratuitous temporary seriousLegitimateInterest : Bool)
  | qualifyingPensionContributions
  | annuityOrRetirementSavingsCapital (alienatedOrUnderThirdPartyControl otherLegalRulesMet : Bool)

def Article696SecondParagraphProperty.exemptByDefault : Article696SecondParagraphProperty → Bool
  | .qualifyingDeathOrInjuryCompensation replacement => !replacement
  | .donorOrTestatorExemption gratuitous temporary serious => gratuitous && temporary && serious
  | .qualifyingPensionContributions => true
  | .annuityOrRetirementSavingsCapital qualifyingControl meetsRules => qualifyingControl && meetsRules

def courtMayPermitSubsequentCreditorToSeizeExemptGiftOrLegacy
    (stipulatedExemptionEffective creditorClaimSubsequent creditorRequestedLeave : Bool) : Bool :=
  stipulatedExemptionEffective && creditorClaimSubsequent && creditorRequestedLeave

def familyClaimSeizureOfArticle696SecondParagraphPropertyWithinCap
    (qualifyingFamilyClaim : Bool) (amountSeized propertyValue : Nat) : Bool :=
  qualifyingFamilyClaim && decide (2 * amountSeized ≤ propertyValue)

/-- Article 697. -/
def exhibitedCulturalPropertyExemptFromSeizure
    (broughtIntoQuebec publiclyExhibitedOrIntended publishedOrderInForce
      originallyDesignedProducedOrCreatedInQuebec
      judgmentEnforcesTransportWarehousingOrExhibitionServiceContract : Bool) : Bool :=
  broughtIntoQuebec && publiclyExhibitedOrIntended && publishedOrderInForce &&
    !originallyDesignedProducedOrCreatedInQuebec &&
    !judgmentEnforcesTransportWarehousingOrExhibitionServiceContract

structure WeeklySeizureExemptions where
  debtor : Nat
  firstDependant : Nat
  eachFurtherDependant : Nat

/-- Publisher figures for 1 April 2026, expressed in cents. -/
def weeklySeizureExemptionsApril2026 : WeeklySeizureExemptions := ⟨38019, 15208, 7604⟩

def WeeklySeizureExemptions.total (rates : WeeklySeizureExemptions) (dependants : Nat) : Nat :=
  rates.debtor + (if dependants = 0 then 0 else rates.firstDependant) +
    (dependants - 1) * rates.eachFurtherDependant

/-- Article 698. The numerator represents the exact amount when divided by 100.
    Inputs are eligible income and exemptions on the same time basis. Support debt
    and the special 50% class are separate classifications. -/
def seizableIncomeNumerator
    (eligibleIncome basicNeedsExemptions : Nat) (supportDebt usesSpecialFiftyPercentRate : Bool) :
    Nat :=
  (if supportDebt then eligibleIncome else eligibleIncome - basicNeedsExemptions) *
    (if usesSpecialFiftyPercentRate then 50 else 30)

/-- Article 699. Expenses are deducted in establishing qualifying net income. -/
def selfEmploymentOrForeignEmployerIncomeExemptionsAvailable
    (qualifyingIncome instalmentAgreementWithBailiff voluntaryDepositUndertakingWithClerk
      undertakingsCompliedWith : Bool) : Bool :=
  qualifyingIncome && (instalmentAgreementWithBailiff || voluntaryDepositUndertakingWithClerk) &&
    undertakingsCompliedWith

def eligibleNetIncomeAfterEarningExpenses (gross necessaryEarningExpenses : Nat) : Nat :=
  gross - necessaryEarningExpenses

inductive PrincipalResidenceClaim where
  | support
  | priorClaimOrNonJudgmentHypothec
  | judgmentLegalHypothec
  | other

/-- Article 700. Amounts are in whole currency units and exclude legal costs. -/
def principalResidenceSeizable (claim : PrincipalResidenceClaim) (amount : Nat) : Bool :=
  match claim with
  | .support | .priorClaimOrNonJudgmentHypothec => true
  | .judgmentLegalHypothec | .other => decide (20000 ≤ amount)

def principalResidenceJudgmentHypothecOnlyConservatory (claimAmount : Nat) : Bool :=
  decide (claimAmount < 20000)

/-- Article 701. -/
def courtMayReviewBailiffExemptionDecision
    (applicationMade decisionUnderSeizureExemptionRules : Bool) : Bool :=
  applicationMade && decisionUnderSeizureExemptionRules

inductive SeizurePropertyLocation where
  | debtorMovableWithDebtorCreditorOrThirdPerson
  | immovablePossessedByDebtor
  | other

/-- Article 702. Concurrent means are permitted subject to their respective conditions. -/
def seizureFitsArticle702PropertyClass : SeizurePropertyLocation → Bool
  | .other => false
  | _ => true

def seizedDebtorPropertyPlacedUnderJudicialControl : Bool := true

/-- Article 703. -/
def physicalMovableSeizureAtProperPlace (bailiffActsWhereMovableLocated : Bool) : Bool :=
  bailiffActsWhereMovableLocated

def thirdPartyIncomeOrMoneySeizureUsesRequiredNotice
    (noticeOfExecutionNotifiedToPersonWhoOwesIncomeOrMoney : Bool) : Bool :=
  noticeOfExecutionNotifiedToPersonWhoOwesIncomeOrMoney

def seizedFruitsOrProductsOfSoilCountAsMovable : Bool := true

/-- Article 704. Time is supplied as minutes after midnight. The holiday exception
    is separate from the out-of-hours permission. -/
def movableSeizureMayStart
    (minutesAfterMidnight : Nat) (noticeServedOnDebtorAndApplicableGarnishee holiday
      misappropriatedConveyedOrAbandoned permissionOfClerkRecorded : Bool) : Bool :=
  noticeServedOnDebtorAndApplicableGarnishee &&
    (!holiday || misappropriatedConveyedOrAbandoned) &&
    (decide (420 ≤ minutesAfterMidnight ∧ minutesAfterMidnight ≤ 1260) ||
      permissionOfClerkRecorded)

def bailiffMayContinueSeizureAfterNine
    (seizureIncompleteAtNine necessaryInPartiesInterests : Bool) : Bool :=
  seizureIncompleteAtNine && necessaryInPartiesInterests

end QuebecLaw.CivilProcedure
