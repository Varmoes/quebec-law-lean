namespace QuebecLaw.AutomobileInsurance.LaterContributionSchedules

/-- Former A-25, r. 3.2. The archived chapter was revoked on October 1, 2018.
The applicable version, including the corresponding Schedule I revision, is verified separately. -/
def formerContributionRegimeApplies (historicalVersionVerified : Prop) (date : Nat) : Prop :=
  historicalVersionVerified ∧ 20151001 ≤ date ∧ date < 20181001

/-- Schedule I membership must be confirmed externally from the archived PDF. The
independent VIN-prefix alternative is stated in section 4(3). -/
def section4_3MotorcycleClassification (combustionOrElectricMotorcycle
    verifiedScheduleIMakeModelAndVinMatch : Prop) (vin : String) : Prop :=
  combustionOrElectricMotorcycle ∧
    (verifiedScheduleIMakeModelAndVinMatch ∨ vin.startsWith "2SAAQQ4" = true)

/-- Section 4(3), archived 2018 table, expressed in cents. -/
def matchingMotorcycleContribution2018 (historicalRegimeAndDueYearVerified qualifiesUnder4_3 :
    Bool) : Option Nat :=
  if historicalRegimeAndDueYearVerified && qualifiesUnder4_3 then some 118754 else none

inductive ScheduleIIOwner where
  | quebecGovernment
  | qualifyingQuebecPublicAgency
  | excludedStateEnterpriseOrSubsidiary
  | canadaGovernment
  | foreignGovernment (reciprocalPrivilege : Bool)
  | schoolBoard
  | creeHealthServicesHospitalCentre
  | qualifyingPublicHospitalOrLongTermCareInstitution
  | recognizedExclusivelyCharitableNonProfit
  | other
  deriving DecidableEq

/-- Schedule II. The public agency type incorporates the statutory definition and
excludes state enterprises and subsidiaries classified in their separate branch. -/
def scheduleIIOwnerQualifies : ScheduleIIOwner → Bool
  | .excludedStateEnterpriseOrSubsidiary | .other => false
  | .foreignGovernment reciprocalPrivilege => reciprocalPrivilege
  | _ => true

inductive AxleBand where
  | two | threeOrFour | fiveOrMore
  deriving DecidableEq

def axleBand (axleCount : Nat) : Option AxleBand :=
  if axleCount = 2 then some .two
  else if axleCount = 3 || axleCount = 4 then some .threeOrFour
  else if 5 ≤ axleCount then some .fiveOrMore
  else none

/-- Section 4(10)–(11), 2018 table in cents. The farm vehicle branch is classified
separately by the net mass specified in the section. -/
def truckOrFarmContribution2018 (historicalRegimeAndDueYearVerified
    truckOwnedByScheduleIIOwnerOrQualifyingFarmVehicle : Bool)
    (axles : AxleBand) : Option Nat :=
  if !historicalRegimeAndDueYearVerified then none
  else some (match truckOwnedByScheduleIIOwnerOrQualifyingFarmVehicle, axles with
    | false, .two => 10584
    | false, .threeOrFour => 17235
    | false, .fiveOrMore => 29994
    | true, .two => 8766
    | true, .threeOrFour => 11268
    | true, .fiveOrMore => 17633)

inductive ScheduleIIITransitAuthority where
  | montreal | quebec | outaouais | longueuil | levis | laval
  | troisRivieres | saguenay | sherbrooke
  deriving DecidableEq

/-- Schedule III. Historical names transcribed as written in both archived editions. -/
def scheduleIIITransitAuthorityName : ScheduleIIITransitAuthority → String
  | .montreal => "Société de transport de Montréal"
  | .quebec => "Société de transport de Québec"
  | .outaouais => "Société de transport de l’Outaouais"
  | .longueuil => "Société de transport de Longueuil"
  | .levis => "Société de transport de Lévis"
  | .laval => "Société de transport de Laval"
  | .troisRivieres => "Société de transport de Trois-Rivières"
  | .saguenay => "Société de transport du Saguenay"
  | .sherbrooke => "Société de transport de Sherbrooke"

/-- Section 4(12), 2018 contribution in cents for a listed owner’s bus or minibus. -/
def transitContribution2018 (historicalRegimeAndDueYearVerified busOrMinibus : Bool)
    (listedOwner : Option ScheduleIIITransitAuthority) : Option Nat :=
  if historicalRegimeAndDueYearVerified && busOrMinibus && listedOwner.isSome
  then some 168433
  else none

end QuebecLaw.AutomobileInsurance.LaterContributionSchedules
