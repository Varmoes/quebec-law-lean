namespace QuebecLaw.HeavyVehicles.Schedules

/-- Identifies a paragraph at the level specified for the given section. -/
inductive Part
  | otherSectionText
  | paragraph (number : Nat)

/-- On commencement of revised P-30.3, the April 1999 predecessor version
    is repealed with the stated exceptions. -/
def april1999VersionRepealed (revisedChapterCommenced partInVersion : Prop)
    (sectionNumber : Nat) (part : Part) : Prop :=
  revisedChapterCommenced ∧ partInVersion ∧ sectionNumber ≠ 183 ∧
    ¬ (sectionNumber = 109 ∧ match part with
      | .paragraph number => number = 1
      | .otherSectionText => False)

def wholeSectionsApril2000 : List Nat :=
  [47, 52, 53, 64, 68, 81, 83, 99, 100, 101, 102, 104, 105, 106, 112, 115, 116,
    118, 119, 141, 142, 143, 145, 152, 153]

/-- Repeal on commencement of the April 2000 update. In sections 15 and 16
    the paragraph number refers to the second unnumbered paragraph in the printed Act. -/
def april2000VersionRepealed (chapterUpdateCommenced partInVersion : Prop)
    (sectionNumber : Nat) (part : Part) : Prop :=
  chapterUpdateCommenced ∧ partInVersion ∧
    (wholeSectionsApril2000.contains sectionNumber = true ∨
      match part with
      | .otherSectionText => False
      | .paragraph number =>
          ((sectionNumber = 15 ∨ sectionNumber = 16 ∨ sectionNumber = 109) ∧ number = 2) ∨
          (sectionNumber = 124 ∧ number = 1) ∨
          (sectionNumber = 144 ∧
            ((1 ≤ number ∧ number ≤ 6) ∨ number = 11 ∨ (13 ≤ number ∧ number ≤ 24))) ∨
          (sectionNumber = 150 ∧ number = 3))

def april2001VersionRepealed (chapterUpdateCommenced partInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ partInVersion ∧ (sectionNumber = 110 ∨ sectionNumber = 113)

end QuebecLaw.HeavyVehicles.Schedules
