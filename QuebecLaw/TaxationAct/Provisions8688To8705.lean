namespace QuebecLaw.TaxationAct.Provisions8688To8705

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1175.29. Models the owned-asset eligibility route. -/
def telecommunicationsNewOwnedAsset (c : Context)
    (taxableImmovableInSystem acquiredAfter2005 pre2006WrittenObligation constructionBeganBefore2006 usedWithinReasonableTime primarilyBusiness priorUseOrPurpose : Prop)
    : Prop :=
  c.sectionApplies "1175.29" ∧
    (taxableImmovableInSystem ∧ acquiredAfter2005 ∧ ¬ pre2006WrittenObligation ∧ ¬ constructionBeganBefore2006 ∧ usedWithinReasonableTime ∧ primarilyBusiness ∧ ¬ priorUseOrPurpose)

/-- Section 1175.30. Models the individual operator corporate deeming and ownership of all voting shares. -/
def individualOperatorDeemedVotingShares (c : Context)
    (individualOperator associationTestAtRelevantTime : Prop)
    (held allVotingShares : Nat)
    : Prop :=
  c.sectionApplies "1175.30" ∧
    (individualOperator ∧ associationTestAtRelevantTime ∧ held = allVotingShares)

/-- Section 1175.30.1. Models the section 308.3 reorganization route for continuation of eligibility. -/
def eligibleAssetContinuesOnReorganization (c : Context)
    (operatorAcquiresOwnership formerlyEligibleImmediatelyBefore formerOperatorTransferor qualifyingReorganization : Prop)
    : Prop :=
  c.sectionApplies "1175.30.1" ∧
    (operatorAcquiresOwnership ∧ formerlyEligibleImmediatelyBefore ∧ formerOperatorTransferor ∧ qualifyingReorganization)

/-- Section 1175.31. Models the March 1 due date for taxpayers with verified operator status. -/
def publicUtilityTaxPaymentDue (c : Context)
    (operatorForYear : Prop)
    (paymentDay march1OfYear : Nat)
    : Prop :=
  c.sectionApplies "1175.31" ∧
    (operatorForYear ∧ paymentDay ≤ march1OfYear)

/-- Section 1175.32. Models both default gas distribution rates using first-tier and excess net values in dollars. -/
def gasDistributionDefaultUtilityTax (c : Context)
    (gasDistributionSystem statutoryDefaultThresholdApplies : Prop)
    (tax priorPeriodNetValue : Nat)
    : Prop :=
  c.sectionApplies "1175.32" ∧
    (gasDistributionSystem ∧ statutoryDefaultThresholdApplies ∧ 10000 * tax = 75 * min priorPeriodNetValue 750000000 + 150 * (priorPeriodNetValue - 750000000))

/-- Section 1175.33. Models the aggregate cap for an unassociated operator’s allocation. -/
def unassociatedOperatorSystemAllocationCap (c : Context)
    (unassociatedOperator multipleCoveredSystems prescribedAllocation : Prop)
    (aggregate : Nat)
    : Prop :=
  c.sectionApplies "1175.33" ∧
    (unassociatedOperator ∧ multipleCoveredSystems ∧ prescribedAllocation ∧ aggregate ≤ 750000000)

/-- Section 1175.34. Models the aggregate cap for an associated group’s prescribed allocation. -/
def associatedOperatorAgreementAllocationCap (c : Context)
    (associatedOperators sameCalendarYearPeriodEnds prescribedAgreement : Prop)
    (aggregate : Nat)
    : Prop :=
  c.sectionApplies "1175.34" ∧
    (associatedOperators ∧ sameCalendarYearPeriodEnds ∧ prescribedAgreement ∧ aggregate ≤ 750000000)

/-- Section 1175.35. Models the suballocation cap based on the operator’s allocation. -/
def associatedOperatorSystemSuballocationCap (c : Context)
    (associatedOperator multipleCoveredSystems prescribedSuballocation : Prop)
    (aggregate allocatedUnder117534 : Nat)
    : Prop :=
  c.sectionApplies "1175.35" ∧
    (associatedOperator ∧ multipleCoveredSystems ∧ prescribedSuballocation ∧ aggregate ≤ allocatedUnder117534)

/-- Section 1175.35.1. Models period-end deeming where the Minister identifies a tax-reduction purpose. -/
def taxDrivenTransferAssetDeemedRetained (c : Context)
    (taxableImmovableTransferredBeforeRelevantPeriodEnd ministerOpinionOfTaxReductionPurpose : Prop)
    : Prop :=
  c.sectionApplies "1175.35.1" ∧
    (taxableImmovableTransferredBeforeRelevantPeriodEnd ∧ ministerOpinionOfTaxReductionPurpose)

/-- Section 1175.36. Models one owned-asset financial statement component. -/
def ownedUtilityImmovableNetValueComponent (c : Context)
    (taxableSystemImmovable ownedAtPeriodEnd : Prop)
    (component reportedCost accumulatedDepreciation : Nat)
    : Prop :=
  c.sectionApplies "1175.36" ∧
    (taxableSystemImmovable ∧ ownedAtPeriodEnd ∧ component = reportedCost - accumulatedDepreciation)

/-- Section 1175.36.1. Models transferor’s period-end addition using verified statutory financial statement values. -/
def utilityImmovableTransferValueAddition (c : Context)
    (coveredOperatorTransfer inFiscalPeriodEndingInCalendarYear statutoryException : Prop)
    (added cost accumulatedDepreciation : Nat)
    : Prop :=
  c.sectionApplies "1175.36.1" ∧
    (coveredOperatorTransfer ∧ inFiscalPeriodEndingInCalendarYear ∧ ¬ statutoryException ∧ added = cost - accumulatedDepreciation)

/-- Section 1175.38. Models the self-consumption exemption for the year in which the fiscal period ends. -/
def selfConsumedPowerUtilityTaxExemption (c : Context)
    (operatesPowerProductionSystem subjectToMunicipalSection222 consumesAllProducedPowerIncludingDeemedConsumption : Prop)
    : Prop :=
  c.sectionApplies "1175.38" ∧
    (operatesPowerProductionSystem ∧ subjectToMunicipalSection222 ∧ consumesAllProducedPowerIncludingDeemedConsumption)

/-- Section 1175.39. Models the direct public-operator exemption. -/
def publicOperatorUtilityTaxExemption (c : Context)
    (operator municipality municipalOrPublicBody performsGovernmentFunctionInCanada : Prop)
    : Prop :=
  c.sectionApplies "1175.39" ∧
    (operator ∧ (municipality ∨ (municipalOrPublicBody ∧ performsGovernmentFunctionInCanada)))

/-- Section 1175.40. Models filing and timing for taxable corporate and partnership operators. -/
def taxableUtilityCorporateReturnRequirements (c : Context)
    (taxPayable corporationOrPartnership returnInPrescribedForm includedRelevantFinancialStatements withinSixMonths : Prop)
    : Prop :=
  c.sectionApplies "1175.40" ∧
    (taxPayable ∧ corporationOrPartnership ∧ returnInPrescribedForm ∧ includedRelevantFinancialStatements ∧ withinSixMonths)

/-- Section 1175.40.1. Models proportional deemed payment using verified end-period holdings and exact representable monetary units. -/
def publicOwnerUtilityTaxProportionalPayment (c : Context)
    (qualifyingPublicOwner heldPortionThroughoutRelevantPeriod filedPrescribedReturn : Prop)
    (deemed paid votingHoldings allVotingHoldings : Nat)
    : Prop :=
  c.sectionApplies "1175.40.1" ∧
    (qualifyingPublicOwner ∧ heldPortionThroughoutRelevantPeriod ∧ filedPrescribedReturn ∧ 0 < allVotingHoldings ∧ deemed * allVotingHoldings = paid * votingHoldings)

/-- Section 1175.41. Models shifting the deemed end of the following year’s first ending period to the last day of the skipped year. -/
def utilityFiscalPeriodEndDeemedYearEnd (c : Context)
    (noFiscalPeriodEndsInYearBecausePeriodExceeds365Days firstPeriodEndingInFollowingYear : Prop)
    : Prop :=
  c.sectionApplies "1175.41" ∧
    (noFiscalPeriodEndsInYearBecausePeriodExceeds365Days ∧ firstPeriodEndingInFollowingYear)

/-- Section 1175.42. Models scope of the modified section 1005 examination and assessment duty. -/
def publicOwnerUtilityReturnAssessmentScope (c : Context)
    (prescribedReturnFromPublicBody deemedPaymentUnder1175401 : Prop)
    : Prop :=
  c.sectionApplies "1175.42" ∧
    (prescribedReturnFromPublicBody ∧ deemedPaymentUnder1175401)

end QuebecLaw.TaxationAct.Provisions8688To8705
