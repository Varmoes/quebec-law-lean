namespace QuebecLaw.MunicipalTaxation.Schedules

/-- Selected Schedule A entries, using verified statute citations and provision units. -/
inductive ScheduleASelectedAct where
  | actonValeCharter1908C102 | anjouCharter1955_1956C114 | villeAnjou1977C85
  | arthabaskaCharter1903C70 | asbestos1938C115
  deriving DecidableEq, Repr

inductive ScheduleAProvision where
  | wholeSection (number : Nat)
  | letteredParagraph (sectionNumber : Nat) (letter : Char)
  deriving DecidableEq, Repr

def scheduleASelectedRepeal : ScheduleASelectedAct → ScheduleAProvision → Bool
  | .actonValeCharter1908C102, .wholeSection 16 => true
  | .anjouCharter1955_1956C114, .wholeSection 31 => true
  | .villeAnjou1977C85, .wholeSection 4 => true
  | .arthabaskaCharter1903C70, .wholeSection n => 25 ≤ n && n ≤ 41
  | .arthabaskaCharter1903C70, .letteredParagraph 24 letter => ['b', 'c', 'd'].contains letter
  | .asbestos1938C115, .wholeSection n => 6 ≤ n && n ≤ 9
  | _, _ => false

/-- Section 487 applies only to the extent stated by the verified Schedule A entry. -/
def municipalLegislationRepealedToScheduledExtent (withinVerifiedScheduleEntry : Prop) : Prop :=
  withinVerifiedScheduleEntry

def initialPredecessorVersionDate : Nat := 19801101

def updatePredecessorVersionDate : Nat := 19840101

def laterRepealedSectionRanges : List (Nat × Nat) :=
  [(268, 269), (271, 274), (276, 278), (280, 282), (285, 287), (289, 289),
   (291, 291), (295, 301)]

def additionalInitiallyExceptedRanges : List (Nat × Nat) :=
  [(397, 397), (442, 442), (444, 447), (452, 454), (458, 460), (462, 462), (464, 464),
   (467, 468), (472, 474), (476, 477), (479, 479), (482, 483), (590, 590)]

def withinSectionRanges (number : Nat) (ranges : List (Nat × Nat)) : Bool :=
  ranges.any (fun (first, last) => first ≤ number && number ≤ last)

inductive FormerProvision where
  | sectionOtherThan463 (number : Nat)
  | paragraphOfSection463 (paragraphNumber : Nat)
  deriving DecidableEq, Repr

/-- For s. 463 use the paragraph constructor to preserve the clause's partial exception. -/
def initialRepealException : FormerProvision → Bool
  | .sectionOtherThan463 number =>
    withinSectionRanges number laterRepealedSectionRanges ||
      withinSectionRanges number additionalInitiallyExceptedRanges
  | .paragraphOfSection463 paragraphNumber => 1 ≤ paragraphNumber && paragraphNumber ≤ 3

/-- The supplied provision must belong to the November 1, 1980 predecessor version. -/
def initialPredecessorRepealed (provision : FormerProvision) (revisedChapterInForce : Prop) : Prop :=
  revisedChapterInForce ∧ initialRepealException provision = false

/-- The listed formerly excepted sections are repealed under the separate 1984 trigger. -/
def updatePredecessorSectionRepealed (number : Nat) (january1984UpdateInForce : Prop) : Prop :=
  january1984UpdateInForce ∧ withinSectionRanges number laterRepealedSectionRanges = true

end QuebecLaw.MunicipalTaxation.Schedules
