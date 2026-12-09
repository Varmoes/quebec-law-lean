namespace QuebecLaw.Successions

def article694CourtSetsReductionPaymentTerms (partiesAgreed : Bool) : Bool :=
  !partiesAgreed

def article694CourtMayOrderPaymentInKind : Bool := false

def article694DebtorDischargedByDelivery (debtorHandedOverProperty : Bool) : Bool :=
  debtorHandedOverProperty

inductive LiberalityValuation where
  | retained (openingValueInConditionAtLiberality : Nat)
  | alienated (valueAtAlienation : Nat)
  | reinvested (replacementValueAtOpening : Nat)
  | usufruct (capitalValueAtOpening : Nat)
  | rightOfUse (capitalValueAtOpening : Nat)
  | annuity (capitalValueAtOpening : Nat)
  | trustIncome (capitalValueAtOpening : Nat)

def article695LiberalityValue : LiberalityValuation → Nat
  | .retained value | .alienated value | .reinvested value
  | .usufruct value | .rightOfUse value | .annuity value | .trustIncome value => value

def article696StateTakesByLaw (successionPropertyInQuebec
    noSpouseOrRelativesWithinSuccessibleDegree allSuccessorsRenounced
    noSuccessorKnownOrClaiming : Bool) : Bool :=
  successionPropertyInQuebec &&
    (noSpouseOrRelativesWithinSuccessibleDegree || allSuccessorsRenounced ||
      noSuccessorKnownOrClaiming)

def article696TestamentaryProvisionWithoutEffect
    (defeatsStateRight otherwiseProvidesForDevolution : Bool) : Bool :=
  defeatsStateRight && !otherwiseProvidesForDevolution

def article697StateIsHeir : Bool := false

/-- The first branch concerns renunciation by known successors. It requires
a nonempty set of known successors to avoid bypassing the waiting period. -/
def article697StateSeized (allKnownSuccessorsRenounced noSuccessorKnownOrClaiming
    sixMonthsSinceDeathElapsed : Bool) : Bool :=
  allKnownSuccessorsRenounced || (noSuccessorKnownOrClaiming && sixMonthsSinceDeathElapsed)

def article697MaximumStateLiability
    (valueOfPropertyTaken deceasedObligations : Nat) : Nat :=
  min valueOfPropertyTaken deceasedObligations

def article698RevenueMinisterExercisesSeisin (successionFellToState : Bool) : Bool :=
  successionFellToState

def article698MustKeepPropertySeparate (underRevenueMinisterAdministration : Bool) : Bool :=
  underRevenueMinisterAdministration

def article699RevenueMinisterActsAsLiquidator
    (stateSuccession unclaimedPropertyActAllows : Bool) : Bool :=
  stateSuccession && unclaimedPropertyActAllows

structure StateSuccessionNotice where
  publishedInOfficialGazette : Bool
  publishedInNewspaperCirculatedAtDeceasedDomicile : Bool

def stateSuccessionNoticePublished (notice : StateSuccessionNotice) : Bool :=
  notice.publishedInOfficialGazette && notice.publishedInNewspaperCirculatedAtDeceasedDomicile

def article699InventoryAndSeisinNoticeRequirements (inventoryMade : Bool)
    (notice : StateSuccessionNotice) : Bool :=
  inventoryMade && stateSuccessionNoticePublished notice

def article700EndOfLiquidationRequirements
    (accountRenderedToMinisterOfFinance noticeStatesResidue noticeStatesClaimPeriod : Bool)
    (notice : StateSuccessionNotice) : Bool :=
  accountRenderedToMinisterOfFinance && stateSuccessionNoticePublished notice &&
    noticeStatesResidue && noticeStatesClaimPeriod

def article701ResidueBecomesStateProperty
    (transferredByRevenueMinisterToFinanceMinisterOnRenderingAccount : Bool) : Bool :=
  transferredByRevenueMinisterToFinanceMinisterOnRenderingAccount

inductive ResidueRecoveryStartingPoint where
  | successionOpening
  | dateHeirRightArose

/-- The deadline is the legally computed ten-year date for the applicable
starting point. The claim is for recovery from the Minister of Revenue. -/
def article701HeirMayRecoverResidue (heirshipEstablished : Bool)
    (_startingPoint : ResidueRecoveryStartingPoint) (claimDay deadline : Nat) : Bool :=
  heirshipEstablished && decide (claimDay ≤ deadline)

structure ResidueRecoveryInterest where
  accrualStartDay : Nat
  capitalizedDaily : Bool
  rateUnderTaxAdministrationActSection28Paragraph2 : Bool
  deriving DecidableEq

def article701RecoveryInterest (transferToFinanceDay : Nat) : ResidueRecoveryInterest :=
  ⟨transferToFinanceDay, true, true⟩

def article702HeirTakesAsIs (claimantIsHeir claimedBeforeEndOfLiquidation : Bool) : Bool :=
  claimantIsHeir && claimedBeforeEndOfLiquidation

def article702DamagesClaimReserved
    (heirTakesAsIs legalFormalitiesNotObserved : Bool) : Bool :=
  heirTakesAsIs && legalFormalitiesNotObserved

def article703MayProvideDifferentDevolution (requiredCapacity : Bool) : Bool :=
  requiredCapacity

def article704GeneralWillElements (testatorCount : Nat)
    (unilateral revocable statutoryForm liberalityOfWholeOrPart takesEffectOnlyAtDeath : Bool) :
    Bool :=
  decide (testatorCount = 1) && unilateral && revocable && statutoryForm &&
    liberalityOfWholeOrPart && takesEffectOnlyAtDeath

inductive NonDispositiveTestamentaryProvision where
  | liquidation
  | revocation
  | exclusionOfHeir

/-- A nonempty collection of these provisions can satisfy the subject-matter
rule without a liberality. Capacity and formal validity are separate. -/
def article705LimitedContentsSuffice
    (provisions : List NonDispositiveTestamentaryProvision) : Bool :=
  !provisions.isEmpty

inductive TestamentaryFaculty where
  | makeWill
  | disposeInContemplationOfDeath
  | revokeTestamentaryProvisions

def article706AbdicationBarred (_faculty : TestamentaryFaculty)
    (withinLimitsOfArticle1841 : Bool) : Bool :=
  !withinLimitsOfArticle1841

end QuebecLaw.Successions
