import QuebecLaw.MunicipalCode.Provisions1351To1395

namespace QuebecLaw.MunicipalCode.Provisions1351To1395

example : dwellingProtectedFromVacancyClassification False True 180 180 :=
  ⟨by decide, Or.inr ⟨trivial, by decide⟩⟩
example : ¬ directMunicipalTaxAuthorityGate True True True True := fun h => h.2.2.2 trivial
example : ¬ collectionRollCompletionAvailable True False := fun h => h.2
example : taxSeizureSaleNetProceeds 100 20 = 80 := rfl
example : municipalTaxRecoveryAppealAmountGate 7001 := by
  unfold municipalTaxRecoveryAppealAmountGate
  decide

end QuebecLaw.MunicipalCode.Provisions1351To1395
