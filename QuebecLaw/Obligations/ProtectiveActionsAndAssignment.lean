import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

/-- The defendant retains defenses available against their own creditor in an oblique action. -/
def article1629DefenseAvailable (defenseAvailableAgainstOwnCreditor : Bool) : Bool :=
  defenseAvailableAgainstOwnCreditor

inductive Article1630RecoveryDestination where
  | debtorPatrimonyForBenefitOfAllCreditors
  deriving Repr, DecidableEq

def article1630ObliqueRecoveryDestination : Article1630RecoveryDestination :=
  .debtorPatrimonyForBenefitOfAllCreditors

/-- The creditor suffers injury from the debtor's juridical act in fraud of creditor rights. -/
def article1631HasGroundToSeekInopposability (debtorMadeJuridicalAct fraudOfCreditorsRights
    creditorSuffersResultingInjury : Bool) : Bool :=
  debtorMadeJuridicalAct && fraudOfCreditorsRights && creditorSuffersResultingInjury

structure Article1632OnerousFacts where
  onerousContractOrPaymentUnderIt : Bool
  counterpartyOrCreditorKnewDebtorInsolvent : Bool
  counterpartyOrCreditorKnewActRenderedOrSoughtToRenderDebtorInsolvent : Bool
  deriving Repr

def Article1632OnerousFacts.deemedFraudulentIntent (facts : Article1632OnerousFacts) : Bool :=
  facts.onerousContractOrPaymentUnderIt &&
    (facts.counterpartyOrCreditorKnewDebtorInsolvent ||
      facts.counterpartyOrCreditorKnewActRenderedOrSoughtToRenderDebtorInsolvent)

def article1633DeemedFraudulentIntent (gratuitousContractOrPaymentUnderIt
    debtorInsolventOrBecameInsolventAtTransaction : Bool) : Bool :=
  gratuitousContractOrPaymentUnderIt && debtorInsolventOrBecameInsolventAtTransaction

structure Article1634ClaimFacts where
  certainAtFiling : Bool
  liquidAtJudgment : Bool
  exigibleAtJudgment : Bool
  predatesChallengedAct : Bool
  actIntendedToDefraudTheSubsequentClaimant : Bool
  deriving Repr

def Article1634ClaimFacts.satisfiesTimingAndStatus (facts : Article1634ClaimFacts) : Bool :=
  facts.certainAtFiling && facts.liquidAtJudgment && facts.exigibleAtJudgment &&
    (facts.predatesChallengedAct || facts.actIntendedToDefraudTheSubsequentClaimant)

inductive Article1635Filer where
  | creditor
  | bankruptcyTrusteeForCreditorsCollectively
  deriving Repr, DecidableEq

inductive Article1635PeriodAnchor where
  | discoveryOfInjuryFromAct
  | appointmentOfTrustee
  deriving Repr, DecidableEq

/-- The action must be brought before expiration of a year measured from this event. -/
def article1635PeriodAnchor (filer : Article1635Filer) : Article1635PeriodAnchor :=
  match filer with
  | .creditor => .discoveryOfInjuryFromAct
  | .bankruptcyTrusteeForCreditorsCollectively => .appointmentOfTrustee

/-- The declaration extends to eligible creditors who intervened to protect their rights. -/
def article1636DeclarationExtendsToOtherCreditor (actDeclaredInopposable entitledToSue
    intervenedToProtectRights : Bool) : Bool :=
  actDeclaredInopposable && entitledToSue && intervenedToProtectRights

/--
Proportional amount in fractional cents for unpaid claims of the same rank.
The caller supplies proceeds remaining after all superior claims.
-/
def article1636ProportionalPaymentInCents (remainingProceeds individualClaim
    otherEligibleSameRankClaimsTotal : Nat) : Option LiabilityFraction :=
  let totalClaims := individualClaim + otherEligibleSameRankClaimsTotal
  if totalClaims = 0 then none
  else some ⟨min remainingProceeds totalClaims * individualClaim, totalClaims⟩

/-- Base restriction for assignment of all or part of a claim or right of action. -/
def article1637AssignmentAllowed (injuresDebtorsRights makesObligationMoreOnerous : Bool) :
    Bool :=
  !injuresDebtorsRights && !makesObligationMoreOnerous

def article1638ClaimAssignmentIncludesAccessories : Bool := true

/-- A simple no-warranty clause does not by itself displace the art. 1639 guarantee. -/
def article1639WarrantsClaimExistsAndIsOwed (onerousAssignment acquiredAtOwnRisk
    assigneeKnewClaimWasUncertainAtAssignment : Bool) : Bool :=
  onerousAssignment && !acquiredAtOwnRisk && !assigneeKnewClaimWasUncertainAtAssignment

theorem article1639_knowledgeExcludesGuarantee (onerous ownRisk : Bool) :
    article1639WarrantsClaimExistsAndIsOwed onerous ownRisk true = false := by
  simp [article1639WarrantsClaimExistsAndIsOwed]

/--
The simple warranty in an onerous assignment concerns solvency at assignment.
If the debtor was insolvent then, the result is the price cap in a common unit.
-/
def article1640SolvencyWarrantyCap (onerousAssignment hasSimpleSolvencyWarranty
    debtorInsolventAtAssignment : Bool) (priceReceived : Nat) : Option Nat :=
  if onerousAssignment && hasSimpleSolvencyWarranty && debtorInsolventAtAssignment then
    some priceReceived
  else none

end QuebecLaw.Obligations
