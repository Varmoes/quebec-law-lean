namespace QuebecLaw.FireSafety.TuitionFees

structure Context where
  frenchEditionOf31January2026Applies : Prop

inductive Course where
  | firefighterI | adaptedFirefighterI | firefighterIOptionalOnlineTheory
  | firefighterII | nonUrbanOfficer | hazardousMaterialsAwareness | hazardousMaterialsOperations
  | selfRescue | extrication | elevatingDeviceOperator | elevatingDeviceOptionalOnlineTheory
  | pumperOperator | pumperOptionalOnlineTheory

/-- Section 1. Amounts listed in the archived French edition of 31 January 2026. -/
def feeInDollars : Course → Nat
  | .firefighterI => 1781
  | .adaptedFirefighterI => 2057
  | .firefighterIOptionalOnlineTheory => 1258
  | .firefighterII => 1225
  | .nonUrbanOfficer => 794
  | .hazardousMaterialsAwareness => 386
  | .hazardousMaterialsOperations => 685
  | .selfRescue => 98
  | .extrication => 512
  | .elevatingDeviceOperator => 459
  | .elevatingDeviceOptionalOnlineTheory => 323
  | .pumperOperator => 451
  | .pumperOptionalOnlineTheory => 323

/-- The English archive points to French and contains no table of amounts. -/
def feePayable (c : Context) (course : Course) (dollars : Nat) : Prop :=
  c.frenchEditionOf31January2026Applies ∧ dollars = feeInDollars course

end QuebecLaw.FireSafety.TuitionFees
