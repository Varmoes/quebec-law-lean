import QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules

namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules

example : ¬ replacementParticulars .translators .crossedOut True True True True True := by
  simp [replacementParticulars]

example : replacementParticulars .occupationalTherapists .crossedOut True True True True False := by
  simp [replacementParticulars]

example : ¬ ballotParticulars .translators (.regionalDirector "Québec")
    True True True True True False True := by
  simp [ballotParticulars]

example : receiptParticulars .occupationalTherapists True True True True False False := by
  simp [receiptParticulars]

example : ¬ occupationalMailingInstructions True True True False True := by
  simp [occupationalMailingInstructions]

example : ¬ returnParticulars .occupationalTherapists ⟨10, 2, 1, 0, 13⟩ none := by
  simp [returnParticulars]

end QuebecLaw.ProfessionalCode.HistoricalOccupationalAndTranslatorElectionSchedules
