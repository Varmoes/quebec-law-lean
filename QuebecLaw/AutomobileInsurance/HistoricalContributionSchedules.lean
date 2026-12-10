namespace QuebecLaw.AutomobileInsurance.HistoricalContributionSchedules

/-- Schedule I is incorporated as a PDF. Verify membership against the cited edition. -/
structure ScheduleIReference where
  fileName : String
  pages : Nat
  digest : String
  xmlId : Nat
  deriving DecidableEq

def scheduleIFrench : ScheduleIReference :=
  ⟨"A-25R3.1_FR_001_002.pdf", 31, "F11C6CFE3A6CB19C329A2074AC258A09", 37249⟩

def scheduleIEnglish : ScheduleIReference :=
  ⟨"A-25R3.1_EN_001_002.pdf", 31, "2E7EB1D1AC3F9D4D6E5F489CA814A942", 37191⟩

/-- The table route in section 2(3) uses make, model and the first ten VIN characters except ninth. -/
def listedMotorcycleRoute
    (verifiedHistoricalVersion verifiedMakeModelAndVinPattern : Prop)
    (cylinderDisplacementCc : Nat) : Prop :=
  verifiedHistoricalVersion ∧ 400 < cylinderDisplacementCc ∧ verifiedMakeModelAndVinPattern

/-- The distinct VIN prefix expressly printed in section 2(3), outside the table. -/
def section2point3SpecialPrefix : String := "2SAAQQ4"

/-- Schedule II. The identifiers preserve the seven historical owner classes. -/
inductive ScheduleIIOwner where
  | quebecGovernment
  | publicAgencyA19point1
  | canadaGovernment
  | reciprocalForeignGovernment
  | schoolBoard
  | hospitalCentreS5
  | qualifyingPublicInstitutionS4point2
  | qualifyingCharitableCorporation
  | other
  deriving DecidableEq

/-- Listed state-owned enterprises and their subsidiaries are excluded from class 1. -/
def scheduleIIParagraph (owner : ScheduleIIOwner)
    (listedStateOwnedEnterpriseOrSubsidiary : Bool) : Option Nat :=
  match owner with
  | .quebecGovernment | .publicAgencyA19point1 =>
    if listedStateOwnedEnterpriseOrSubsidiary then none else some 1
  | .canadaGovernment => some 2
  | .reciprocalForeignGovernment => some 3
  | .schoolBoard => some 4
  | .hospitalCentreS5 => some 5
  | .qualifyingPublicInstitutionS4point2 => some 6
  | .qualifyingCharitableCorporation => some 7
  | .other => none

def scheduleIIOwnerApplies (verifiedHistoricalVersion : Prop) (owner : ScheduleIIOwner)
    (listedStateOwnedEnterpriseOrSubsidiary : Bool) : Prop :=
  verifiedHistoricalVersion ∧ (scheduleIIParagraph owner listedStateOwnedEnterpriseOrSubsidiary).isSome

/-- Schedule III. Historical entity names and order from both language editions. -/
def scheduleIIIEntities : List String :=
  [ "Société de transport de Montréal"
  , "Société de transport de Québec"
  , "Société de transport de l’Outaouais"
  , "Société de transport de Longueuil"
  , "Société de transport de Lévis"
  , "Société de transport de Laval"
  , "Société de transport de Trois-Rivières"
  , "Société de transport du Saguenay"
  , "Société de transport de Sherbrooke"
  ]

def scheduleIIIOwnerApplies (verifiedHistoricalVersion : Prop) (verifiedLegalName : String) : Prop :=
  verifiedHistoricalVersion ∧ verifiedLegalName ∈ scheduleIIIEntities

end QuebecLaw.AutomobileInsurance.HistoricalContributionSchedules
