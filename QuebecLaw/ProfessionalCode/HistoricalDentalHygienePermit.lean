namespace QuebecLaw.ProfessionalCode.HistoricalDentalHygienePermit

/-- Section 1. Documents for a historical permit application. -/
def permitDocumentsSubmitted (verifiedHistoricalVersion submittedToSecretaryOrDesignee fileOpeningRequest recognizedDiplomaCopy officialTranscript boardEquivalence permanentAdmissionApplicable admissionProof coveredDecisionApplicable declaration officialLanguageProof : Prop) : Prop :=
  verifiedHistoricalVersion ∧ submittedToSecretaryOrDesignee ∧ fileOpeningRequest ∧ ((recognizedDiplomaCopy ∧ officialTranscript) ∨ boardEquivalence) ∧ (permanentAdmissionApplicable → admissionProof) ∧ (coveredDecisionApplicable → declaration) ∧ officialLanguageProof

/-- Section 2. Replacement of R.R.Q. 1981, c. C-26, r. 101. -/
def replacesPredecessor (verifiedHistoricalVersion : Prop) (revisionYear regulationNumber : Nat) : Prop :=
  verifiedHistoricalVersion ∧ revisionYear = 1981 ∧ regulationNumber = 101

end QuebecLaw.ProfessionalCode.HistoricalDentalHygienePermit
