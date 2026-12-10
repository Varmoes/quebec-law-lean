import QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceClassification

namespace QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceClassification

example : cappedColumnSubtotal ⟨26, 27, 21, 36⟩ = 107 := by decide

example : serviceLevel 14 = none := by decide
example : serviceLevel 15 = some .one := by decide
example : serviceLevel 89 = some .one := by decide
example : serviceLevel 90 = some .two := by decide
example : serviceLevel 110 = some .three := by decide
example : serviceLevel 128 = some .four := by decide
example : serviceLevel 143 = some .five := by decide
example : serviceLevel 166 = none := by decide

example : residentialOrganizationCode .groupResidence = 4 := rfl

example : classificationApplies 20120101 False
    (fun use => use = .intermediateResourceUserContribution) ⟨26, 27, 21, 36⟩ 3 .three :=
  ⟨Or.inr ⟨by decide, .intermediateResourceUserContribution, rfl⟩, by decide⟩

example : ¬ applicable 20120101 True (fun _ => False) := by
  intro h
  rcases h with before | after
  · exact (by decide : ¬ (20120101 < (20120101 : Nat))) before.1
  · exact after.2.elim fun _ impossible => impossible

end QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceClassification
