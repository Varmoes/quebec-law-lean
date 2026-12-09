namespace QuebecLaw.Successions

/-- Article 683. Degree is supplied after applying the relationship-counting rules. -/
def collateralRelativeWithinSuccessionDegree (degree : Nat) : Bool :=
  decide (0 < degree ∧ degree ≤ 8)

inductive OrdinaryCollateralLineAllocation where
  | ascendancyAtTier
  | closestCollateralsAtTier
  | continueSearching
  deriving DecidableEq

/-- Article 681. Evaluate each successive tier from the third-degree ascendants onward,
    after the earlier classes of relatives in the line have been ruled out. -/
def ordinaryCollateralLineAllocationAtTier
    (eligibleAscendantsAtTier eligibleOrdinaryCollateralsFromTier : Bool) :
    OrdinaryCollateralLineAllocation :=
  if eligibleAscendantsAtTier then .ascendancyAtTier
  else if eligibleOrdinaryCollateralsFromTier then .closestCollateralsAtTier
  else .continueSearching

/-- Article 682. -/
def relativesInOneLineInheritEntireSuccession
    (otherLineHasEligibleRelatives thisLineHasEligibleRelatives : Bool) : Bool :=
  !otherLineHasEligibleRelatives && thisLineHasEligibleRelatives

/-- Article 684. Heir or legatee status and prior exercise of support do not bar the claim. -/
def supportCreditorMayClaimFromSuccession
    (creditorOfSupport withinSixMonthsAfterDeath unworthyToInherit : Bool) : Bool :=
  creditorOfSupport && withinSixMonthsAfterDeath && !unworthyToInherit

inductive SuccessionSupportPayment where
  | lumpSumPaidAtOnce
  | lumpSumPaidByInstalments

inductive SuccessionSupportFixingRoute where
  | liquidatorAgreement
  | courtAbsentAgreement
  | exceptionForFormerSpouseReceivingSupport
  deriving DecidableEq

/-- Article 685. The exception is identified without supplying an alternative procedure. -/
def successionSupportFixingRoute
    (formerSpouse actuallyReceivingSupportAtDeath agreementWithLiquidator
      heirsAndParticularLegateesConsent : Bool) : SuccessionSupportFixingRoute :=
  if formerSpouse && actuallyReceivingSupportAtDeath then .exceptionForFormerSpouseReceivingSupport
  else if agreementWithLiquidator && heirsAndParticularLegateesConsent then .liquidatorAgreement
  else .courtAbsentAgreement

structure SuccessionSupportFactors where
  creditorNeedsAndMeansConsidered : Bool
  circumstancesConsidered : Bool
  actuallyReceivingSupportAtDeath : Bool
  autonomyTimeConsidered : Bool
  orderedSupportAmountConsidered : Bool
  successionAssetsConsidered : Bool
  creditorsSuccessionBenefitsConsidered : Bool
  heirsAndParticularLegateesNeedsAndMeansConsidered : Bool
  otherApplicableSupportRightsConsidered : Bool

/-- Article 686. Ordered support covers applicable court-fixed instalments or lump sum. -/
def SuccessionSupportFactors.considered (facts : SuccessionSupportFactors) : Bool :=
  facts.creditorNeedsAndMeansConsidered && facts.circumstancesConsidered &&
    (if facts.actuallyReceivingSupportAtDeath then facts.orderedSupportAmountConsidered
      else facts.autonomyTimeConsidered) &&
    facts.successionAssetsConsidered && facts.creditorsSuccessionBenefitsConsidered &&
    facts.heirsAndParticularLegateesNeedsAndMeansConsidered &&
    facts.otherApplicableSupportRightsConsidered

inductive SuccessionSupportCreditorClass where
  | spouseOrDescendant
  | formerSpouse
  | otherSupportCreditor
  deriving DecidableEq

/-- Article 687. The timing inputs classify transactions already identified as liberalities. -/
def liberalityIncludedForSpouseOrDescendantSupport
    (creditor : SuccessionSupportCreditorClass)
    (interVivosWithinThreeYearsBeforeDeath deathAsTerm : Bool) : Bool :=
  creditor == .spouseOrDescendant && (interVivosWithinThreeYearsBeforeDeath || deathAsTerm)

/-- Article 688. Compare value in a common unit. Multiplication preserves the exact fractional
    limit without rounding it. A zero award is always below a positive ceiling or stands for
    no contribution when the statutory difference is nonpositive. -/
def spouseOrDescendantSupportContributionWithinLimit
    (contribution hypotheticalIntestateShare receivedFromSuccession : Nat) : Bool :=
  decide (contribution = 0 ∨ 2 * (contribution + receivedFromSuccession) ≤ hypotheticalIntestateShare)

/-- Article 688. The supplied support values cover the complete respective periods.
    The estate valuation includes relevant liberalities where applicable. This computes the
    largest representable whole-unit amount at or below both limits. -/
def cappedContributionIsWholeUnitMaximum
    (creditor : SuccessionSupportCreditorClass)
    (contribution twelveMonthsSupport sixMonthsSupport estateValue : Nat) : Bool :=
  match creditor with
  | .spouseOrDescendant => false
  | .formerSpouse =>
    decide (contribution ≤ twelveMonthsSupport ∧ 10 * contribution ≤ estateValue ∧
      (contribution = twelveMonthsSupport ∨ estateValue < 10 * (contribution + 1)))
  | .otherSupportCreditor =>
    decide (contribution ≤ sixMonthsSupport ∧ 10 * contribution ≤ estateValue ∧
      (contribution = sixMonthsSupport ∨ estateValue < 10 * (contribution + 1)))

/-- Article 689. The claimant's consent to a liberality prevents reduction of that liberality. -/
def courtMayReduceLiberalityForSupport
    (creditor : SuccessionSupportCreditorClass)
    (shortfallCausedByQualifyingLiberalities thisLiberalityQualifies claimantConsented : Bool) :
    Bool :=
  creditor == .spouseOrDescendant && shortfallCausedByQualifyingLiberalities &&
    thisLiberalityQualifies && !claimantConsented

def receivedLiberalityImputedToSupportClaim
    (creditor : SuccessionSupportCreditorClass) (claimantReceivedQualifyingLiberality : Bool) :
    Bool :=
  creditor == .spouseOrDescendant && claimantReceivedQualifyingLiberality

inductive SuccessionUndervalueTransaction where
  | alienation
  | security
  | charge
  | other

/-- Article 690. The disparity is evaluated at the time of the transaction. -/
def transactionPresumedLiberality
    (transaction : SuccessionUndervalueTransaction) (grantedByDeceased clearlyUndervalued : Bool) :
    Bool :=
  grantedByDeceased && clearlyUndervalued && match transaction with
    | .other => false
    | _ => true

inductive SuccessionBenefitKind where
  | retirementPlanUnderArticle415
  | insuranceOfPersons
  | other

def SuccessionBenefitKind.coveredByArticle691 : SuccessionBenefitKind → Bool
  | .other => false
  | _ => true

/-- Article 691. -/
def successionBenefitTreatedAsLiberality (kind : SuccessionBenefitKind)
    (deceasedDesignatedSubrogatedHolderOrBeneficiaryWithinThreeYears
      benefitWouldOtherwiseEnterSuccessionOrBePaidToCreditor : Bool) : Bool :=
  kind.coveredByArticle691 && deceasedDesignatedSubrogatedHolderOrBeneficiaryWithinThreeYears &&
    benefitWouldOtherwiseEnterSuccessionOrBePaidToCreditor

def successionBenefitRightsTransferableOrSeizableForSupport
    (kind : SuccessionBenefitKind) (supportPayableUnderThisChapter : Bool) : Bool :=
  kind.coveredByArticle691 && supportPayableUnderThisChapter

inductive SuccessionCustomaryExpense where
  | education
  | maintenance
  | customaryGift

/-- Article 692. Removing the exception does not establish any other element of a liberality. -/
def successionCustomaryExpenseExcludedFromLiberalities
    (_kind : SuccessionCustomaryExpense) (manifestlyExcessiveGivenDeceasedsMeans : Bool) : Bool :=
  !manifestlyExcessiveGivenDeceasedsMeans

/-- Article 693. The beneficiaries counted are the ones sued or impleaded. -/
def reductionMayProceedAgainstBeneficiaries (beneficiaries : Nat) : Bool :=
  decide (0 < beneficiaries)

def courtMaySetReductionShareForBeneficiary (needed beneficiarySuedOrImpleaded : Bool) : Bool :=
  needed && beneficiarySuedOrImpleaded

end QuebecLaw.Successions
