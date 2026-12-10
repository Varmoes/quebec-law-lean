namespace QuebecLaw.PublicEducation.Schedules

inductive ConsolidationEdition where
  | march1989
  | march1990
  | april1998
  | april1999

inductive RepealTarget where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)

private def withinAnyRange (number : Nat) (ranges : List (Nat × Nat)) : Prop :=
  ∃ range ∈ ranges, range.1 ≤ number ∧ number ≤ range.2

/-- Targets expressly enumerated by the repeal schedule for each predecessor
    edition of S.Q. 1988, c. 84. A paragraph target means a separately
    enumerated paragraph, distinct from repeal of the whole section. -/
def scheduleListsTarget : ConsolidationEdition → RepealTarget → Prop
  | .march1989, .wholeSection number =>
    ¬ (685 ≤ number ∧ number ≤ 692) ∧ number ≠ 728
  | .march1990, .wholeSection number =>
    withinAnyRange number
      [(1, 110), (113, 122), (125, 130), (140, 204), (211, 261), (264, 353),
        (356, 401), (403, 508), (541, 684), (693, 715), (717, 719), (721, 727)] ∨
      number ∈ [132, 133, 135, 136, 138, 208, 209]
  | .march1990, .paragraph 134 paragraphNumber =>
    1 ≤ paragraphNumber ∧ paragraphNumber ≤ 4
  | .april1998, .wholeSection number =>
    withinAnyRange number [(205, 207), (516, 521), (531, 535), (537, 540)] ∨
      number ∈ [111, 112, 523, 524, 526, 527]
  | .april1999, .wholeSection number => number ∈ [262, 263, 402]
  | _, _ => False

/-- I-13.3 repeal schedule. The selected clause takes effect on commencement
    of the corresponding consolidation or update. Verify that the target is
    part of the specified predecessor edition. -/
def repealScheduleApplies (edition : ConsolidationEdition) (target : RepealTarget)
    (scheduleApplies targetBelongsToEdition correspondingConsolidationCommenced : Prop) :
    Prop :=
  scheduleApplies ∧ targetBelongsToEdition ∧ correspondingConsolidationCommenced ∧
    scheduleListsTarget edition target

end QuebecLaw.PublicEducation.Schedules
