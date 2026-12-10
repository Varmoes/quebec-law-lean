namespace QuebecLaw.PublicHealth

/-- Sections excepted in the first notice of the archived repeal schedule. -/
def firstNoticeExceptions : List Nat := [165, 177]

/-- The first notice applies to the stated historical version when the revised chapter comes into force. -/
def firstNoticeRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ firstNoticeExceptions

/-- Inclusive ranges and singleton sections named in the April 2003 notice. -/
def updatingRanges : List (Nat × Nat) :=
  [(1, 60), (69, 95), (97, 97), (136, 138), (143, 148), (150, 164), (167, 176)]

def updatingRepealsSection (updatingInForce : Prop) (sectionNumber : Nat) : Prop :=
  updatingInForce ∧
    updatingRanges.any (fun (first, last) => first ≤ sectionNumber && sectionNumber ≤ last) = true

end QuebecLaw.PublicHealth
