namespace QuebecLaw.TaxationAct.Provisions7741To8040

/-- Establish the applicable tax year, statutory edition, and any savings before using a scoped rule. -/
def inApplicableEdition (editionVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ scopedRule

/-- I-3, s. 1121.10. December timing test for deemed payment at the December 15 year-end. -/
def section1121_10 (verifiedDecemberClose : Prop) (day : Nat) : Prop :=
  verifiedDecemberClose ∧ 15 < day ∧ day ≤ 31

/-- I-3, s. 1121.11. Deemed beneficiary branch for a §1121.10 payment. -/
def section1121_11 (deemedPaidDecember15 notThenBeneficiary : Prop) : Prop :=
  deemedPaidDecember15 ∧ notThenBeneficiary

/-- I-3, s. 1121.12. Addition of a verified designated amount to trust income. -/
def section1121_12 (trustIncome designatedAmount : Int) : Int :=
  trustIncome + designatedAmount

/-- I-3, s. 1121.13. Following-year deduction capped at the lesser of designation and total allocations. -/
def section1121_13 (designated allocatedTotal : Nat) : Nat :=
  min designated allocatedTotal

/-- I-3, s. 1121.14. Change of beneficiaries in the transaction series disapplies §1121.13. -/
def section1121_14 (reasonablyPartOfSeriesWithBeneficiaryChange : Prop) : Prop :=
  reasonablyPartOfSeriesWithBeneficiaryChange

/-- I-3, s. 1122. Canadian incorporation and continuous classification inputs. -/
def section1122 (incorporatedInCanada verifiedContinuousConditions : Prop) : Prop :=
  incorporatedInCanada ∧ verifiedContinuousConditions

/-- I-3, s. 1122.1. Loss of status after the earlier statutory cutoff where both dates are established. -/
def section1122_1 (yearEnd capitalIncrease lastPre2003YearEnd : Nat) : Prop :=
  min capitalIncrease lastPre2003YearEnd < yearEnd

/-- I-3, s. 1123. Prescribed conditions are necessary for classification for the year. -/
def section1123 (otherwiseQualified prescribedConditions : Prop) : Prop :=
  otherwiseQualified ∧ prescribedConditions

/-- I-3, s. 1124. Date and §544 threshold for special amalgamation treatment. -/
def section1124 (amalgamationDate : Nat) (newCorporationUnder544 : Prop) : Prop :=
  19710618 < amalgamationDate ∧ newCorporationUnder544

/-- I-3, s. 1125. Domestic classification displaced outside the listed purposes. -/
def section1125 (otherwiseCanadian nonResidentOwned exceptedPurpose : Prop) : Prop :=
  otherwiseCanadian ∧ nonResidentOwned ∧ ¬ exceptedPurpose

/-- I-3, s. 1125.1. A valid federal election starts a new deemed taxation year. -/
def section1125_1 (federalElectionValid : Bool) (electionTime : Nat) : Option Nat :=
  if federalElectionValid then some electionTime else none

/-- I-3, s. 1126. Income component from gains and allowable losses on taxable Canadian property. -/
def section1126 (taxableGains allowableLosses : Int) : Int :=
  taxableGains - allowableLosses

/-- I-3, s. 1127. Taxable income with only the prescribed disposition deduction. -/
def section1127 (income prescribedDeduction : Int) : Int :=
  income - prescribedDeduction

/-- I-3, s. 1128. Excess of targeted gains over current and relevant carried losses before rates and overall cap. -/
def section1128 (currentGain currentLoss carriedLoss : Nat) : Nat :=
  currentGain - (currentLoss + carriedLoss)

/-- I-3, s. 1129. Part I applies with necessary modifications subject to rules in this Book. -/
def section1129 (bookProvidesOtherwise : Prop) : Prop :=
  ¬ bookProvidesOtherwise

/-- I-3, s. 1129.0.0.1. Assistance definitions imported from §1029.6.0.0.1 for the listed Parts. -/
def section1129_0_0_1 (listedPart : Prop) (verifiedDivisionReference : String) : Prop :=
  listedPart ∧ verifiedDivisionReference = "1029.6.0.0.1"

/-- I-3, s. 1129.0.0.2. Obtained benefit after April 21, 2005 that would have been taken into account if timely. -/
def section1129_0_0_2 (eventDate : Nat) (benefitObtained wouldHaveReducedBasisIfTimely : Prop) : Prop :=
  20050421 < eventDate ∧ benefitObtained ∧ wouldHaveReducedBasisIfTimely

/-- I-3, s. 1129.0.0.3. Post-cutoff alternative benefit states. -/
def section1129_0_0_3 (eventDate : Nat) (benefitObtained entitledToBenefit reasonablyExpectedBenefit : Prop) : Prop :=
  20050421 < eventDate ∧ (benefitObtained ∨ entitledToBenefit ∨ reasonablyExpectedBenefit)

/-- I-3, s. 1129.0.0.4. Repayment under legal obligation after April 21, 2005. -/
def section1129_0_0_4 (paymentDate : Nat) (legalObligation verifiedRepayment : Prop) : Prop :=
  20050421 < paymentDate ∧ legalObligation ∧ verifiedRepayment

/-- I-3, s. 1129.0.0.4.1. Common inputs for the deemed membership rule. -/
def section1129_0_0_4_1 (partnershipInterposed priorCreditOnGivenPartnershipExpense : Prop) : Prop :=
  partnershipInterposed ∧ priorCreditOnGivenPartnershipExpense

/-- I-3, s. 1129.0.0.4.2. Earlier of the assessment notice date and ordinary balance-due day for §1037. -/
def section1129_0_0_4_2 (assessmentDate ordinaryBalanceDue : Nat) : Nat :=
  min assessmentDate ordinaryBalanceDue

/-- I-3, s. 1129.0.0.5. Imported sections subject to exceptions and necessary modifications. -/
def section1129_0_0_5 (sectionNumber : Nat) (exception : Prop) : Prop :=
  (sectionNumber = 6 ∨ (17 ≤ sectionNumber ∧ sectionNumber ≤ 21)) ∧ ¬ exception

/-- I-3, s. 1129.0.0.6. A repealed provision is read as it stood in the taxation year concerned. -/
def section1129_0_0_6 (repealedDivisionRef : Prop) (referencedYear assessmentYear : Nat) : Prop :=
  repealedDivisionRef ∧ referencedYear = assessmentYear

/-- I-3, s. 1129.0.1. First express statutory definition reference to §1029.8.17. -/
def section1129_0_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.17"

/-- I-3, s. 1129.0.2. Gateway for special tax referring to §1029.7 with verified additional trigger or membership facts. -/
def section1129_0_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.7" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.3. Gateway for special tax referring to §1029.8 with verified membership and trigger facts. -/
def section1129_0_3 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.4. Gateway for special tax referring to §1029.8.6 with verified additional trigger or membership facts. -/
def section1129_0_4 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.6" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.5. Gateway for special tax referring to §1029.8.7 with verified membership and trigger facts. -/
def section1129_0_5 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.7" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.6. Gateway for special tax referring to §1029.8.9.0.3 with verified additional trigger or membership facts. -/
def section1129_0_6 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.9.0.3" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.7. Gateway for special tax referring to §1029.8.9.0.4 with verified membership and trigger facts. -/
def section1129_0_7 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.9.0.4" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.8. Gateway for special tax referring to §1029.8.10 or §1029.8.16.1.4 with verified additional trigger or membership facts. -/
def section1129_0_8 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.10" ∨ creditSource = "1029.8.16.1.4") ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.9. Gateway for special tax referring to §1029.8.11 or §1029.8.16.1.5 with verified membership and trigger facts. -/
def section1129_0_9 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.11" ∨ creditSource = "1029.8.16.1.5") ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.9.1. Gateway for special tax referring to §1029.8.16.6 with verified additional trigger or membership facts. -/
def section1129_0_9_1 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.16.6" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.9.1.1. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_0_9_1_1 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.0.10. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_0_10 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.0.10.1. First express statutory definition reference to §248. -/
def section1129_0_10_1 (definitionSource : String) : Prop :=
  definitionSource = "248"

/-- I-3, s. 1129.0.10.2. Gateway for special tax referring to §1029.7. -/
def section1129_0_10_2 (creditSource : String) : Prop :=
  creditSource = "1029.7"

/-- I-3, s. 1129.0.10.3. Gateway for special tax referring to §1029.8 with verified additional trigger or membership facts. -/
def section1129_0_10_3 (creditSource : String) (verifiedPartnershipMembership : Prop) : Prop :=
  creditSource = "1029.8" ∧ verifiedPartnershipMembership

/-- I-3, s. 1129.0.10.4. Gateway for special tax referring to §1029.8.10 or §1029.8.16.1.4. -/
def section1129_0_10_4 (creditSource : String) : Prop :=
  (creditSource = "1029.8.10" ∨ creditSource = "1029.8.16.1.4")

/-- I-3, s. 1129.0.10.5. Gateway for special tax referring to §1029.8.11 or §1029.8.16.1.5 with verified additional trigger or membership facts. -/
def section1129_0_10_5 (creditSource : String) (verifiedPartnershipMembership : Prop) : Prop :=
  (creditSource = "1029.8.11" ∨ creditSource = "1029.8.16.1.5") ∧ verifiedPartnershipMembership

/-- I-3, s. 1129.0.10.6. Property cost capped at acquisition payment to the transferor. -/
def section1129_0_10_6 (otherwiseComputedCost amountPaidToTransferor : Nat) : Nat :=
  min otherwiseComputedCost amountPaidToTransferor

/-- I-3, s. 1129.0.10.7. Non-arm’s-length transfer exception with verified qualifying acquisition cost. -/
def section1129_0_10_7 (nonArmLengthTransfer qualifyingAcquisitionCost : Prop) : Prop :=
  nonArmLengthTransfer ∧ qualifyingAcquisitionCost

/-- I-3, s. 1129.0.10.8. Purchaser classification and taxation-year nexus for the special tax. -/
def section1129_0_10_8 (verifiedPurchaser qualifyingTaxationYear : Prop) : Prop :=
  verifiedPurchaser ∧ qualifyingTaxationYear

/-- I-3, s. 1129.0.10.9. Member at period end and fiscal period ending in the taxpayer’s taxation year. -/
def section1129_0_10_9 (memberAtPeriodEnd : Prop) (periodEnd yearStart yearEnd : Nat) : Prop :=
  memberAtPeriodEnd ∧ yearStart ≤ periodEnd ∧ periodEnd ≤ yearEnd

/-- I-3, s. 1129.0.10.9.1. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_0_10_9_1 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.0.10.10. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_0_10_10 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.0.10.11. First express statutory definition reference to §1029.8.21.16.1. -/
def section1129_0_10_11 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.21.16.1"

/-- I-3, s. 1129.0.10.12. Gateway for special tax referring to §1029.8.21.16.13 with verified additional trigger or membership facts. -/
def section1129_0_10_12 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.21.16.13" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.10.13. Gateway for special tax referring to §1029.8.21.16.13. -/
def section1129_0_10_13 (creditSource : String) : Prop :=
  creditSource = "1029.8.21.16.13"

/-- I-3, s. 1129.0.10.14. Gateway for special tax referring to §1029.8.21.16.14 with verified membership and trigger facts. -/
def section1129_0_10_14 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.21.16.14" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.10.15. Gateway for special tax referring to §1029.8.21.16.14 with verified additional trigger or membership facts. -/
def section1129_0_10_15 (creditSource : String) (verifiedPartnershipMembership : Prop) : Prop :=
  creditSource = "1029.8.21.16.14" ∧ verifiedPartnershipMembership

/-- I-3, s. 1129.0.10.16. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_0_10_16 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.0.10.17. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_0_10_17 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.0.11. First express statutory definition reference to §1029.8.21.17. -/
def section1129_0_11 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.21.17"

/-- I-3, s. 1129.0.12. Gateway for special tax referring to §1029.8.21.22 with verified additional trigger or membership facts. -/
def section1129_0_12 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.21.22" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.13. Gateway for special tax referring to §1029.8.21.23 with verified membership and trigger facts. -/
def section1129_0_13 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.21.23" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.14. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_0_14 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.0.15. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_0_15 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.0.16. First express statutory definition reference to §1029.8.21.32. -/
def section1129_0_16 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.21.32"

/-- I-3, s. 1129.0.17. Gateway for special tax referring to §1029.8.21.42 or §1029.8.21.44 with verified additional trigger or membership facts. -/
def section1129_0_17 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.21.42" ∨ creditSource = "1029.8.21.44") ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.0.18. Covered expenditure or cost input for the §1129.0.17 computation. -/
def section1129_0_18 (relatedExpenditure : Prop) (computationUnderSection : String) : Prop :=
  relatedExpenditure ∧ computationUnderSection = "1129.0.17"

/-- I-3, s. 1129.0.20. Covered expenditure or cost input for the §1129.0.17 computation. -/
def section1129_0_20 (relatedExpenditure : Prop) (computationUnderSection : String) : Prop :=
  relatedExpenditure ∧ computationUnderSection = "1129.0.17"

/-- I-3, s. 1129.0.21. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_0_21 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.0.22. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_0_22 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.1. First express statutory definition reference to §1029.8.34. -/
def section1129_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.34"

/-- I-3, s. 1129.2. Gateway for special tax referring to §1029.8.35 with verified additional trigger or membership facts. -/
def section1129_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.35" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.3. Scope inputs for special treatment of tax paid in the Part I computation. -/
def section1129_3 (paidUnderSpecialTax relatedExpenditure statutoryException : Prop) : Prop :=
  paidUnderSpecialTax ∧ relatedExpenditure ∧ ¬ statutoryException

/-- I-3, s. 1129.4. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.1. First express statutory definition reference to §1029.8.36.0.0.1. -/
def section1129_4_0_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.1"

/-- I-3, s. 1129.4.0.2. Gateway for special tax referring to §1029.8.36.0.0.2 with verified additional trigger or membership facts. -/
def section1129_4_0_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.2" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.3. Scope inputs for special treatment of tax paid in the Part I computation. -/
def section1129_4_0_3 (paidUnderSpecialTax relatedExpenditure statutoryException : Prop) : Prop :=
  paidUnderSpecialTax ∧ relatedExpenditure ∧ ¬ statutoryException

/-- I-3, s. 1129.4.0.4. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_4 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.5. First express statutory definition reference to §1029.8.36.0.0.4. -/
def section1129_4_0_5 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.4"

/-- I-3, s. 1129.4.0.6. Gateway for special tax referring to §1029.8.36.0.0.5 with verified additional trigger or membership facts. -/
def section1129_4_0_6 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.5" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.7. Scope inputs for special treatment of tax paid in the Part I computation. -/
def section1129_4_0_7 (paidUnderSpecialTax relatedExpenditure statutoryException : Prop) : Prop :=
  paidUnderSpecialTax ∧ relatedExpenditure ∧ ¬ statutoryException

/-- I-3, s. 1129.4.0.8. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_8 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.9. First express statutory definition reference to §1029.8.36.0.0.7. -/
def section1129_4_0_9 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.7"

/-- I-3, s. 1129.4.0.10. Gateway for special tax referring to §1029.8.36.0.0.8 with verified additional trigger or membership facts. -/
def section1129_4_0_10 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.8" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.11. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_0_11 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.0.12. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_12 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.13. First express statutory definition reference to §1029.8.36.0.0.10. -/
def section1129_4_0_13 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.10"

/-- I-3, s. 1129.4.0.14. Gateway for special tax referring to §1029.8.36.0.0.11 with verified additional trigger or membership facts. -/
def section1129_4_0_14 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.11" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.15. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_0_15 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.0.16. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_16 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.16.1. First express statutory definition reference to §1029.8.36.0.0.12.1. -/
def section1129_4_0_16_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.12.1"

/-- I-3, s. 1129.4.0.16.2. Gateway for special tax referring to §1029.8.36.0.0.12.2 with verified additional trigger or membership facts. -/
def section1129_4_0_16_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.12.2" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.16.3. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_0_16_3 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.0.16.4. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_16_4 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.17. First express statutory definition reference to §1029.8.36.0.0.13. -/
def section1129_4_0_17 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.13"

/-- I-3, s. 1129.4.0.18. Gateway for special tax referring to §1029.8.36.0.0.14 with verified additional trigger or membership facts. -/
def section1129_4_0_18 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.0.14" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.19. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_0_19 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.0.20. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_20 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.0.21. First express statutory definition reference to §1029.8.36.0.0.16. -/
def section1129_4_0_21 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.0.16"

/-- I-3, s. 1129.4.0.22. Gateway for special tax referring to §1029.8.36.0.0.19 or §1029.8.36.0.0.20 with verified additional trigger or membership facts. -/
def section1129_4_0_22 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.36.0.0.19" ∨ creditSource = "1029.8.36.0.0.20") ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.0.23. Covered expenditure or cost input for the §1129.4.0.22 computation. -/
def section1129_4_0_23 (relatedExpenditure : Prop) (computationUnderSection : String) : Prop :=
  relatedExpenditure ∧ computationUnderSection = "1129.4.0.22"

/-- I-3, s. 1129.4.0.24. Covered expenditure or cost input for the §1129.4.0.22 computation. -/
def section1129_4_0_24 (relatedExpenditure : Prop) (computationUnderSection : String) : Prop :=
  relatedExpenditure ∧ computationUnderSection = "1129.4.0.22"

/-- I-3, s. 1129.4.0.25. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_0_25 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.0.26. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_0_26 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.1. First express statutory definition reference to §1029.8.36.0.1. -/
def section1129_4_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.1"

/-- I-3, s. 1129.4.2. Gateway for special tax referring to §1029.8.36.0.2. -/
def section1129_4_2 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.2"

/-- I-3, s. 1129.4.2.1. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_2_1 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.1. First express statutory definition reference to §1029.8.36.0.3.3. -/
def section1129_4_3_1 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.3"

/-- I-3, s. 1129.4.3.2. Gateway for special tax referring to §1029.8.36.0.3.4 with verified additional trigger or membership facts. -/
def section1129_4_3_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.4" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.3. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_3 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.4. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_4 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.5. First express statutory definition reference to §1029.8.36.0.3.8. -/
def section1129_4_3_5 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.8"

/-- I-3, s. 1129.4.3.6. Gateway for special tax referring to §1029.8.36.0.3.9 with verified additional trigger or membership facts. -/
def section1129_4_3_6 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.9" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.7. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_7 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.8. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_8 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.9. First express statutory definition reference to §1029.8.36.0.3.18. -/
def section1129_4_3_9 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.18"

/-- I-3, s. 1129.4.3.10. Gateway for special tax referring to §1029.8.36.0.3.19 with verified additional trigger or membership facts. -/
def section1129_4_3_10 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.19" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.11. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_11 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.12. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_12 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.22. First express statutory definition reference to §1029.8.36.0.3.46. -/
def section1129_4_3_22 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.46"

/-- I-3, s. 1129.4.3.23. Gateway for special tax referring to §1029.8.36.0.3.48 with verified additional trigger or membership facts. -/
def section1129_4_3_23 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.48" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.23.1. Gateway for special tax referring to §1029.8.36.0.3.48 with verified additional trigger or membership facts. -/
def section1129_4_3_23_1 (creditSource : String) (qualificationCertificateRevoked : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.48" ∧ qualificationCertificateRevoked

/-- I-3, s. 1129.4.3.24. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_24 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.25. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_25 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.26. First express statutory definition reference to §1029.8.36.0.3.60. -/
def section1129_4_3_26 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.60"

/-- I-3, s. 1129.4.3.27. Gateway for special tax referring to §1029.8.36.0.3.61 or §1029.8.36.0.3.62 with verified additional trigger or membership facts. -/
def section1129_4_3_27 (creditSource : String) (qualificationCertificateRevoked : Prop) : Prop :=
  (creditSource = "1029.8.36.0.3.61" ∨ creditSource = "1029.8.36.0.3.62") ∧ qualificationCertificateRevoked

/-- I-3, s. 1129.4.3.28. Gateway for special tax referring to §1029.8.36.0.3.61 or §1029.8.36.0.3.62 with verified additional trigger or membership facts. -/
def section1129_4_3_28 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.36.0.3.61" ∨ creditSource = "1029.8.36.0.3.62") ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.29. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_29 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.30. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_30 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.31. First express statutory definition reference to §1029.8.36.0.3.72. -/
def section1129_4_3_31 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.72"

/-- I-3, s. 1129.4.3.32. Gateway for special tax referring to §1029.8.36.0.3.73 with verified additional trigger or membership facts. -/
def section1129_4_3_32 (creditSource : String) (qualificationCertificateRevoked : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.73" ∧ qualificationCertificateRevoked

/-- I-3, s. 1129.4.3.33. Gateway for special tax referring to §1029.8.36.0.3.73 with verified additional trigger or membership facts. -/
def section1129_4_3_33 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.73" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.34. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_34 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.35. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_35 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.36. First express statutory definition reference to §1029.8.36.0.3.79. -/
def section1129_4_3_36 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.79"

/-- I-3, s. 1129.4.3.37. Gateway for special tax referring to §1029.8.36.0.3.80 with verified additional trigger or membership facts. -/
def section1129_4_3_37 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.80" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.38. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_38 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.39. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_39 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.40. First express statutory definition reference to §1029.8.36.0.3.84. -/
def section1129_4_3_40 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.84"

/-- I-3, s. 1129.4.3.41. Gateway for special tax referring to §1029.8.36.0.3.85. -/
def section1129_4_3_41 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.3.85"

/-- I-3, s. 1129.4.3.42. Gateway for special tax referring to §1029.8.36.0.3.85 with verified additional trigger or membership facts. -/
def section1129_4_3_42 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.85" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.43. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_43 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.44. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_44 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.45. First express statutory definition reference to §1029.8.36.0.3.88. -/
def section1129_4_3_45 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.88"

/-- I-3, s. 1129.4.3.46. Gateway for special tax referring to §1029.8.36.0.3.96 with verified additional trigger or membership facts. -/
def section1129_4_3_46 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.96" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.47. Gateway for special tax referring to §1029.8.36.0.3.96. -/
def section1129_4_3_47 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.3.96"

/-- I-3, s. 1129.4.3.48. Gateway for special tax referring to §1029.8.36.0.3.97 with verified membership and trigger facts. -/
def section1129_4_3_48 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.97" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.49. Gateway for special tax referring to §1029.8.36.0.3.97 with verified additional trigger or membership facts. -/
def section1129_4_3_49 (creditSource : String) (verifiedPartnershipMembership : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.97" ∧ verifiedPartnershipMembership

/-- I-3, s. 1129.4.3.50. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_50 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.51. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_51 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.3.52. First express statutory definition reference to §1029.8.36.0.3.109. -/
def section1129_4_3_52 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.3.109"

/-- I-3, s. 1129.4.3.53. Gateway for special tax referring to §1029.8.36.0.3.111 with verified additional trigger or membership facts. -/
def section1129_4_3_53 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.111" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.54. Gateway for special tax referring to §1029.8.36.0.3.112 with verified membership and trigger facts. -/
def section1129_4_3_54 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.3.112" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.3.55. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_3_55 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.3.56. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_3_56 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.7. First express statutory definition reference to §1029.8.36.0.17. -/
def section1129_4_7 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.17"

/-- I-3, s. 1129.4.8. Gateway for special tax referring to §1029.8.36.0.19 or §1029.8.36.0.20 with verified additional trigger or membership facts. -/
def section1129_4_8 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  (creditSource = "1029.8.36.0.19" ∨ creditSource = "1029.8.36.0.20") ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.9. Gateway for special tax referring to §1029.8.36.0.22 with verified additional trigger or membership facts. -/
def section1129_4_9 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.22" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.10. Gateway for special tax referring to §1029.8.36.0.25 with verified additional trigger or membership facts. -/
def section1129_4_10 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.25" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.10.1. Gateway for special tax referring to §1029.8.36.0.25. -/
def section1129_4_10_1 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.25"

/-- I-3, s. 1129.4.10.2. Gateway for special tax referring to §1029.8.36.0.25.1 with verified additional trigger or membership facts. -/
def section1129_4_10_2 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.25.1" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.10.3. Covered expenditure or cost input for the §1129.4.10.2 computation. -/
def section1129_4_10_3 (relatedExpenditure : Prop) (computationUnderSection : String) : Prop :=
  relatedExpenditure ∧ computationUnderSection = "1129.4.10.2"

/-- I-3, s. 1129.4.11. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_11 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.12. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_12 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.13. First express statutory definition reference to §1029.8.36.0.38. -/
def section1129_4_13 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.38"

/-- I-3, s. 1129.4.14. Gateway for special tax referring to §1029.8.36.0.40 with verified additional trigger or membership facts. -/
def section1129_4_14 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.40" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.15. Gateway for special tax referring to §1029.8.36.0.43 with verified membership and trigger facts. -/
def section1129_4_15 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.43" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.16. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_16 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.17. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_17 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.18. First express statutory definition reference to §1029.8.36.0.55. -/
def section1129_4_18 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.55"

/-- I-3, s. 1129.4.19. Gateway for special tax referring to §1029.8.36.0.57 with verified additional trigger or membership facts. -/
def section1129_4_19 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.57" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.20. Gateway for special tax referring to §1029.8.36.0.60 with verified membership and trigger facts. -/
def section1129_4_20 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.60" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.21. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_21 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.22. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_22 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.23. First express statutory definition reference to §1029.8.36.0.72. -/
def section1129_4_23 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.72"

/-- I-3, s. 1129.4.24. Gateway for special tax referring to §1029.8.36.0.73 with verified additional trigger or membership facts. -/
def section1129_4_24 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.73" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.24.1. Gateway for special tax referring to §1029.8.36.0.73. -/
def section1129_4_24_1 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.73"

/-- I-3, s. 1129.4.25. Gateway for special tax referring to §1029.8.36.0.74 with verified membership and trigger facts. -/
def section1129_4_25 (creditSource : String) (verifiedPartnershipMembership amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.74" ∧ verifiedPartnershipMembership ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.25.1. Gateway for special tax referring to §1029.8.36.0.74 with verified additional trigger or membership facts. -/
def section1129_4_25_1 (creditSource : String) (verifiedPartnershipMembership : Prop) : Prop :=
  creditSource = "1029.8.36.0.74" ∧ verifiedPartnershipMembership

/-- I-3, s. 1129.4.26. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_26 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.27. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_27 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.28. First express statutory definition reference to §1029.8.36.0.84. -/
def section1129_4_28 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.0.84"

/-- I-3, s. 1129.4.29. Gateway for special tax referring to §1029.8.36.0.85 with verified additional trigger or membership facts. -/
def section1129_4_29 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.0.85" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.4.30. Gateway for special tax referring to §1029.8.36.0.85. -/
def section1129_4_30 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.85"

/-- I-3, s. 1129.4.30.1. Gateway for special tax referring to §1029.8.36.0.85. -/
def section1129_4_30_1 (creditSource : String) : Prop :=
  creditSource = "1029.8.36.0.85"

/-- I-3, s. 1129.4.31. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_4_31 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.4.32. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_32 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.4.33. Prior property deduction and subsequent failure of prescribed conditions. -/
def section1129_4_33 (previousPropertyDeduction subsequentEventPreventsConditions : Prop) : Prop :=
  previousPropertyDeduction ∧ subsequentEventPreventsConditions

/-- I-3, s. 1129.4.34. Partnership deduction, membership at preceding fiscal period end and later failure. -/
def section1129_4_34 (partnershipDeduction memberAtPriorPeriodEnd subsequentEventPreventsConditions : Prop) : Prop :=
  partnershipDeduction ∧ memberAtPriorPeriodEnd ∧ subsequentEventPreventsConditions

/-- I-3, s. 1129.4.35. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_4_35 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.12.8. First express statutory definition reference to §11. -/
def section1129_12_8 (definitionSource : String) : Prop :=
  definitionSource = "11"

/-- I-3, s. 1129.12.9. Qualifying issuance by a certified cooperative or federation. -/
def section1129_12_9 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.10. Prescribed return by March 31 in the following calendar year. -/
def section1129_12_10 (taxYear filingYear month day : Nat) (prescribedReturn : Prop) : Prop :=
  filingYear = taxYear + 1 ∧ (month < 3 ∨ (month = 3 ∧ day ≤ 31)) ∧ prescribedReturn

/-- I-3, s. 1129.12.11. Procedural import of §549 subject to exceptions or inconsistency. -/
def section1129_12_11 (reference : String) (specialRule : Prop) : Prop :=
  reference = "549" ∧ ¬ specialRule

/-- I-3, s. 1129.12.12. First express statutory definition reference to §11. -/
def section1129_12_12 (definitionSource : String) : Prop :=
  definitionSource = "11"

/-- I-3, s. 1129.12.13. Shareholding workers cooperative in the relevant calendar year. -/
def section1129_12_13 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.14. Exact regulation amount from verified A, B, C and D. -/
def section1129_12_14 (a b c d : Int) : Int × Int :=
  (30 * (a - b) + 100 * (c - d), 100)

/-- I-3, s. 1129.12.15. Prescribed return by March 31 in the following calendar year. -/
def section1129_12_15 (taxYear filingYear month day : Nat) (prescribedReturn : Prop) : Prop :=
  filingYear = taxYear + 1 ∧ (month < 3 ∨ (month = 3 ∧ day ≤ 31)) ∧ prescribedReturn

/-- I-3, s. 1129.12.16. Procedural import of §549 subject to exceptions or inconsistency. -/
def section1129_12_16 (reference : String) (specialRule : Prop) : Prop :=
  reference = "549" ∧ ¬ specialRule

/-- I-3, s. 1129.12.17. First express statutory definition reference to §2. -/
def section1129_12_17 (definitionSource : String) : Prop :=
  definitionSource = "2"

/-- I-3, s. 1129.12.18. Allowable redemption or repayment of a qualifying security. -/
def section1129_12_18 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.19. Allowable redemption or repayment of a partnership-held qualifying security. -/
def section1129_12_19 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.20. Thirty-day deadline for payment of qualifying withholding. -/
def section1129_12_20 (daysAfterRedemption : Nat) : Prop :=
  daysAfterRedemption ≤ 30

/-- I-3, s. 1129.12.21. Amount unwithheld that the cooperative must pay on behalf of the person liable. -/
def section1129_12_21 (taxDue alreadyWithheld : Nat) : Nat :=
  taxDue - alreadyWithheld

/-- I-3, s. 1129.12.22. Procedural import of §549 subject to exceptions or inconsistency. -/
def section1129_12_22 (reference : String) (specialRule : Prop) : Prop :=
  reference = "549" ∧ ¬ specialRule

/-- I-3, s. 1129.12.23. First express statutory definition reference to §6. -/
def section1129_12_23 (definitionSource : String) : Prop :=
  definitionSource = "6"

/-- I-3, s. 1129.12.24. Specific 2009 window and complete block redemption gateway. -/
def section1129_12_24 (redemptionDate : Nat) (blockRedemptionOfCoveredShares : Prop) : Prop :=
  20090623 < redemptionDate ∧ redemptionDate < 20100101 ∧ blockRedemptionOfCoveredShares

/-- I-3, s. 1129.12.25. March 31, 2010 prescribed return deadline. -/
def section1129_12_25 (filingDate : Nat) (prescribedReturn : Prop) : Prop :=
  filingDate ≤ 20100331 ∧ prescribedReturn

/-- I-3, s. 1129.12.26. Redemption of plan securities subject to the statutory exception. -/
def section1129_12_26 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.27. Redemption of partnership-held plan securities subject to the statutory exception. -/
def section1129_12_27 (verifiedEntity verifiedSecurityEvent : Prop) : Prop :=
  verifiedEntity ∧ verifiedSecurityEvent

/-- I-3, s. 1129.12.28. Alternative conditions excluding otherwise covered plan redemptions from §§1129.12.26–1129.12.27. -/
def section1129_12_28 (planSection4Satisfied completeBlockRedemption : Prop) : Prop :=
  planSection4Satisfied ∨ completeBlockRedemption

/-- I-3, s. 1129.12.29. Thirty-day deadline for payment of qualifying withholding. -/
def section1129_12_29 (daysAfterRedemption : Nat) : Prop :=
  daysAfterRedemption ≤ 30

/-- I-3, s. 1129.12.30. Amount unwithheld that the cooperative must pay on behalf of the person liable. -/
def section1129_12_30 (taxDue alreadyWithheld : Nat) : Nat :=
  taxDue - alreadyWithheld

/-- I-3, s. 1129.12.31. Procedural import of §549 subject to exceptions or inconsistency. -/
def section1129_12_31 (reference : String) (specialRule : Prop) : Prop :=
  reference = "549" ∧ ¬ specialRule

/-- I-3, s. 1129.12.32. First express statutory definition reference to §2. -/
def section1129_12_32 (definitionSource : String) : Prop :=
  definitionSource = "2"

/-- I-3, s. 1129.12.33. Exact per-security proration for holdings of up to 1,826 days before application of the tax percentage. -/
def section1129_12_33 (daysHeld verifiedBase : Nat) : Nat × Nat :=
  ((1826 - daysHeld) * verifiedBase, 1826)

/-- I-3, s. 1129.12.34. Prescribed return by March 31 in the following calendar year. -/
def section1129_12_34 (taxYear filingYear month day : Nat) (prescribedReturn : Prop) : Prop :=
  filingYear = taxYear + 1 ∧ (month < 3 ∨ (month = 3 ∧ day ≤ 31)) ∧ prescribedReturn

/-- I-3, s. 1129.12.35. Redemption or repayment of qualifying securities after June 23, 2009. -/
def section1129_12_35 (eventDate : Nat) (qualifiesUnderSecurityRule : Prop) : Prop :=
  20090623 < eventDate ∧ qualifiesUnderSecurityRule

/-- I-3, s. 1129.12.36. Redemption or repayment of partnership-held qualifying securities after June 23, 2009. -/
def section1129_12_36 (eventDate : Nat) (qualifiesUnderSecurityRule : Prop) : Prop :=
  20090623 < eventDate ∧ qualifiesUnderSecurityRule

/-- I-3, s. 1129.12.37. Thirty-day deadline for payment of qualifying withholding. -/
def section1129_12_37 (daysAfterRedemption : Nat) : Prop :=
  daysAfterRedemption ≤ 30

/-- I-3, s. 1129.12.38. Amount unwithheld that the cooperative must pay on behalf of the person liable. -/
def section1129_12_38 (taxDue alreadyWithheld : Nat) : Nat :=
  taxDue - alreadyWithheld

/-- I-3, s. 1129.12.39. Procedural import of §549 subject to exceptions or inconsistency. -/
def section1129_12_39 (reference : String) (specialRule : Prop) : Prop :=
  reference = "549" ∧ ¬ specialRule

/-- I-3, s. 1129.12.40. First express statutory definition reference to §1029.8.36.59.35. -/
def section1129_12_40 (definitionSource : String) : Prop :=
  definitionSource = "1029.8.36.59.35"

/-- I-3, s. 1129.12.41. Gateway for special tax referring to §1029.8.36.59.37 with verified additional trigger or membership facts. -/
def section1129_12_41 (creditSource : String) (amountRefundedPaidOrAllocated : Prop) : Prop :=
  creditSource = "1029.8.36.59.37" ∧ amountRefundedPaidOrAllocated

/-- I-3, s. 1129.12.42. Special tax payment treated as an assistance repayment within the applicable expenditure and statutory scope. -/
def section1129_12_42 (taxPaidUnderSpecifiedRule expenditureConnection exceptionApplies : Prop) : Prop :=
  taxPaidUnderSpecifiedRule ∧ expenditureConnection ∧ ¬ exceptionApplies

/-- I-3, s. 1129.12.43. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_12_43 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.12.44. First express statutory definition reference to §979.24. -/
def section1129_12_44 (definitionSource : String) : Prop :=
  definitionSource = "979.24"

/-- I-3, s. 1129.12.45. One percent of verified market value times the statutory multiplier as an exact ratio. -/
def section1129_12_45 (marketValue multiplier : Nat) : Nat × Nat :=
  (marketValue * multiplier, 100)

/-- I-3, s. 1129.12.46. Import of the §§1000–1024 procedural range subject to a special rule. -/
def section1129_12_46 (sectionNumber : Nat) (specialRule : Prop) : Prop :=
  1000 ≤ sectionNumber ∧ sectionNumber ≤ 1024 ∧ ¬ specialRule

/-- I-3, s. 1129.16. Certified archival centre and recognized museum eligibility branches. -/
def section1129_16 (certifiedArchive recognizedMuseum : Prop) : Prop :=
  certifiedArchive ∨ recognizedMuseum

/-- I-3, s. 1129.17. Nine-year timing, qualification at acquisition and acquisition certificate inputs. -/
def section1129_17 (withinNineYears qualifiedAtAcquisition acquisitionCertified : Prop) : Prop :=
  withinNineYears ∧ qualifiedAtAcquisition ∧ acquisitionCertified

/-- I-3, s. 1129.18. Prescribed return within 90 days after year-end. -/
def section1129_18 (daysAfterYearEnd : Nat) (prescribedReturn : Prop) : Prop :=
  daysAfterYearEnd ≤ 90 ∧ prescribedReturn

/-- I-3, s. 1129.19. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_19 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.20. Certified archival centre and recognized museum eligibility branches for designated cultural property. -/
def section1129_20 (certifiedArchive recognizedMuseum : Prop) : Prop :=
  certifiedArchive ∨ recognizedMuseum

/-- I-3, s. 1129.21. Nine-year timing and designation and classification at acquisition, subject to property exclusion. -/
def section1129_21 (withinNineYears designatedAtAcquisition classifiedAtAcquisition exceptedProperty : Prop) : Prop :=
  withinNineYears ∧ designatedAtAcquisition ∧ classifiedAtAcquisition ∧ ¬ exceptedProperty

/-- I-3, s. 1129.22. Prescribed return within 90 days after year-end. -/
def section1129_22 (daysAfterYearEnd : Nat) (prescribedReturn : Prop) : Prop :=
  daysAfterYearEnd ≤ 90 ∧ prescribedReturn

/-- I-3, s. 1129.23. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_23 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.23.1. First express statutory definition reference to §1. -/
def section1129_23_1 (definitionSource : String) : Prop :=
  definitionSource = "1"

/-- I-3, s. 1129.23.2. Qualification and failure to comply with §985.28 as the liability trigger. -/
def section1129_23_2 (qualifiesAsOrganization requirementSatisfied : Prop) : Prop :=
  qualifiesAsOrganization ∧ ¬ requirementSatisfied

/-- I-3, s. 1129.23.3. Timely prescribed filing using the verified six-month deadline. -/
def section1129_23_3 (yearEndDueDate filingDate : Nat) (prescribedReturn : Prop) : Prop :=
  filingDate ≤ yearEndDueDate ∧ prescribedReturn

/-- I-3, s. 1129.23.4. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_23_4 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.23.4.1. First express statutory definition reference to §1. -/
def section1129_23_4_1 (definitionSource : String) : Prop :=
  definitionSource = "1"

/-- I-3, s. 1129.23.4.2. Qualification and failure to comply with §985.35.3 as the liability trigger. -/
def section1129_23_4_2 (qualifiesAsOrganization requirementSatisfied : Prop) : Prop :=
  qualifiesAsOrganization ∧ ¬ requirementSatisfied

/-- I-3, s. 1129.23.4.3. Timely prescribed filing using the verified six-month deadline. -/
def section1129_23_4_3 (yearEndDueDate filingDate : Nat) (prescribedReturn : Prop) : Prop :=
  filingDate ≤ yearEndDueDate ∧ prescribedReturn

/-- I-3, s. 1129.23.4.4. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_23_4_4 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.23.4.5. First express statutory definition reference to §1. -/
def section1129_23_4_5 (definitionSource : String) : Prop :=
  definitionSource = "1"

/-- I-3, s. 1129.23.4.6. Qualification and failure to comply with §985.35.13 as the liability trigger. -/
def section1129_23_4_6 (qualifiesAsOrganization requirementSatisfied : Prop) : Prop :=
  qualifiesAsOrganization ∧ ¬ requirementSatisfied

/-- I-3, s. 1129.23.4.7. Timely prescribed filing using the verified six-month deadline. -/
def section1129_23_4_7 (yearEndDueDate filingDate : Nat) (prescribedReturn : Prop) : Prop :=
  filingDate ≤ yearEndDueDate ∧ prescribedReturn

/-- I-3, s. 1129.23.4.8. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_23_4_8 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.23.5. First express statutory definition reference to §985.36. -/
def section1129_23_5 (definitionSource : String) : Prop :=
  definitionSource = "985.36"

/-- I-3, s. 1129.23.6. Qualification and failure to comply with §985.37 as the liability trigger. -/
def section1129_23_6 (qualifiesAsOrganization requirementSatisfied : Prop) : Prop :=
  qualifiesAsOrganization ∧ ¬ requirementSatisfied

/-- I-3, s. 1129.23.7. Timely prescribed filing using the verified six-month deadline. -/
def section1129_23_7 (yearEndDueDate filingDate : Nat) (prescribedReturn : Prop) : Prop :=
  filingDate ≤ yearEndDueDate ∧ prescribedReturn

/-- I-3, s. 1129.23.8. Procedural import of §1001 subject to exceptions or inconsistency. -/
def section1129_23_8 (reference : String) (specialRule : Prop) : Prop :=
  reference = "1001" ∧ ¬ specialRule

/-- I-3, s. 1129.24. Class A share and fractional share category of the Fund under chapter F-3.2.1. -/
def section1129_24 (chapterF321Corporation : Prop) (shareClass : String) : Prop :=
  chapterF321Corporation ∧ shareClass = "A"

/-- I-3, s. 1129.25. Twenty percent of verified first-purchaser payments exceeding $97 million. -/
def section1129_25 (eligibleAggregate : Nat) : Nat × Nat :=
  (20 * (eligibleAggregate - 97000000), 100)

/-- I-3, s. 1129.25.1. Fifteen percent of eligible first-purchaser amounts over $550,000,000. -/
def section1129_25_1 (eligibleAggregate : Nat) : Nat × Nat :=
  (15 * (eligibleAggregate - 550000000), 100)

/-- I-3, s. 1129.25.2. Fifteen percent of eligible first-purchaser amounts over $650,000,000. -/
def section1129_25_2 (eligibleAggregate : Nat) : Nat × Nat :=
  (15 * (eligibleAggregate - 650000000), 100)

/-- I-3, s. 1129.26. Prescribed return by March 31 in the calendar year in which the historic period ends. -/
def section1129_26 (endYear filedYear month day : Nat) (prescribedReturn : Prop) : Prop :=
  filedYear = endYear ∧ (month < 3 ∨ (month = 3 ∧ day ≤ 31)) ∧ prescribedReturn

/-- I-3, s. 1129.26.1. Payment within ninety days after the end of the covered taxation year. -/
def section1129_26_1 (daysAfterYearEnd : Nat) : Prop :=
  daysAfterYearEnd ≤ 90

end QuebecLaw.TaxationAct.Provisions7741To8040
