namespace QuebecLaw.FinancialSector.FundEligibilityAmendment

/-- O.C. 707-2026, section 1. The replacement title adds contributions to the scope. -/
def amendedTitleAddsContribution : Bool := true

/-- Amending section 2. Claim formalities and conditional sworn certification. -/
def claimSubmissionComplies
    (usesAuthorityForm givesFactsAndDocuments namesAllegedActor statesAmount
     authorityRequestsOath truthCertifiedUnderOath : Prop) : Prop :=
  usesAuthorityForm ∧ givesFactsAndDocuments ∧ namesAllegedActor ∧ statesAmount ∧
    (authorityRequestsOath → truthCertifiedUnderOath)

/-- Amending section 3. Awareness of the alleged acts can predate or follow a prosecution. -/
def awarenessCanBeEstablished (claimantAwareOfAllegedActs : Prop) : Prop :=
  claimantAwareOfAllegedActs

/-- Amending section 4. The inability to act must cause the failure to submit. -/
def inabilityToSubmitEstablished (provedUnableToAct unableToSubmitForThatReason : Prop) :
    Prop :=
  provedUnableToAct ∧ unableToSubmitForThatReason

/-- Amending section 5. A qualifying disciplinary decision can constitute the claim. -/
def disciplinaryDecisionConstitutesClaim
    (recognizedOrganization disciplinaryMatterUnderRules decisionRecommendsCompensation
     complaintWithinSection2Limit : Prop) : Prop :=
  recognizedOrganization ∧ disciplinaryMatterUnderRules ∧ decisionRecommendsCompensation ∧
    complaintWithinSection2Limit

/-- Amending section 6. The duty extends to the relevant section 45 actor as well as
the claimant. -/
def mustSupplyClaimEvidence
    (authorityRequests claimant actorUnderSection45Paragraph2Or3 concernedByClaim : Prop) :
    Prop :=
  authorityRequests ∧ (claimant ∨ (actorUnderSection45Paragraph2Or3 ∧ concernedByClaim))

/-- Amending section 7. The new compensation chapter begins after underlying section 7. -/
def compensationChapterBeginsAfter : Nat := 7

/-- Amending section 8. Aggregate statutory cap for one event. -/
def eventCapDollars : Nat := 75000000

def actsFormSingleEvent
    (ariseFromEligibleMisconduct samePeriod linkedByCircumstances : Prop) : Prop :=
  ariseFromEligibleMisconduct ∧ samePeriod ∧ linkedByCircumstances

/-- Amending section 9, underlying section 9. The control predicate covers the
classes with tests in both published editions. -/
def corporationControlled (moreThanHalfVotingRights canChooseMostDirectors : Prop) : Prop :=
  moreThanHalfVotingRights ∨ canChooseMostDirectors

def partnershipControlled
    (limitedPartnership generalPartner determinesCollectiveDecisions : Prop) : Prop :=
  (limitedPartnership ∧ generalPartner) ∨
    (¬ limitedPartnership ∧ determinesCollectiveDecisions)

def aggregateAsOneClaim (sameEvent claimantControlsFilingGroup : Prop) : Prop :=
  sameEvent ∧ claimantControlsFilingGroup

/-- Amending section 9, underlying sections 10–11. The payment amount restores net loss,
subject to eligibility and caps. When aggregate eligible losses exceed the event cap,
represent the exact pro rata amount as a numerator and denominator. -/
def cappedEventProRataShare (eligibleClaimDollars totalEligibleDollars : Nat) : Nat × Nat :=
  (eventCapDollars * eligibleClaimDollars, totalEligibleDollars)

def mustInviteClaimsAndSuspendPayment (authorityExpectsAggregateMayReachCap : Prop) : Prop :=
  authorityExpectsAggregateMayReachCap

/-- Amending section 9, underlying section 12. The receipt requires release and subrogation
up to the compensation paid. -/
def compensationReceiptComplies
    (paymentReceived signedReleaseToAuthority subrogationUpToPayment : Prop) : Prop :=
  paymentReceived → signedReleaseToAuthority ∧ subrogationUpToPayment

inductive ContributionClass where
  | otherSecuritiesOrDerivatives
  | mutualFundDealing
  | scholarshipPlanDealing
  | damageOrPersonalInsurance
  | groupPersonalInsuranceOrMortgageBrokerage
  | claimsAdjustmentOrFinancialPlanning
  | trainee
  | personUnderSection10

inductive ScheduledRateTable where
  | section14
  | section15
  | section16
  | section17

/-- Amending section 9, underlying sections 14–17. Printed rates in dollars, before
applying indexation, exceptions or the transitional rule. -/
def scheduledRateDollars : ScheduledRateTable → ContributionClass → Nat
  | .section14, .otherSecuritiesOrDerivatives => 310
  | .section14, .mutualFundDealing => 250
  | .section14, .scholarshipPlanDealing => 160
  | .section14, .damageOrPersonalInsurance => 200
  | .section14, .groupPersonalInsuranceOrMortgageBrokerage => 170
  | .section14, .claimsAdjustmentOrFinancialPlanning => 160
  | .section15, .otherSecuritiesOrDerivatives => 280
  | .section15, .mutualFundDealing => 220
  | .section15, .scholarshipPlanDealing => 130
  | .section15, .damageOrPersonalInsurance => 170
  | .section15, .groupPersonalInsuranceOrMortgageBrokerage => 140
  | .section15, .claimsAdjustmentOrFinancialPlanning => 130
  | .section16, .otherSecuritiesOrDerivatives => 240
  | .section16, .mutualFundDealing => 180
  | .section16, .scholarshipPlanDealing => 90
  | .section16, .damageOrPersonalInsurance => 130
  | .section16, .groupPersonalInsuranceOrMortgageBrokerage => 100
  | .section16, .claimsAdjustmentOrFinancialPlanning => 90
  | .section17, .otherSecuritiesOrDerivatives | .section17, .mutualFundDealing => 180
  | .section17, .scholarshipPlanDealing => 90
  | .section17, .damageOrPersonalInsurance => 130
  | .section17, .groupPersonalInsuranceOrMortgageBrokerage => 100
  | .section17, .claimsAdjustmentOrFinancialPlanning => 90
  | _, .trainee => 30
  | _, .personUnderSection10 => 90

/-- Amending section 9, underlying sections 18–19. These rules are modeled as
separate guards, with the prior high-water event supplied independently. -/
def noContributionAtSurplus (surplusDollars : Nat) : Prop :=
  225000000 ≤ surplusDollars

def section17RatesRemainAfterHighWaterMark (reached150Million : Prop) (surplusDollars : Nat) :
    Prop :=
  reached150Million ∧ 75000000 < surplusDollars

/-- Amending section 9, underlying sections 20–21. Special base amounts in dollars. -/
def executionOnlyDealerAmountDollars : Nat := 5000

def intermediaryFreeFirmAmountDollars : Nat := 500

/-- Amending section 9, underlying section 22. The discount is applied per additional
sector after statutory qualification and exclusions are established. -/
def multiSectorDiscountDollars (additionalSectors : Nat) : Nat :=
  75 * additionalSectors

/-- Amending section 9, underlying section 23. Half-dollar rounding rule. -/
def roundContributionCentsToDollars (cents : Nat) : Nat :=
  (cents + 50) / 100

/-- Amending section 10 has different surplus thresholds in the two published editions. -/
inductive GazetteEdition where
  | french
  | english

def transitionalSection16TableStatedByEdition (edition : GazetteEdition)
    (withinTransitionalPeriod : Prop) (surplusDollars : Nat) : Prop :=
  withinTransitionalPeriod ∧
    match edition with
    | .french => 50000000 ≤ surplusDollars ∧ surplusDollars < 75000000
    | .english => 75000000 ≤ surplusDollars

/-- Amending section 11. -/
def amendmentEffectiveYYYYMMDD : Nat := 20260604

end QuebecLaw.FinancialSector.FundEligibilityAmendment
