namespace QuebecLaw.MunicipalTaxation.AssessmentAmendments2026

inductive AddedAssessmentField where
  | waterworksConnections
  | sanitarySewerConnections
  | stormSewerConnections
  | workableUnworkedAgriculturalArea
  deriving DecidableEq, Repr

/-- F-2.1, r. 6.1, amendment clause 1, the additions to s. 9(2.1) and (5.0.1). -/
def requiredAddedFields : List AddedAssessmentField :=
  [.waterworksConnections, .sanitarySewerConnections, .stormSewerConnections,
   .workableUnworkedAgriculturalArea]

def addedAssessmentFieldsPresent (fields : List AddedAssessmentField) : Prop :=
  ∀ field, field ∈ requiredAddedFields → field ∈ fields

inductive ScheduleVInsertionPoint where
  | afterRentalRooms | afterRegisteredAgriculturalOperation
  deriving DecidableEq, Repr

/-- F-2.1, r. 6.1, amendment clause 2, in the Schedule V display-name column. -/
def scheduleVInsertionPoint : AddedAssessmentField → ScheduleVInsertionPoint
  | .waterworksConnections | .sanitarySewerConnections | .stormSewerConnections => .afterRentalRooms
  | .workableUnworkedAgriculturalArea => .afterRegisteredAgriculturalOperation

/-- F-2.1, r. 6.1, amendment clause 3. Fifteenth day after March 4 publication. -/
def formAmendmentsEffectiveDate : Nat := 20260319

inductive RollAmendmentClause where
  | one | two | three | four | five
  deriving DecidableEq, Repr

inductive RollTextChange where
  | deleteParagraph (sectionLabel : String) (paragraphNumber : Nat)
  | replaceDollarAmount (sectionLabel : String) (paragraphNumber former replacement : Nat)
  | revokeSection (sectionLabel : String)
  deriving DecidableEq, Repr

/-- F-2.1, r. 13, amendment clauses 1–5. The base text determines each edit's substantive impact. -/
def assessmentRollTextChange : RollAmendmentClause → RollTextChange
  | .one => .deleteParagraph "4" 3
  | .two => .deleteParagraph "8" 2
  | .three => .deleteParagraph "12.2" 3
  | .four => .replaceDollarAmount "14" 4 1000 5000
  | .five => .revokeSection "23"

/-- F-2.1, r. 13, amendment clause 6. Fifteenth day after March 4 publication. -/
def assessmentRollAmendmentsEffectiveDate : Nat := 20260319

end QuebecLaw.MunicipalTaxation.AssessmentAmendments2026
