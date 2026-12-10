namespace QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceClassification

inductive SavedUse where
  | creeHealthApplicationDivisionVII
  | intermediateResourceUserContribution
  | financialAssistanceForChildTutorship
  deriving DecidableEq

/-- The archive records replacement on January 1, 2012. A continuing use
    requires necessity under one of the three sources named in its notice. -/
def applicable (date : Nat) (verifiedPriorVersion : Prop)
    (necessaryUnder : SavedUse → Prop) : Prop :=
  (date < 20120101 ∧ verifiedPriorVersion) ∨
    (20120101 ≤ date ∧ ∃ use, necessaryUnder use)

/-- The four verified column totals supplied at line 3.6. -/
structure ColumnTotals where
  state : Nat
  functioning : Nat
  intervention : Nat
  expertise : Nat

/-- Lines 3.7–3.9 cap each column before aggregating. -/
def cappedColumnSubtotal (totals : ColumnTotals) : Nat :=
  min totals.state 25 + min totals.functioning 30 +
    min totals.intervention 20 + min totals.expertise 35

/-- Line 3.17 combines the capped subtotal with the verified basic-services subtotal. -/
def classificationScore (totals : ColumnTotals) (basicServicesSubtotal : Nat) : Nat :=
  cappedColumnSubtotal totals + basicServicesSubtotal

inductive ServiceLevel where
  | one | two | three | four | five
  deriving DecidableEq

/-- Line 3.18, with no assignment outside the stated score range. -/
def serviceLevel (score : Nat) : Option ServiceLevel :=
  if score < 15 then none
  else if score ≤ 89 then some .one
  else if score ≤ 109 then some .two
  else if score ≤ 127 then some .three
  else if score ≤ 142 then some .four
  else if score ≤ 165 then some .five
  else none

inductive ResidentialOrganization where
  | apartment | roomingHouse | fosterHome | groupResidence | other
  deriving DecidableEq

/-- Line 3.19 records the administrative residential organization category. -/
def residentialOrganizationCode : ResidentialOrganization → Nat
  | .apartment => 1
  | .roomingHouse => 2
  | .fosterHome => 3
  | .groupResidence => 4
  | .other => 5

/-- A recorded line 3.18 level under an independently verified use of the schedule. -/
def classificationApplies (date : Nat) (verifiedPriorVersion : Prop)
    (necessaryUnder : SavedUse → Prop) (totals : ColumnTotals)
    (basicServicesSubtotal : Nat) (level : ServiceLevel) : Prop :=
  applicable date verifiedPriorVersion necessaryUnder ∧
    serviceLevel (classificationScore totals basicServicesSubtotal) = some level

end QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceClassification
