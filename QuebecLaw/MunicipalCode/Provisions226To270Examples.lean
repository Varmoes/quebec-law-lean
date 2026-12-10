import QuebecLaw.MunicipalCode.Provisions226To270

namespace QuebecLaw.MunicipalCode.Provisions226To270

example : formerMunicipalOfficerDeliveryComplies True 8 := ⟨trivial, by decide⟩
example : correctedFinancialReportTablingComplies True True 5 := ⟨trivial, trivial, by decide⟩
example : ¬ localMunicipalityServiceFundingDutyApplies False True False := fun h => h.1
example : ¬ localMunicipalityServiceFundingDutySatisfied True True False False True :=
  fun h => (h ⟨trivial, trivial, id⟩).1
example : municipalClerkTreasurerOfficeDutyComplies False True True :=
  Or.inr ⟨trivial, trivial⟩
example : ¬ directorGeneralMustCoverClerkTreasurerVacancy True True := fun h => h.2 trivial
example : municipalCouncilActClericalCorrectionComplies True True True :=
  ⟨trivial, trivial, trivial⟩

end QuebecLaw.MunicipalCode.Provisions226To270
