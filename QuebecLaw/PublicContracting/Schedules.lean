namespace QuebecLaw.PublicContracting.Schedules

/-- Schedule II lists the bodies for the statutory cross-references in
    sections 21.8 and 21.48.16. Classification of the actual entity is external. -/
inductive ListedBody
  | agenceDuRevenuDuQuebec | autoriteDesMarchesFinanciers
  | directorOfCriminalAndPenalProsecutions | chiefElectoralOfficer

def august2009VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 60

end QuebecLaw.PublicContracting.Schedules
