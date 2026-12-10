namespace QuebecLaw.MontrealCharter.Schedules

/-- The later bilingual inventory marks the chapter repealed. Historical application
    requires verification that the archived version governs the event. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive ExcludedMunicipality
  | coteSaintLuc | hampstead | montrealOuest | montRoyal | westmount
  deriving DecidableEq

/-- Schedule A. The positive perimeter finding must come from the official description. -/
def withinCityTerritory (context : ArchivedContext)
    (withinOfficialPerimeter : Prop) (excludedMunicipality : Option ExcludedMunicipality) : Prop :=
  context.applicableVersionVerified ∧ withinOfficialPerimeter ∧ excludedMunicipality = none

inductive FormerCityBorough
  | anjou | montrealNord
  deriving DecidableEq

/-- Schedule B, Part I. Selected boroughs follow their corresponding former city boundaries. -/
def withinFormerCityBorough (context : ArchivedContext) (borough : FormerCityBorough)
    (withinFormerCity : FormerCityBorough → Prop) : Prop :=
  context.applicableVersionVerified ∧ withinFormerCity borough

/-- Schedule B, Part II. Examples of agreed bilingual city-councillor allocations. -/
def selectedBoroughSeats (context : ArchivedContext)
    (borough : FormerCityBorough) (seats : Nat) : Prop :=
  context.applicableVersionVerified ∧ seats = match borough with
    | .anjou => 2
    | .montrealNord => 3

/-- Schedule C, s. 1. The caller supplies the excepted-subject determination
    for traffic, peace, public order, decency or good morals. -/
def cityMayEntrustAdministration (context : ArchivedContext)
    (entrustsAdministrationOperationOrManagementInCityName
      cityOwnsOrUsesProperty cityHasJurisdictionOverProgramOrService
      concernsExceptedSubject : Prop) : Prop :=
  context.applicableVersionVerified ∧ entrustsAdministrationOperationOrManagementInCityName ∧
    (cityOwnsOrUsesProperty ∨ cityHasJurisdictionOverProgramOrService) ∧ ¬ concernsExceptedSubject

/-- Schedule C, s. 4. An agency may represent or administer local or regional
    communities in Canada or abroad. -/
def cityMayNegotiateOrEnterCommunityAgreement (context : ArchivedContext)
    (purposeWithinCityJurisdiction agencyRepresentsOrAdministersQualifyingCommunities : Prop) :
    Prop :=
  context.applicableVersionVerified ∧ purposeWithinCityJurisdiction ∧
    agencyRepresentsOrAdministersQualifyingCommunities

/-- Schedule C, s. 5. The qualification applies to the association or group
    representing or administering Canadian or foreign local or regional communities. -/
def cityMayJoinCommunityGroup (context : ArchivedContext)
    (associationOrGroupRepresentsOrAdministersQualifyingCommunities : Prop) : Prop :=
  context.applicableVersionVerified ∧
    associationOrGroupRepresentsOrAdministersQualifyingCommunities

/-- Schedule D. Selected statutory entries, with included facilities recorded explicitly. -/
inductive SelectedScheduleDSite
  | parcDuMontRoyal | parcJeanneMance | parcJeanDrapeau | parcReneLevesque
  | parcMaisonneuve | municipalGolf | bibliothequeCentrale | maisonNivardDeSaintDizier
  deriving DecidableEq

def selectedSiteListed (context : ArchivedContext) (_site : SelectedScheduleDSite) : Prop :=
  context.applicableVersionVerified

/-- Schedule E. The geographic determination uses the archived description. -/
def withinDesignatedDowntown (context : ArchivedContext)
    (withinScheduleEPerimeter : Prop) : Prop :=
  context.applicableVersionVerified ∧ withinScheduleEPerimeter

/-- First repeal clause, for S.Q. 2000, c. 56, Schedule I as in force April 1, 2001. -/
def originalPredecessorScheduleRepealed (charterCommenced : Prop) : Prop :=
  charterCommenced

/-- Second repeal clause, for the April 1, 2002 version of the predecessor schedule. -/
def updatedPredecessorSectionRepealed (april2002UpdateCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  april2002UpdateCommenced ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨
      (11 ≤ sectionNumber ∧ sectionNumber ≤ 13) ∨
      (21 ≤ sectionNumber ∧ sectionNumber ≤ 36) ∨
      (43 ≤ sectionNumber ∧ sectionNumber ≤ 151) ∨
      sectionNumber ∈ ([198, 199, 201, 202] : List Nat))

end QuebecLaw.MontrealCharter.Schedules
