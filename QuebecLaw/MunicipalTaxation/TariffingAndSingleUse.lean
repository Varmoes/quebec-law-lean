namespace QuebecLaw.MunicipalTaxation.TariffingAndSingleUse

/-- F-2.1, r. 3, s. 1. The use or benefit must result from the debtor's request. -/
def requestGate (debtorRequested debtorActuallyUsed debtorDerivedBenefit : Prop) : Prop :=
  debtorRequested ∧ (debtorActuallyUsed ∨ debtorDerivedBenefit)

inductive Edition where
  | french
  | english
  deriving DecidableEq

/-- F-2.1, r. 3, s. 2. The editions phrase the fire-service exception differently. -/
def vehicleFireException (edition : Edition)
    (outsideServiceTerritory noOtherFinancingContribution actionAimedAtPrevention actionAimedAtFightingFire : Prop) : Prop :=
  outsideServiceTerritory ∧ noOtherFinancingContribution ∧
    match edition with
    | .french => actionAimedAtPrevention ∨ actionAimedAtFightingFire
    | .english => actionAimedAtPrevention

def emergencyRestrictionSatisfied
    (presentOrImminentDanger firstAppropriatePostEventRequest exceptionApplies : Prop) : Prop :=
  ¬ (presentOrImminentDanger ∨ firstAppropriatePostEventRequest) ∨ exceptionApplies

/-- F-2.1, r. 8, s. 1. All facts are assessed at the applicable statutory date. -/
def singleUseUnit (listedStructuresValueDollars : Nat)
    (totallyDisused likelySoldByAgreement speciallyDesignedForPredominantUse
      economicallyConvertible : Prop) : Prop :=
  5000000 ≤ listedStructuresValueDollars ∧ ¬ totallyDisused ∧ ¬ likelySoldByAgreement ∧
    speciallyDesignedForPredominantUse ∧ ¬ economicallyConvertible

def institutionalActivity (eligibleSection204Purpose residential administrative commercial
    storage : Prop) : Prop :=
  eligibleSection204Purpose ∧ ¬ (residential ∨ administrative ∨ commercial ∨ storage)

/-- F-2.1, r. 8, s. 2. All amounts use the same units. -/
def actualValueFromCost (costAsNew depreciation lotValue : Int) : Int :=
  costAsNew - depreciation + lotValue

/-- F-2.1, r. 8, s. 3. The exact dimensions and prevailing methods share the s. 46 date. -/
def costAsNewInputsComply (exactOutsideDimensions prevailingMaterials prevailingTechniques : Prop) :
    Prop :=
  exactOutsideDimensions ∧ prevailingMaterials ∧ prevailingTechniques

/-- F-2.1, r. 8, s. 4. Significance of the difference requires separate assessment. -/
def spaceDifferenceDepreciationRequired (significantInteriorSpaceDifference : Prop) : Prop :=
  significantInteriorSpaceDifference

/-- F-2.1, r. 8, s. 5. The date is a valid YYYYMMDD value. -/
def assessmentRollDateCovered (rollCommences : Nat) : Prop :=
  20001231 < rollCommences

end QuebecLaw.MunicipalTaxation.TariffingAndSingleUse
