namespace QuebecLaw.MedicalAct.TrainingOrders

/-- Verify the applicable historical regulation and Professional Code version. -/
def inHistoricalEdition (verified : Prop) (rule : Prop) : Prop :=
  verified ∧ rule

/-- M-9, r. 27.1, s. 1. Threshold for the first paragraph of C-26, s. 45.3. -/
def firstParagraphThresholdYears : Nat := 3

/-- M-9, r. 27.1, s. 1. Threshold for the second paragraph of C-26, s. 45.3. -/
def secondParagraphThresholdYears (struckFromRoll : Bool) : Nat :=
  if struckFromRoll then 2 else 3

/-- M-9, r. 27.1, s. 2(3). Practice in a new field or a return after
three or more years in another field. -/
def fieldChange (neverPractisedInField : Prop) (yearsInOtherField : Nat) : Prop :=
  neverPractisedInField ∨ 3 ≤ yearsInOtherField

/-- M-9, r. 27.1, s. 2(3). Notify the secretary when a covered field change occurs. -/
def fieldChangeNotice (coveredFieldChange notifiedSecretary : Prop) : Prop :=
  coveredFieldChange → notifiedSecretary

/-- M-9, r. 27.1, s. 2. Refresher-order gateways under C-26, s. 55.
Duration inputs use independently verified periods and equivalent months. -/
def section55Ground
    (resumedAfterRestrictionOrSuspension : Prop)
    (yearsBeforeResumption yearsWithoutPatientPractice equivalentMonthsLastFiveYears : Nat)
    (coveredFieldChange failedVoluntaryPhysicianSupervisedTraining : Prop) : Prop :=
  (resumedAfterRestrictionOrSuspension ∧ 2 ≤ yearsBeforeResumption) ∨
  (3 ≤ yearsWithoutPatientPractice ∧ equivalentMonthsLastFiveYears ≤ 12) ∨
  coveredFieldChange ∨ equivalentMonthsLastFiveYears < 12 ∨
  failedVoluntaryPhysicianSupervisedTraining

/-- M-9, r. 27.1, s. 3. Former regulation replaced by this regulation. -/
def predecessor : String := "M-9, r. 27"

end QuebecLaw.MedicalAct.TrainingOrders
