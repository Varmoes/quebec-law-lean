namespace QuebecLaw.LegalAid.RepealSchedule

/-- The repeal schedule applies to the 1972 enactment, subject to the stated exceptions. -/
def originalSectionRepealed (inForceDecember1977 revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  inForceDecember1977 && revisedChapterCommenced && sectionNumber != 98 && sectionNumber != 100

end QuebecLaw.LegalAid.RepealSchedule
