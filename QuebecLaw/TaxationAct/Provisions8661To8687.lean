import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions8661To8687

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

def patentRecaptureDeemedPartOneTax (c : Context) (paidTaxUnder1175Point28Point0Point2 : Prop)
    (taxPaid deemedTax : Nat) : Prop :=
  c.sectionApplies "1175.28.0.3" ∧ paidTaxUnder1175Point28Point0Point2 ∧ deemedTax = taxPaid

def patentAssessmentRuleIncorporated (c : Context) (overriddenInPart : Prop)
    (sectionNumber : Nat) : Prop :=
  c.sectionApplies "1175.28.0.4" ∧ ¬ overriddenInPart ∧
    1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024

inductive ProtectionType where
  | protectedInvention | protectedPlantVariety | protectedSoftware | other
  deriving DecidableEq

def legalProtectionType (c : Context) (kind : ProtectionType) : Prop :=
  c.sectionApplies "1175.28.0.5" ∧ kind ≠ .other

def intellectualPropertyDeductionRecapture (c : Context)
    (priorSection737Point18Point44Deduction qualifyingEvent : Prop)
    (aggregateNotionalDifferences earlierRecapture tax : Nat) : Prop :=
  c.sectionApplies "1175.28.0.6" ∧ priorSection737Point18Point44Deduction ∧ qualifyingEvent ∧
    tax = aggregateNotionalDifferences - earlierRecapture

def finalProtectionDenialTriggersRecapture (c : Context)
    (applicationForQualifiedAsset denied decisionCanStillBeAppealed : Prop) : Prop :=
  c.sectionApplies "1175.28.0.7" ∧ applicationForQualifiedAsset ∧ denied ∧ ¬ decisionCanStillBeAppealed

def intellectualPropertyRecaptureDeemedPartOneTax (c : Context) (taxPaidUnder1175Point28Point0Point6 : Prop)
    (taxPaid deemedTax : Nat) : Prop :=
  c.sectionApplies "1175.28.0.8" ∧ taxPaidUnder1175Point28Point0Point6 ∧ deemedTax = taxPaid

def intellectualPropertyAssessmentRuleIncorporated (c : Context) (overriddenInPart : Prop)
    (sectionNumber : Nat) : Prop :=
  c.sectionApplies "1175.28.0.9" ∧ ¬ overriddenInPart ∧
    1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024

inductive GeneralRecaptureTerm where
  | fiscalPeriod | person | taxationYear

def generalRecaptureTermUsesPartOne (c : Context) (term : GeneralRecaptureTerm)
    (contextRequiresAnotherMeaning : Prop) : Prop :=
  c.sectionApplies "1175.28.1" ∧ ¬ contextRequiresAnotherMeaning ∧
    (term = .fiscalPeriod ∨ term = .person ∨ term = .taxationYear)

def enclosureFormsPartOfRulingOrCertificate (c : Context)
    (enclosedWithRelevantDocument itselfRulingOrCertificate : Prop) : Prop :=
  c.sectionApplies "1175.28.2" ∧ enclosedWithRelevantDocument ∧ ¬ itselfRulingOrCertificate

def advanceRulingDeemedRevoked (c : Context)
    (qualifyingPropertyRuling rulingCeasesToBeInForce certificateIssued certificateRevoked : Prop) : Prop :=
  c.sectionApplies "1175.28.3" ∧ qualifyingPropertyRuling ∧
    ((rulingCeasesToBeInForce ∧ ¬ certificateIssued) ∨ (certificateIssued ∧ certificateRevoked))

def modifiedDocumentDeemedReplacement (c : Context)
    (qualifyingDocument modifiedAtTime alreadyReplaced : Prop) : Prop :=
  c.sectionApplies "1175.28.4" ∧ qualifyingDocument ∧ modifiedAtTime ∧ ¬ alreadyReplaced

def revokedDocumentTreatedAsNeverIssued (c : Context)
    (computationWithinListedProvisions qualifyingDocumentRevoked : Prop) : Prop :=
  c.sectionApplies "1175.28.5" ∧ computationWithinListedProvisions ∧ qualifyingDocumentRevoked

def directCreditRecaptureTrigger (c : Context)
    (priorCreditWithinListedDivisions byReasonOfPartnershipMembership documentRequiredForCredit
      documentRevokedOrReplaced overridingSpecialRule : Prop) : Prop :=
  c.sectionApplies "1175.28.6" ∧ priorCreditWithinListedDivisions ∧ ¬ byReasonOfPartnershipMembership ∧
    documentRequiredForCredit ∧ documentRevokedOrReplaced ∧ ¬ overridingSpecialRule

def subsequentDirectRecaptureCap (c : Context)
    (subsequentLiabilityWithinListedParts priorSection1175Point28Point6Tax : Prop)
    (otherwisePayable attributedPriorTax payable : Nat) : Prop :=
  c.sectionApplies "1175.28.7" ∧ subsequentLiabilityWithinListedParts ∧
    priorSection1175Point28Point6Tax ∧ payable ≤ otherwisePayable - attributedPriorTax

def directRecapturePortionDeemedRepayment (c : Context)
    (taxPaidForFirstAggregate inExcludedTaxDivision statutoryAssistanceException : Prop)
    (attributablePortion deemedRepayment : Nat) : Prop :=
  c.sectionApplies "1175.28.8" ∧ taxPaidForFirstAggregate ∧ ¬ inExcludedTaxDivision ∧
    ¬ statutoryAssistanceException ∧ deemedRepayment = attributablePortion

def partnershipCreditRecaptureTrigger (c : Context)
    (priorListedCreditFromMembershipAtFiscalPeriodEnd requiredDocumentRevokedOrReplacedInLaterFiscalPeriod
      overridingSpecialRule : Prop) : Prop :=
  c.sectionApplies "1175.28.9" ∧ priorListedCreditFromMembershipAtFiscalPeriodEnd ∧
    requiredDocumentRevokedOrReplacedInLaterFiscalPeriod ∧ ¬ overridingSpecialRule

def subsequentPartnershipRecaptureCap (c : Context)
    (listedSubsequentLiability priorSection1175Point28Point9Tax : Prop)
    (otherwisePayable attributedPriorTaxUsingLaterProportion payable : Nat) : Prop :=
  c.sectionApplies "1175.28.10" ∧ listedSubsequentLiability ∧ priorSection1175Point28Point9Tax ∧
    payable ≤ otherwisePayable - attributedPriorTaxUsingLaterProportion

def interposedPartnershipMembershipDeemed (c : Context)
    (priorCreditForGivenPartnershipExpenses fiscalPeriodsAlign interposedPartnershipMemberAtPeriodEnd
      personMemberOrDeemedMemberOfInterposedPartnership : Prop) : Prop :=
  c.sectionApplies "1175.28.10.1" ∧ priorCreditForGivenPartnershipExpenses ∧ fiscalPeriodsAlign ∧
    interposedPartnershipMemberAtPeriodEnd ∧ personMemberOrDeemedMemberOfInterposedPartnership

def partnershipRecapturePortionDeemedRepayment (c : Context)
    (taxPaidForFirstAggregateUnder1175Point28Point9 inExcludedTaxDivision statutoryAssistanceException : Prop)
    (attributablePortion partnershipDeemedRepayment : Nat) : Prop :=
  c.sectionApplies "1175.28.11" ∧ taxPaidForFirstAggregateUnder1175Point28Point9 ∧
    ¬ inExcludedTaxDivision ∧ ¬ statutoryAssistanceException ∧
    partnershipDeemedRepayment = attributablePortion

def benefitCertificateRecaptureTrigger (c : Context)
    (receivedBenefitListedInSecondParagraph certificateRequiredForBenefit
      revokedOrReplacedInModificationYear overridingSpecialRule : Prop) : Prop :=
  c.sectionApplies "1175.28.12" ∧ receivedBenefitListedInSecondParagraph ∧
    certificateRequiredForBenefit ∧ revokedOrReplacedInModificationYear ∧ ¬ overridingSpecialRule

def subsequentBenefitRecaptureCap (c : Context)
    (listedSubsequentTax priorSection1175Point28Point12Tax : Prop)
    (otherwisePayable attributablePriorTax payable : Nat) : Prop :=
  c.sectionApplies "1175.28.13" ∧ listedSubsequentTax ∧ priorSection1175Point28Point12Tax ∧
    payable ≤ otherwisePayable - attributablePriorTax

def benefitRecapturePortionDeemedPartOneTax (c : Context)
    (paidSection1175Point28Point12Tax : Prop) (portionUnderParagraphThreeA deemedTax : Nat) : Prop :=
  c.sectionApplies "1175.28.14" ∧ paidSection1175Point28Point12Tax ∧ deemedTax = portionUnderParagraphThreeA

def partnershipPayrollBenefitRecaptureTrigger (c : Context)
    (memberAtRelevantFiscalPeriodEnd qualifyingPayrollContributionRelief documentRequiredForRelief
      revokedOrReplacedInParticularFiscalPeriod overridingPartSixPointThree : Prop) : Prop :=
  c.sectionApplies "1175.28.15" ∧ memberAtRelevantFiscalPeriodEnd ∧ qualifyingPayrollContributionRelief ∧
    documentRequiredForRelief ∧ revokedOrReplacedInParticularFiscalPeriod ∧ ¬ overridingPartSixPointThree

def laterProjectPayrollRecaptureCap (c : Context)
    (taxOtherwiseDueUnder1175Point27 : Prop) (otherwisePayable attributablePriorTax payable : Nat) : Prop :=
  c.sectionApplies "1175.28.16" ∧ taxOtherwiseDueUnder1175Point27 ∧
    payable ≤ otherwisePayable - attributablePriorTax

def partnershipPayrollRecaptureDeemedContribution (c : Context)
    (paidTaxForPartnershipUnder1175Point28Point15 : Prop) (taxPaid deemedContribution : Nat) : Prop :=
  c.sectionApplies "1175.28.17" ∧ paidTaxForPartnershipUnder1175Point28Point15 ∧
    deemedContribution = taxPaid

def documentChangeAssessmentBalanceDueDay (c : Context)
    (qualifyingDocumentRevokedOrReplaced triggeredTaxUnderPart : Prop)
    (noticeDate ordinaryBalanceDueDay deemedBalanceDueDay : Nat) : Prop :=
  c.sectionApplies "1175.28.17.1" ∧ qualifyingDocumentRevokedOrReplaced ∧
    triggeredTaxUnderPart ∧ deemedBalanceDueDay = min noticeDate ordinaryBalanceDueDay

def generalRecaptureAssessmentRuleIncorporated (c : Context) (overriddenInPart : Prop)
    (sectionNumber : Nat) : Prop :=
  c.sectionApplies "1175.28.18" ∧ ¬ overriddenInPart ∧
    (sectionNumber = 1001 ∨ (1005 ≤ sectionNumber ∧ sectionNumber ≤ 1024))

end QuebecLaw.TaxationAct.Provisions8661To8687
