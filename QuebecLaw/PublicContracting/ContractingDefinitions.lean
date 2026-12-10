namespace QuebecLaw.PublicContracting.ContractingDefinitions

/-- Section 1. Counts use the statutory pay-period averages and aggregate related enterprises. -/
def smallEnterprise (establishmentInCanada : Prop) (averageNumerator payPeriods : Nat) : Prop :=
  establishmentInCanada ∧ 0 < payPeriods ∧ averageNumerator < 50 * payPeriods

/-- Section 1. Legal control may be direct or indirect. -/
def relatedEnterprises (oneControlsOther thirdControlsBoth : Prop) : Prop :=
  oneControlsOther ∨ thirdControlsBoth

/-- Sections 2, 4 and 5. The relevant territory is Canada or Québec as appropriate. -/
def goodsMeetOriginTest (obtainedEntirelyInTerritoryInNaturalState
    producedEntirelyInTerritoryFromQualifyingNaturalGoods
    lastSubstantialTransformationInTerritory : Prop) : Prop :=
  obtainedEntirelyInTerritoryInNaturalState ∨
    producedEntirelyInTerritoryFromQualifyingNaturalGoods ∨
    lastSubstantialTransformationInTerritory

/-- Section 3. A preference changes evaluation for award purposes only. -/
def preferentialMarginAllowed (usedOnlyToDetermineSuccessfulTenderer : Prop)
    (percentNumerator denominator : Nat) : Prop :=
  usedOnlyToDetermineSuccessfulTenderer ∧ 0 < denominator ∧ percentNumerator ≤ 10 * denominator

/-- Sections 4 and 5. The denominator is the applicable tendered price, fees or agreed price. -/
def residentExecutionShareMeetsThreshold (residentExecutionAmount applicablePrice : Nat) : Prop :=
  0 < applicablePrice ∧ residentExecutionAmount ≤ applicablePrice ∧
    70 * applicablePrice ≤ 100 * residentExecutionAmount

end QuebecLaw.PublicContracting.ContractingDefinitions
