namespace QuebecLaw.HealthInsurance

/-- Sections excepted in the first notice of the archived repeal schedule. -/
def firstNoticeExceptions : List Nat := [79, 80, 90, 91, 92]

/-- The first notice applies to the stated historical version when the revised chapter comes into force. -/
def firstNoticeRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ firstNoticeExceptions

/-- Provision labels in the November 1980 notice, relative to 1970, c. 37. -/
def provisionsNamedByNovember1980Update : List String :=
  ["10c", "11a", "56(1)(o)"]

def updatingRepealsProvision (updatingInForce : Prop) (label : String) : Prop :=
  updatingInForce ∧ label ∈ provisionsNamedByNovember1980Update

end QuebecLaw.HealthInsurance
