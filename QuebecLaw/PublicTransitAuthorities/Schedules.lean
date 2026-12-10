namespace QuebecLaw.PublicTransitAuthorities.Schedules

/-- Under R-3, s. 9, the April 1, 2002 version of S.Q. 2001, c. 23 is repealed
    on commencement of revised chapter S-30.01, except for section 263. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInApril2002Version : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInApril2002Version ∧ sectionNumber ≠ 263

end QuebecLaw.PublicTransitAuthorities.Schedules
