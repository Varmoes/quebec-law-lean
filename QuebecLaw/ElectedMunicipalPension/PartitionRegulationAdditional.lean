import QuebecLaw.ElectedMunicipalPension.PartitionRegulation

namespace QuebecLaw.ElectedMunicipalPension.PartitionRegulationAdditional

open Std.Internal

/-- Independent confirmation of the applicable regulation and transition. -/
structure Applicability where
  verifiedRegulationApplies : Prop

private def cappedEarlyReduction (months : Nat) : Rat :=
  let rate := (mkRat (Int.ofNat months) 1) * (33/10000)
  if rate < 65/100 then rate else 65/100

/-- Section 1. Core statement application documents and conditional certificates. -/
def statementApplication (law : Applicability)
    (identities employerCertified prescribedProceedingEvidence : Prop)
    (married civilUnion marriageCertificate civilUnionCertificate : Prop) : Prop :=
  law.verifiedRegulationApplies ∧ (identities ∧ employerCertified ∧ prescribedProceedingEvidence ∧ (married → marriageCertificate) ∧ (civilUnion → civilUnionCertificate))

/-- Section 1.1. Both signatures, attestations, employer certification and conditional child attestation. -/
def formerCohabitantStatement (law : Applicability)
    (bothSigned attestStatus attestCohabitation employerCertified inOneToThreeYearWindow childAttested : Prop) : Prop :=
  law.verifiedRegulationApplies ∧ (bothSigned ∧ attestStatus ∧ attestCohabitation ∧ employerCertified ∧ (inOneToThreeYearWindow → childAttested))

/-- Section 3. Values an unexercised former member option at the greater benefit. -/
def unexercisedFormerMemberOptionValue (law : Applicability)
    (formerMemberWithUnexercisedOption : Prop)
    (refund deferred assessed : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (formerMemberWithUnexercisedOption ∧ assessed = (if refund < deferred then deferred else refund))

/-- Section 5. Ordinary proration where recognized overlap is known. -/
def reducedTransferServiceDuringUnion (law : Applicability)
    (transferred recognized overlap credited : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (0 < recognized ∧ transferred < recognized ∧ credited = transferred * overlap / recognized)

/-- Section 6. Refund value plus accrued statutory interest at assessment. -/
def refundAssessmentValue (law : Applicability)
    (contributions statutoryInterest assessed : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (assessed = contributions + statutoryInterest)

/-- Section 8. Uses actuarial value for benefits paid or payable on application. -/
def inPaymentBenefitAssessmentValue (law : Applicability)
    (paidOrWouldBePaidOnApplication : Prop)
    (actuarial assessed : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (paidOrWouldBePaidOnApplication ∧ assessed = actuarial)

/-- Section 9. Identifies the R-15.1 r.6 interpretive references for three destinations. -/
def destinationDefinitionReference (law : Applicability)
    (destination : PartitionRegulation.Destination)
    (sections : List Nat) : Prop :=
  law.verifiedRegulationApplies ∧ (match destination with
    | .lifeIncomeFund => sections = [18, 19]
    | .lockedInAccount | .annuity => sections = [29, 30]
    | _ => False)

/-- Section 10. Requires prior Division I assessment application and identification information. -/
def paymentApplicationPrerequisites (law : Applicability)
    (priorAssessment underDivisionI applicantIdentities : Prop) : Prop :=
  law.verifiedRegulationApplies ∧ (priorAssessment ∧ underDivisionI ∧ applicantIdentities)

/-- Section 11. Alternative evidence for spouses under section 63.1.1. -/
def cohabitantPaymentAgreementEvidence (law : Applicability)
    (signedAgreementBeforeNotaryOrAttorney swornDeclarationSignedByBoth : Prop)
    (months : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (signedAgreementBeforeNotaryOrAttorney ∨ (swornDeclarationSignedByBoth ∧ months ≤ 12))

/-- Section 15. Reduces refunds by the spouse award plus statutory interest. -/
def recalculateContributionRefund (law : Applicability)
    (refund principal accruedInterest reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = refund - (principal + accruedInterest))

/-- Section 16. Subtracts the spouse-equivalent pension in the election-date branch. -/
def electionLinkedPensionReduction (law : Applicability)
    (pension spouseEquivalent reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = pension - spouseEquivalent)

/-- Section 17. Subtracts spouse-equivalent pension from the pension paid or payable on application. -/
def inPaymentPensionReduction (law : Applicability)
    (pension spouseEquivalent reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = pension - spouseEquivalent)

/-- Section 18. Applies monthly early reduction and the 65 percent cap in the age-60 branch. -/
def deferredPensionEarlyReduction (law : Applicability)
    (months : Nat)
    (indexed reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = indexed * (1 - cappedEarlyReduction months))

/-- Section 19. Applies the same monthly reduction and cap relative to the election-linked date. -/
def electionLinkedEarlyReduction (law : Applicability)
    (months : Nat)
    (indexed reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = indexed * (1 - cappedEarlyReduction months))

/-- Section 20. Adds one-half percent per month to the indexed amount. -/
def inPaymentMonthlyIncrease (law : Applicability)
    (months : Nat)
    (indexed increased : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (increased = indexed * (1 + (mkRat (Int.ofNat months) 1)/200))

/-- Section 21. Subtracts the indexed prior reduction from the recalculated pension. -/
def recalculatedPensionReduction (law : Applicability)
    (pension indexedPriorReduction reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = pension - indexedPriorReduction)

/-- Section 22. Deducts spouse award plus interest excluding pension-payment periods. -/
def deathRefundReduction (law : Applicability)
    (refund award interestOutsidePensionPayment reduced : Rat) : Prop :=
  law.verifiedRegulationApplies ∧ (reduced = refund - award - interestOutsidePensionPayment)

/-- Section 22.1. Uses original assessment method and assumptions for adjustments under sections 18–20. -/
def sameActuarialBasis (law : Applicability)
    (adjustmentSection : Nat)
    (sameMethod sameAssumptions : Prop) : Prop :=
  law.verifiedRegulationApplies ∧ ((adjustmentSection = 18 ∨ adjustmentSection = 19 ∨ adjustmentSection = 20) ∧ sameMethod ∧ sameAssumptions)

end QuebecLaw.ElectedMunicipalPension.PartitionRegulationAdditional
