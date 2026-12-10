namespace QuebecLaw.SustainableForestDevelopment.ForestProtectionOriginal2013

/-- The original text can be applied when its applicability to the event has
    been independently verified. The order was published on 3 July 2013. -/
def originalEditionApplies (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedOriginalEdition ∧ 20130718 ≤ dateYYYYMMDD

/-- Section 1. The rate applies to qualifying expenses of the organization. -/
def fireSuppressionReimbursementRate (applicableOriginalEdition eligibleExpenses : Prop)
    (percentage : Nat) : Prop :=
  applicableOriginalEdition ∧ eligibleExpenses ∧ percentage = 50

/-- Section 2. The rate applies to qualifying implementation expenses. -/
def actionPlanReimbursementRate (applicableOriginalEdition eligibleExpenses : Prop)
    (percentage : Nat) : Prop :=
  applicableOriginalEdition ∧ eligibleExpenses ∧ percentage = 50

/-- Section 3. The underlying safety conditions are supplied as established facts. -/
def originalPermitEligibility (applicableOriginalEdition section190Application
    prescribedConditionsSatisfied : Prop) : Prop :=
  applicableOriginalEdition ∧ section190Application ∧ prescribedConditionsSatisfied

/-- Section 4. The statutory classification is an input. -/
def originalPermitException (applicableOriginalEdition coveredStatutoryException : Prop) : Prop :=
  applicableOriginalEdition ∧ coveredStatutoryException

/-- Section 5. The duty attaches to a covered owner or user. -/
def equipmentAndInstallationStandardsApply (applicableOriginalEdition inOrNearForest
    ownsOrUsesCoveredMachineBuildingOrInstallation : Prop) : Prop :=
  applicableOriginalEdition ∧ inOrNearForest ∧ ownsOrUsesCoveredMachineBuildingOrInstallation

/-- Section 6. The interval uses a valid MMDD value in the relevant calendar year. -/
def originalSmokingProhibition (applicableOriginalEdition inOrNearForest workingOrTravelling : Prop)
    (monthDay : Nat) (insideBuildingOrClosedVehicle : Bool) : Prop :=
  applicableOriginalEdition ∧ inOrNearForest ∧ workingOrTravelling ∧
    401 ≤ monthDay ∧ monthDay ≤ 1115 ∧ insideBuildingOrClosedVehicle = false

/-- Section 7. The safety duties apply to a person carrying out the covered activity. -/
def coveredFireSafetyDutiesApply (applicableOriginalEdition personStartsCoveredFire : Prop) : Prop :=
  applicableOriginalEdition ∧ personStartsCoveredFire

/-- Section 8. The fine is governed by the historically applicable Act provision. -/
def originalRegulatoryOffence (applicableOriginalEdition : Prop) (contravenedSection : Nat) : Prop :=
  applicableOriginalEdition ∧
    (contravenedSection = 5 ∨ contravenedSection = 6 ∨ contravenedSection = 7)

/-- Section 9 identifies the replaced regulation. -/
def originalReplacesRegulation (chapter : String) (regulationNumber : Nat) : Prop :=
  chapter = "A-18.1" ∧ regulationNumber = 10

/-- Section 10. The date uses YYYYMMDD. -/
def originalRegulationCommencement (dateYYYYMMDD : Nat) : Prop :=
  dateYYYYMMDD = 20130718

end QuebecLaw.SustainableForestDevelopment.ForestProtectionOriginal2013
