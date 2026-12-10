namespace QuebecLaw.WildlifeConservation.FishingLicences

/-- Section 1. Constructors correspond to the licence categories in the archive. -/
inductive LicenceClass
  | otherSenior | otherUnder65 | otherResidentThreeDay | otherResidentRelease
  | otherNonresidentAnnual | otherNonresidentSevenDay | otherNonresidentThreeDay
  | otherNonresidentOneDay | otherNonresidentRelease
  | salmonResidentAnnual | salmonResidentThreeDay | salmonResidentRelease
  | salmonNonresidentAnnual | salmonNonresidentThreeDay | salmonNonresidentRelease
  | burbotResident | burbotNonresident
  deriving DecidableEq

def sevenDayArea (area : Nat) : Prop := area ∈ [8, 9, 10, 12, 13, 16, 25]

/-- Section 2. Daily periods count consecutive days. -/
inductive LicenceTerm
  | annualExpiresMarch31
  | consecutiveDays (count : Nat)
  deriving DecidableEq

def licenceTerm : LicenceClass → LicenceTerm
  | .otherResidentThreeDay | .otherNonresidentThreeDay
  | .salmonResidentThreeDay | .salmonNonresidentThreeDay => .consecutiveDays 3
  | .otherNonresidentOneDay => .consecutiveDays 1
  | .otherNonresidentSevenDay => .consecutiveDays 7
  | _ => .annualExpiresMarch31

def requiresResidency : LicenceClass → Bool
  | .otherSenior | .otherUnder65 | .otherResidentThreeDay | .otherResidentRelease
  | .salmonResidentAnnual | .salmonResidentThreeDay | .salmonResidentRelease
  | .burbotResident => true
  | _ => false

/-- Sections 3–4. Residence is assessed at application. -/
def applicationResidencyAndAge (kind : LicenceClass) (residentAtApplication : Bool) (age : Nat) :
    Prop :=
  residentAtApplication = requiresResidency kind ∧
    (kind = .otherSenior → 65 ≤ age) ∧ (kind = .otherUnder65 → age < 65)

-- Section 4.1
def replacementGate (lost stolen unusable holderRequested prescribedFeePaid : Prop) : Prop :=
  (lost ∨ stolen ∨ unusable) ∧ holderRequested ∧ prescribedFeePaid

-- Section 7
def nonresidentOutfitterRequired (holdsNonresidentLicence northOf52nd
    designatedSouthArea19EastOfRiver : Prop) : Prop :=
  holdsNonresidentLicence ∧ (northOf52nd ∨ designatedSouthArea19EastOfRiver)

def residentOutfitterRequired (area septemberDay : Nat)
    (holdsResidentLicence lakeTrout inSeptember atlanticSalmon : Prop) : Prop :=
  holdsResidentLicence ∧
    ((lakeTrout ∧ area = 23 ∧ inSeptember ∧ 8 ≤ septemberDay ∧ septemberDay ≤ 30) ∨
      (atlanticSalmon ∧ (area = 23 ∨ area = 24)))

-- Section 8
def priorRegistrationComplies (holdsResidentLicence designatedArea23RiverPart onCategoryIIILand
    previouslyRegisteredAtDesignatedPlace datesAndPlacesProvided : Prop) : Prop :=
  holdsResidentLicence → designatedArea23RiverPart → onCategoryIIILand →
    previouslyRegisteredAtDesignatedPlace ∧ datesAndPlacesProvided

-- Section 9
def releaseLicenceOutfitterRequired (kind : LicenceClass) : Prop :=
  kind = .otherResidentRelease ∨ kind = .otherNonresidentRelease

/-- Section 10. The literal cross-reference reaches sections 3 to 9; sections
    5 and 6 supply no operative prohibitions in this archived edition. -/
def contraventionIsOffence (violates3 violates4 violates4_1 violates7 violates8 violates9 : Prop) :
    Prop :=
  violates3 ∨ violates4 ∨ violates4_1 ∨ violates7 ∨ violates8 ∨ violates9

end QuebecLaw.WildlifeConservation.FishingLicences
