namespace QuebecLaw.ProvincialElections.Schedules

/-- The applicable text, election and facts must be independently verified. -/
structure Applicability where
  verified : Prop

/-- E-3.3, Schedule I. Positive angular minutes in the stated cardinal directions.
    These are textual reference lines and do not define a geographic polygon. -/
def magdalenReferenceLines : Nat × Nat × Nat × Nat :=
  (47 * 60 + 10, 48 * 60, 61 * 60, 62 * 60 + 20)

inductive NamedScheduleIIsland where
  | entree | havreAubert | havreAuxMaisons | capAuxMeules | loups | grosseIle
  | grandeEntree | shag | brion | margaux | oiseaux | corpsMort
  deriving DecidableEq, Repr

inductive ScheduleIMunicipality where
  | grosseIle | lesIlesDeLaMadeleine
  deriving DecidableEq, Repr

/-- E-3.3, s. 17 and Schedule I. For a remaining island, partial presence suffices.
    Geographic identity and intersection with the stated boundaries are facts. -/
def scheduleIIslandIncluded (scope : Applicability) (named : Option NamedScheduleIIsland)
    (whollyOrPartlyWithinStatedBoundaries : Prop) : Prop :=
  scope.verified ∧ (named.isSome = true ∨ whollyOrPartlyWithinStatedBoundaries)

/-- E-3.3, Schedule I. For a place within either named municipality's territory. -/
def scheduleIMunicipalTerritoryIncluded (scope : Applicability)
    (_municipality : ScheduleIMunicipality) (withinTerritory : Prop) : Prop :=
  scope.verified ∧ withinTerritory

/-- Archived Schedule II links the oath to these six sections. -/
def scheduleIISections : List Nat := [136, 481, 499, 509, 529, 534]

/-- E-3.3, Schedule II. Models the oath commitments and conditional secrecy clause. -/
def scheduleIIOath (scope : Applicability)
    (declarantIdentified underOath faithfulHonestPerformance withoutFearOrFavour
      promisesOfficeSecrecyExceptExpressAuthorization : Prop) : Prop :=
  scope.verified ∧ declarantIdentified ∧ underOath ∧ faithfulHonestPerformance ∧
    withoutFearOrFavour ∧ promisesOfficeSecrecyExceptExpressAuthorization

inductive BallotForm where
  | inmates | standard | outsideDivision | outsideQuebec
  deriving DecidableEq, Repr

inductive BallotOfficer where
  | pollingOfficer | deputyReturningOfficer
  deriving DecidableEq, Repr

inductive BallotImprint where
  | printer | electionsQuebec
  deriving DecidableEq, Repr

/-- Selected fields visibly present on the paired, one-page forms. A photo box
    describes the archived standard model, with no claim about when photographs are mandatory. -/
structure BallotFormFeatures where
  statutorySection : Nat
  scheduleNumber : Nat
  numberedStubAndCounterfoil : Bool
  candidatePhotoBox : Bool
  openCandidateEntry : Bool
  electorDomicileDivisionLabel : Bool
  initialsOf : BallotOfficer
  imprint : BallotImprint
  deriving DecidableEq, Repr

/-- E-3.3, Schedules III and IV, bilingual archived ballot forms. -/
def ballotFormFeatures : BallotForm → BallotFormFeatures
  | .inmates => ⟨298, 3, false, false, false, false, .pollingOfficer, .printer⟩
  | .standard => ⟨320, 3, true, true, false, false, .deputyReturningOfficer, .printer⟩
  | .outsideDivision => ⟨275, 4, true, false, true, true, .pollingOfficer, .printer⟩
  | .outsideQuebec => ⟨287, 4, false, false, true, true, .pollingOfficer, .electionsQuebec⟩

/-- Bounded check of selected features, under the independently established routing. -/
def ballotMatchesModeledForm (scope : Applicability)
    (applicableForm : BallotForm) (observed : BallotFormFeatures) : Prop :=
  scope.verified ∧ observed = ballotFormFeatures applicableForm

inductive MarchPredecessorUnit where
  | section574SecondParagraph | section608 | otherUnit
  deriving DecidableEq

/-- E-3.3 repeal schedules, first clause. Classify the particular source unit;
    if a larger provision contains an exception, assess its components separately. -/
def marchConsolidationRepeals (scope : Applicability)
    (targetInMarch1990Edition revisedChapterCommenced : Prop)
    (target : MarchPredecessorUnit) : Prop :=
  scope.verified ∧ targetInMarch1990Edition ∧ revisedChapterCommenced ∧ target = .otherUnit

/-- E-3.3 repeal schedules, second clause. Target is S.Q. 1989 c. 1, s. 1,
    first paragraph, subparagraph 4, as in force September 1, 1990. -/
def septemberUpdateRepeals (scope : Applicability)
    (targetIsSpecifiedSeptember1990Unit septemberUpdateCommenced : Prop) : Prop :=
  scope.verified ∧ targetIsSpecifiedSeptember1990Unit ∧ septemberUpdateCommenced

end QuebecLaw.ProvincialElections.Schedules
