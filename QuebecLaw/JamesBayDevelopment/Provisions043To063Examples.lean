import QuebecLaw.JamesBayDevelopment.Provisions043To063

namespace QuebecLaw.JamesBayDevelopment.Provisions043To063

example : ¬ specialPublicPropertyExpropriationGate True True False := fun h => h.2 trivial
example : territorialExpropriationConsultationComplies True False True False :=
  ⟨fun _ => trivial, id⟩
example : ¬ territorialExpropriationConsultationComplies False True True False :=
  fun h => h.2 trivial
example : societeFiscalYearLastDay = (12, 31) := rfl
example : ¬ annualAndDirectedAuditDutiesComply True True False True := fun h => h.2.1 trivial
example : annualMinisterialFilingComplies True True 4 30 :=
  ⟨trivial, trivial, by decide, by decide, Or.inr ⟨rfl, by decide⟩⟩
example : nationalAssemblyTablingTimely 30 := by unfold nationalAssemblyTablingTimely; decide

end QuebecLaw.JamesBayDevelopment.Provisions043To063
