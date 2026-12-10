namespace QuebecLaw.MunicipalPowers.Schedule

def predecessorChapterVersionDate : Nat := 20060301

def predecessorUpdateVersionDate : Nat := 20080801

/-- First clause. The supplied section number denotes a provision in the predecessor version. -/
def predecessorSectionRepealed
    (sectionNumber : Nat) (consolidatedChapterInForce : Prop) : Prop :=
  consolidatedChapterInForce ∧ sectionNumber ≠ 251

/-- Second clause. The six sections are repealed to the extent in force in the 2008 version. -/
def predecessorUpdateSectionRepealed
    (sectionNumber : Nat) (august2008UpdateInForce provisionInForceInThatVersion : Prop) : Prop :=
  august2008UpdateInForce ∧ provisionInForceInThatVersion ∧
    (sectionNumber ∈ ([217, 218, 219, 220, 236, 237] : List Nat))

end QuebecLaw.MunicipalPowers.Schedule
