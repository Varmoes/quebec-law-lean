import QuebecLaw.PublicContracting.Provisions165To244

namespace QuebecLaw.PublicContracting.Provisions165To244

example : publicationDeadlineMet True True 15 := ⟨trivial, trivial, by decide⟩
example : falseAuthorizationStatementFine True .other 100000 :=
  ⟨trivial, by decide, by decide⟩
example : ¬ ineligibleEnterpriseBidOrContractFine True True .naturalPerson 2500 :=
  fun h => h.2.1 trivial
example : repeatFineInRange (2500, 13000) 26000 := ⟨by decide, by decide⟩
example : ¬ reviewApplicationTimely True 31 := fun h => (by decide : ¬ 31 ≤ 30) h.2
example : tribunalContestationTimely True True 60 := ⟨trivial, trivial, by decide⟩
example : ¬ directorOrOfficerSolidarilyLiable True True True := fun h => h.2.2 trivial
example : incompatibleExistingContractTermPrevails True True := ⟨trivial, trivial⟩

end QuebecLaw.PublicContracting.Provisions165To244
