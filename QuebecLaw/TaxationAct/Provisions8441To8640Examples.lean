import QuebecLaw.TaxationAct.Provisions8441To8640

namespace QuebecLaw.TaxationAct.Provisions8441To8640

private def verifiedEdition : Applicability := ⟨True, True⟩

example : farmingFishingCapitalTaxFloor verifiedEdition 125 True False False :=
  ⟨⟨trivial, trivial⟩, Or.inl trivial, id, by decide⟩

example : ¬ farmingFishingCapitalTaxFloor verifiedEdition 124 True False False :=
  fun h => (by decide : ¬ ((125 : Std.Internal.Rat) ≤ 124)) h.2.2.2

example : generalQualifyingPropertyDisallowanceWindow verifiedEdition 730 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : ¬ generalQualifyingPropertyDisallowanceWindow verifiedEdition 731 True True :=
  fun h => (by decide : ¬ (731 ≤ 730)) h.2.2.2

example : manufacturingHalfFullPaidUpCapitalDeduction verifiedEdition (1 / 2) 1000 1000 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, rfl⟩

example : foreignBankRiskWeightCapitalComponent verifiedEdition 2450 245 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : ¬ shortYear359DayProration verifiedEdition 359 3650 3590 True :=
  fun h => (by decide : ¬ ((359 : Std.Internal.Rat) < 359)) h.2.2.2.1

example : combinedInsuranceMinimum verifiedEdition 600 True :=
  ⟨⟨trivial, trivial⟩, trivial, rfl⟩

example : residentLifeInsurerCapitalFormula verifiedEdition 20 30 100 40 3 101 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

end QuebecLaw.TaxationAct.Provisions8441To8640
