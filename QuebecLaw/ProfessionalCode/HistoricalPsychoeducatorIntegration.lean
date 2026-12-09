namespace QuebecLaw.ProfessionalCode.HistoricalPsychoeducatorIntegration

/-- The archived order ceased to have effect on December 8, 2010. Verify
the relevant version and historical integration date independently. -/
def applies (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20101208

inductive Permit where
  | guidanceCounsellor
  | psychoeducator
  deriving DecidableEq, Repr

/-- Sections 1 and 6. The two professions were grouped in a single order
with two distinct permit categories. -/
def integratedOrderName : String :=
  "Ordre des conseillers et conseillères d’orientation et des psychoéducateurs et psychoéducatrices du Québec"

def permitCategories : List Permit := [.guidanceCounsellor, .psychoeducator]

/-- Sections 2 and 3 identify selected professional activities. -/
def guidanceActivity (providesOrientationAndCareerDevelopmentServices
    pursuesOrientationAndCareerProjects : Prop) : Prop :=
  providesOrientationAndCareerDevelopmentServices ∧ pursuesOrientationAndCareerProjects

def psychoeducationActivity (providesPsychoeducationServices clientHasOrRisksAdaptationDifficulty
    preventiveOrReeducativeApproachRestoresEnvironmentalBalance : Prop) : Prop :=
  providesPsychoeducationServices ∧ clientHasOrRisksAdaptationDifficulty ∧
    preventiveOrReeducativeApproachRestoresEnvironmentalBalance

/-- Sections 4 and 5. Forms in the French provision text. -/
def reservedDesignations : Permit → List String
  | .guidanceCounsellor =>
    ["conseiller d’orientation", "conseillère d’orientation", "orienteur professionnel",
     "orienteur", "C.O.", "C.O.P.", "O.P.", "G.C.", "V.G.C."]
  | .psychoeducator => ["psychoéducateur", "psychoéducatrice", "ps. éd.", "Ps. Ed."]

/-- Sections 7 and 8 require the permit corresponding to the represented
profession for a member representing themself as a holder of that permit. -/
def mayRepresentPermit (validPermits : List Permit) (represented : Permit) : Prop :=
  represented ∈ validPermits

/-- Section 9. Holding both permits depends on meeting both issuance conditions. -/
def mayHoldBoth (guidanceConditions psychoeducationConditions : Prop) : Prop :=
  guidanceConditions ∧ psychoeducationConditions

/-- Section 10. Selected composition counts for the transitional board. -/
def transitionalBoardConforms (guidanceDirectors associationDirectors retainedAppointees
    newAppointees : Nat) (formerOrderPresidentContinues associationPresidentJoins : Prop) : Prop :=
  guidanceDirectors = 11 ∧ associationDirectors = 8 ∧ retainedAppointees = 3 ∧
    newAppointees = 1 ∧ formerOrderPresidentContinues ∧ associationPresidentJoins

/-- Section 11. The five-member administrative committee includes an appointee
chosen from the three retained appointees. -/
def administrativeCommitteeConforms (headcount : Nat) (formerOrderPresidentChairs
    associationPresidentIsVicePresident guidanceDirectorIsVicePresident
    psychoeducationDirectorSelected retainedAppointeeSelected : Prop) : Prop :=
  headcount = 5 ∧ formerOrderPresidentChairs ∧ associationPresidentIsVicePresident ∧
    guidanceDirectorIsVicePresident ∧ psychoeducationDirectorSelected ∧ retainedAppointeeSelected

/-- Section 12. The first election allocated ten elected seats per sector.
The represented sector determines the qualifying permit for each role. -/
def firstElectionSeatAllocation (guidanceSeats psychoeducationSeats : Nat) : Prop :=
  guidanceSeats = 10 ∧ psychoeducationSeats = 10

def firstElectionParticipant (permits : List Permit) (sector : Permit) : Prop :=
  sector ∈ permits

def firstElectionCandidate (permits : List Permit) (sector : Permit)
    (representsOnlyOneSector : Prop) : Prop :=
  firstElectionParticipant permits sector ∧ representsOnlyOneSector

/-- Section 13. The elected directors choose the president from among
themselves by secret ballot. -/
def firstPresidentialElectionConforms (chosenFromElectedDirectors electorateIsElectedDirectors
    secretBallot priorPresidentsRegionHasVacancy : Prop) : Prop :=
  chosenFromElectedDirectors ∧ electorateIsElectedDirectors ∧ secretBallot ∧
    priorPresidentsRegionHasVacancy

/-- Section 14. Each sector gets a five-member advisory committee. -/
def advisoryCommitteeConforms (headcount monthsFromIntegration : Nat)
    (chairChosen membersHoldSectorPermits directorsRecommended boardChose : Prop) : Prop :=
  headcount = 5 ∧ monthsFromIntegration ≤ 6 ∧ chairChosen ∧ membersHoldSectorPermits ∧
    directorsRecommended ∧ boardChose

def advisoryCommitteeTermYears : Nat := 5

/-- Sections 15 and 16. The prior officeholders continue subject to the
successor board's renewal or replacement. The syndic transition also depends
on the unexpired term. -/
def secretaryContinues (heldOfficeAtIntegration successorBoardHasActed : Prop) : Prop :=
  heldOfficeAtIntegration ∧ ¬ successorBoardHasActed

def syndicContinues (heldOfficeAtIntegration termUnexpired successorBoardHasActed : Prop) : Prop :=
  heldOfficeAtIntegration ∧ termUnexpired ∧ ¬ successorBoardHasActed

inductive Edition where
  | french | english
  deriving DecidableEq

/-- Section 27. The French archive adds the guidance-counsellor permit
qualification to the adaptation. The English archive omits that qualifier. -/
def mediationAdaptationApplies (edition : Edition) (groupedMember
    laterMediationRegulationInForce holdsGuidancePermit : Prop) : Prop :=
  groupedMember ∧ ¬ laterMediationRegulationInForce ∧
    (edition = .french → holdsGuidancePermit)

/-- Section 30. The route predicates include the specific diploma, placement,
training and experience requirements. The clocks are measured from integration. -/
def transitionalPsychoeducatorEligibility (prescribedApplication boardSatisfied
    withinTwoYears qualifyingMastersRoute qualifyingBachelorsRoute
    qualifyingCreditsAndExperienceRoute : Prop) : Prop :=
  prescribedApplication ∧ boardSatisfied ∧ withinTwoYears ∧
    (qualifyingMastersRoute ∨ qualifyingBachelorsRoute ∨ qualifyingCreditsAndExperienceRoute)

def savedApplicantRoute (qualifyingEnrollment prescribedApplication
    mastersRequirementsMetWithinFourYears bachelorsRequirementsMetWithinSixYears : Prop) : Prop :=
  qualifyingEnrollment ∧ prescribedApplication ∧
    (mastersRequirementsMetWithinFourYears ∨ bachelorsRequirementsMetWithinSixYears)

/-- Section 32. The immediately preceding guidance permit carries forward. -/
def priorPermitContinues (heldGuidanceOrderPermitDayBeforeIntegration : Prop) : Prop :=
  heldGuidanceOrderPermitDayBeforeIntegration

end QuebecLaw.ProfessionalCode.HistoricalPsychoeducatorIntegration
