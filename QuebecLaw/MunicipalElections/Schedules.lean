namespace QuebecLaw.MunicipalElections.Schedules

/-- Selected whole-section entries from the first three Schedule I table entries. -/
def scheduleISelectedSections (municipality session : String) (chapter : Nat) : List Nat :=
  match municipality, session, chapter with
  | "Acton-Vale", "1908", 102 => [6, 7, 8, 9, 10, 11, 12, 13]
  | "Arthabaska", "1903", 70 => [6, 7, 14, 15, 16, 18, 20]
  | "Asbestos", "1941", 79 | "Asbestos", "1953-1954", 91 => [1]
  | "Asbestos", "1959-1960", 132 => [1, 2]
  | _, _, _ => []

/-- Section 860 repeals provisions to the extent indicated by the corresponding table entry. -/
def scheduleIRepealApplies (preciselyWithinVerifiedEntry : Prop) : Prop :=
  preciselyWithinVerifiedEntry

inductive ElectedOffice where
  | mayor | councillor
  deriving DecidableEq, Repr

/-- Schedule II fields and commitments, with the oath-taking procedure supplied separately. -/
structure ElectedPersonOath where
  electedPersonName : String
  office : ElectedOffice
  municipalityName : String
  declaredUnderOath : Prop
  undertakesHonestyAndJustice : Prop
  undertakesComplianceWithLawAndMunicipalCodeOfEthics : Prop
  undertakesApplicablePostMandateEthicsRules : Prop

def electedPersonOathHasRequiredContent (oath : ElectedPersonOath) : Prop :=
  oath.electedPersonName ≠ "" ∧ oath.municipalityName ≠ "" ∧ oath.declaredUnderOath ∧
    oath.undertakesHonestyAndJustice ∧ oath.undertakesComplianceWithLawAndMunicipalCodeOfEthics ∧
    oath.undertakesApplicablePostMandateEthicsRules

/-- Companion timing rule in s. 313, using verified elapsed calendar days. -/
def oathWithinThirtyDays (daysAfterDeclaration : Nat) : Prop :=
  daysAfterDeclaration ≤ 30

def firstPredecessorVersionDate : Nat := 19870901

def secondPredecessorVersionDate : Nat := 19880301

/-- First consolidation repeal. The section number denotes an actual predecessor section. -/
def initialPredecessorSectionRepealed (number : Nat)
    (revisedChapterInForce : Prop) : Prop :=
  revisedChapterInForce ∧ ¬ (822 ≤ number ∧ number ≤ 859) ∧ number ≠ 889

/-- The second consolidation repeal separately targets whole sections, individual paragraphs and a schedule. -/
inductive FormerProvision where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  | schedule
  deriving DecidableEq, Repr

def updateWholeSectionRanges : List (Nat × Nat) :=
  [(1, 696), (698, 735), (737, 797), (799, 821), (834, 838), (846, 848),
   (858, 866), (868, 880), (882, 888)]

def updateWholeSectionSingles : List Nat :=
  [823, 824, 831, 832, 842, 844, 852, 855, 856]

def updateProvisionListed : FormerProvision → Bool
  | .wholeSection number =>
    updateWholeSectionSingles.contains number ||
      updateWholeSectionRanges.any (fun (first, last) => first ≤ number && number ≤ last)
  | .paragraph 697 1 | .paragraph 736 1 | .paragraph 833 2 | .paragraph 833 3 | .schedule => true
  | .paragraph _ _ => false

def updatePredecessorProvisionRepealed (provision : FormerProvision)
    (march1988UpdateInForce : Prop) : Prop :=
  march1988UpdateInForce ∧ updateProvisionListed provision = true

end QuebecLaw.MunicipalElections.Schedules
