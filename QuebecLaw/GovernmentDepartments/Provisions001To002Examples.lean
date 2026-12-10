import QuebecLaw.GovernmentDepartments.Provisions001To002

namespace QuebecLaw.GovernmentDepartments.Provisions001To002

example :
    departmentConstitutedUnderParagraph 1 .executiveCouncil (some .primeMinister) True :=
  ⟨True.intro, rfl⟩

example : departmentConstitutedUnderParagraph 6 .cybersecurityAndDigitalTechnology none True :=
  ⟨True.intro, rfl⟩

example : archivedDepartmentParagraph 8 = some .replaced := rfl
example : archivedDepartmentParagraph 35 = some .repealed := rfl
example : archivedDepartmentParagraph 40 = none := rfl

example : ¬ departmentConstitutedUnderParagraph 2 .justice (some (.portfolioMinister .justice))
    False :=
  fun h => h.1

end QuebecLaw.GovernmentDepartments.Provisions001To002
