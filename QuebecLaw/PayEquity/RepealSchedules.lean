namespace QuebecLaw.PayEquity.RepealSchedules

/-- In-force versions of chapter 43 of the statutes of 1996 targeted by the two
repeal stages. These are version dates and do not establish actual commencement. -/
def firstTargetVersion : Nat := 19970301

def updateTargetVersion : Nat := 19980401

def repealAtInitialCommencement (isSectionOfOriginalChapter : Bool) (sectionNumber : Nat) : Bool :=
  isSectionOfOriginalChapter && sectionNumber ≠ 134

def repealAtApril1998Update (sectionNumber : Nat) : Bool :=
  (1 ≤ sectionNumber && sectionNumber ≤ 76) || (96 ≤ sectionNumber && sectionNumber ≤ 133)

end QuebecLaw.PayEquity.RepealSchedules
