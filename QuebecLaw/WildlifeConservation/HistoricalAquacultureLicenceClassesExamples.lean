import QuebecLaw.WildlifeConservation.HistoricalAquacultureLicenceClasses

namespace QuebecLaw.WildlifeConservation.HistoricalAquacultureLicenceClasses

example : licenceClasses1.length = 5 := rfl
example : ¬ licenceLimits51 ⟨False⟩ True True := by simp [licenceLimits51]
example : ¬ inventoryReportRequired6 ⟨True⟩ True True True := by simp [inventoryReportRequired6]
example : ¬ renewal42 ⟨True⟩ .stocking True True True True True True := by
  simp [renewal42, operationReport42]
example : faxServesAsLicence62 ⟨True⟩ True True := by simp [faxServesAsLicence62]
example : stockingOrTransportExpiryOffsetDays7 true = 90 := rfl
example : offence10 ⟨True⟩ True "6(3)" := by simp [offence10, offenceReferences10]
example : ¬ offence10 ⟨True⟩ True "6" := by simp [offence10, offenceReferences10]

end QuebecLaw.WildlifeConservation.HistoricalAquacultureLicenceClasses
