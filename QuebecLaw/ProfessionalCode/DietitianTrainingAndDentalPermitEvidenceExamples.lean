import QuebecLaw.ProfessionalCode.DietitianTrainingAndDentalPermitEvidence

namespace QuebecLaw.ProfessionalCode.DietitianTrainingAndDentalPermitEvidence

example (h : VerifiedHistoricalApplicability) :
    ¬ studentActivityAuthorized h True True True False := by simp [studentActivityAuthorized]
example (h : VerifiedHistoricalApplicability) :
    equivalenceActivityAuthorized h True True True True := by simp [equivalenceActivityAuthorized]
example : transcriptStandsForDiploma True True True False True True := by simp [transcriptStandsForDiploma]
example : ¬ transcriptStandsForDiploma True True True True True False := by simp [transcriptStandsForDiploma]
example : repealedDentalHygienistPermitRegulation = "C-26, r. 139" := rfl

end QuebecLaw.ProfessionalCode.DietitianTrainingAndDentalPermitEvidence
