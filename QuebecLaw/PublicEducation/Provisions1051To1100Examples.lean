import QuebecLaw.PublicEducation.Provisions1051To1100

namespace QuebecLaw.PublicEducation.Provisions1051To1100

example : dualEducationActReference True True True :=
  ⟨trivial, trivial, trivial⟩

example : schoolCorporationTerminology false = "school board" := rfl
example : schoolCorporationTerminology true = "school boards" := rfl

example : relatedSchoolTerminologyEnglish "and school corporations" =
    some "corporations and school boards" := by decide

example : relatedSchoolTerminologyFrench "scolaires" = some "commissions scolaires" := by decide

example : ¬ schoolCorporationSubstitutionApplies True False True :=
  fun h => h.2.1

example : ¬ generalEducationActReferenceRedirects True True True True :=
  fun h => h.2.2.2 trivial

example : accommodationBar True False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ section25804Grandfathering True False False False False True True :=
  fun h => h.2.elim (fun personnel => personnel.1) (fun contract => contract.2 trivial)

example : constitutionActOverride True True 15 :=
  ⟨trivial, trivial, Or.inr ⟨by decide, by decide⟩⟩

example : ¬ constitutionActOverride True True 6 :=
  fun h => h.2.2.elim (by decide) (fun interval => (by decide : ¬ 7 ≤ 6) interval.1)

end QuebecLaw.PublicEducation.Provisions1051To1100
