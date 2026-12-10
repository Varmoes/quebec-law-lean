import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions8641To8660

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

def propertyTaxDeemedAssistanceRepaid (c : Context) (corporationPaidPartTaxForProperty : Prop)
    (taxPaid assistanceDeemedRepaid : Nat) : Prop :=
  c.sectionApplies "1175.19.2.2" ∧ corporationPaidPartTaxForProperty ∧ assistanceDeemedRepaid = taxPaid

inductive CapitalTaxRule where
  | sections17To21 | firstParagraph549 | section564AsTo549 | sections1000To1024
  | paragraph1027b | sections1037To1079Point16 | section1129Point0Point0Point2 | other
  deriving DecidableEq

def earlierCapitalTaxRuleApplies (c : Context) (rule : CapitalTaxRule) (inconsistent : Prop) : Prop :=
  c.sectionApplies "1175.19.3" ∧ rule ≠ .other ∧ ¬ inconsistent

inductive VesselTerm where
  | eligibleAcquisitionCosts | eligibleConversionCosts | eligibleVessel
  | filingDueDate | fiscalPeriod | taxationYear

def vesselTermSource : VesselTerm → String
  | .eligibleAcquisitionCosts | .eligibleConversionCosts | .eligibleVessel => "Part IV"
  | .filingDueDate => "section 1"
  | .fiscalPeriod | .taxationYear => "Part I"

def vesselTermUsesSource (c : Context) (term : VesselTerm) (source : String) : Prop :=
  c.sectionApplies "1175.20" ∧ source = vesselTermSource term

def acquisitionCostRepaymentTax (c : Context)
    (qualifyingPriorPropertyDeduction qualifyingDirectOrPartnershipRepayment
      recaptureUnder1175Point21Point0Point1 : Prop)
    (aggregateNotionalDifferences priorRepaymentTax tax : Nat) : Prop :=
  c.sectionApplies "1175.21" ∧ qualifyingPriorPropertyDeduction ∧
    qualifyingDirectOrPartnershipRepayment ∧ ¬ recaptureUnder1175Point21Point0Point1 ∧
    tax = aggregateNotionalDifferences - priorRepaymentTax

def propertyUseOrCertificateRecapture (c : Context)
    (qualifyingPriorPropertyDeduction qualifyingCessationOfQuebecUse
      qualifyingCertificateRevocation : Prop) (aggregateNotionalDifferences priorSection1175Point21Tax tax : Nat) : Prop :=
  c.sectionApplies "1175.21.0.1" ∧ qualifyingPriorPropertyDeduction ∧
    (qualifyingCessationOfQuebecUse ∨ qualifyingCertificateRevocation) ∧
    tax = aggregateNotionalDifferences - priorSection1175Point21Tax

def vesselCostRepaymentTax (c : Context)
    (qualifyingPriorVesselDeduction qualifyingVesselCostRepayment : Prop)
    (aggregateNotionalDifferences priorVesselRepaymentTax tax : Nat) : Prop :=
  c.sectionApplies "1175.21.1" ∧ qualifyingPriorVesselDeduction ∧ qualifyingVesselCostRepayment ∧
    tax = aggregateNotionalDifferences - priorVesselRepaymentTax

def capitalRecaptureDeemedPartFourTax (c : Context) (corporationPaidTaxUnderThisPartInYear : Prop)
    (paid deemedPartFourTax : Nat) : Prop :=
  c.sectionApplies "1175.21.2" ∧ corporationPaidTaxUnderThisPartInYear ∧ deemedPartFourTax = paid

def propertyRevocationAssessmentBalanceDueDay (c : Context)
    (qualifyingCertificateRevocation triggeredSection1175Point21Point0Point1Tax : Prop)
    (noticeSentOn ordinaryBalanceDueDay deemedBalanceDueDay : Nat) : Prop :=
  c.sectionApplies "1175.21.3" ∧ qualifyingCertificateRevocation ∧
    triggeredSection1175Point21Point0Point1Tax ∧ deemedBalanceDueDay = min noticeSentOn ordinaryBalanceDueDay

def propertyRecaptureIncorporatedRuleApplies (c : Context) (rule : CapitalTaxRule)
    (inconsistent : Prop) : Prop :=
  c.sectionApplies "1175.22" ∧ rule ≠ .other ∧ rule ≠ .section1129Point0Point0Point2 ∧ ¬ inconsistent

def majorInvestmentProjectUsesPersonDefinition (c : Context)
    (satisfiesSection737Point18Point14WithPersonSubstitution : Prop) : Prop :=
  c.sectionApplies "1175.23" ∧ satisfiesSection737Point18Point14WithPersonSubstitution

def initialProjectCertificateRevocationTax (c : Context)
    (initialCertificateRevoked amountDeterminedUnder94Point0Point3Point2 : Prop)
    (determinedAmount tax : Nat) : Prop :=
  c.sectionApplies "1175.24" ∧ initialCertificateRevoked ∧ amountDeterminedUnder94Point0Point3Point2 ∧
    tax = determinedAmount

def partnershipProjectCertificateRevocationTax (c : Context)
    (initialCertificateRevoked partnershipAmountDetermined memberAtFiscalPeriodEnd : Prop)
    (determinedAmount agreedProportion tax : Rat) : Prop :=
  c.sectionApplies "1175.25" ∧ initialCertificateRevoked ∧ partnershipAmountDetermined ∧
    memberAtFiscalPeriodEnd ∧ tax = determinedAmount * agreedProportion

def annualProjectCertificateRevocationTax (c : Context)
    (annualCertificateRevoked qualifyingDeductionReductionOrWages : Prop)
    (incomeTaxDifferences capitalTaxDifferences contributionDifferenceNotOtherwisePayable tax : Nat) : Prop :=
  c.sectionApplies "1175.26" ∧ annualCertificateRevoked ∧ qualifyingDeductionReductionOrWages ∧
    tax = incomeTaxDifferences + capitalTaxDifferences + contributionDifferenceNotOtherwisePayable

def partnershipAnnualProjectCertificateRevocationTax (c : Context)
    (annualCertificateRevoked memberAtQualifyingFiscalPeriodEnd wagesInRelevantCalendarYear : Prop)
    (contributionDifferenceNotOtherwisePayable agreedProportion tax : Rat) : Prop :=
  c.sectionApplies "1175.27" ∧ annualCertificateRevoked ∧ memberAtQualifyingFiscalPeriodEnd ∧
    wagesInRelevantCalendarYear ∧ tax = contributionDifferenceNotOtherwisePayable * agreedProportion

/-- Section 1175.27.1(b), for Part I, Book III, Title III. -/
def partnershipProjectTaxDeemedAssistanceRepaid (c : Context) (taxPaidUnder1175Point25 : Prop)
    (taxPaid deemedPartnershipRepayment : Nat) : Prop :=
  c.sectionApplies "1175.27.1" ∧ taxPaidUnder1175Point25 ∧ deemedPartnershipRepayment = taxPaid

def projectRevocationAssessmentBalanceDueDay (c : Context)
    (certificateRevoked triggeredTaxUnderThisPart : Prop)
    (noticeSentOn ordinaryBalanceDueDay deemedBalanceDueDay : Nat) : Prop :=
  c.sectionApplies "1175.27.2" ∧ certificateRevoked ∧ triggeredTaxUnderThisPart ∧
    deemedBalanceDueDay = min noticeSentOn ordinaryBalanceDueDay

def projectAssessmentRulesIncorporated (c : Context) (overriddenInPart : Prop) (sectionNumber : Nat) : Prop :=
  c.sectionApplies "1175.28" ∧ ¬ overriddenInPart ∧
    (sectionNumber = 1001 ∨ (1005 ≤ sectionNumber ∧ sectionNumber ≤ 1024))

def historicalProjectReferenceUsesYearConcerned (c : Context)
    (referenceEnumeratedInSection : Prop) (yearConcerned versionYear : Nat) : Prop :=
  c.sectionApplies "1175.28.0.0.1" ∧ referenceEnumeratedInSection ∧ versionYear = yearConcerned

inductive PatentRecaptureTerm where
  | corporation | qualifiedPatentedPart | qualifiedProperty | taxationYear

def patentRecaptureDefinitionSource : PatentRecaptureTerm → String
  | .corporation | .taxationYear => "Part I"
  | .qualifiedPatentedPart | .qualifiedProperty => "737.18.36 first paragraph"

def patentRecaptureTermUsesSource (c : Context) (term : PatentRecaptureTerm) (source : String) : Prop :=
  c.sectionApplies "1175.28.0.1" ∧ source = patentRecaptureDefinitionSource term

def qualifiedPatentRecaptureTax (c : Context)
    (priorSection737Point18Point40DeductionForIncorporatedPart qualifyingSubsequentEvent : Prop)
    (aggregateNotionalOverRealTax tax : Nat) : Prop :=
  c.sectionApplies "1175.28.0.2" ∧ priorSection737Point18Point40DeductionForIncorporatedPart ∧
    qualifyingSubsequentEvent ∧ tax = aggregateNotionalOverRealTax

end QuebecLaw.TaxationAct.Provisions8641To8660
