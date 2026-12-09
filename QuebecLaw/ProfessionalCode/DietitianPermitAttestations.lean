namespace QuebecLaw.ProfessionalCode.DietitianPermitAttestations

structure ProgramAttestation where
  issuedAfterSuccessfulCompletion : Prop
  programLeadsToRecognizedDiplomaUnderSection106 : Prop
  signedByResponsibleUniversityProgramOfficial : Prop
  confirmsAllProgramRequirementsMet : Prop
  confirmsPlacementsCompleted : Prop
  confirmsEntitlementToDiploma : Prop

/-- C-26, r. 94, s. 1. A qualifying attestation stands in for the
recognized diploma for the Board's issuance process. -/
def ProgramAttestation.standsInForDiploma (attestation : ProgramAttestation) : Prop :=
  attestation.issuedAfterSuccessfulCompletion ∧
    attestation.programLeadsToRecognizedDiplomaUnderSection106 ∧
    attestation.signedByResponsibleUniversityProgramOfficial ∧
    attestation.confirmsAllProgramRequirementsMet ∧
    attestation.confirmsPlacementsCompleted ∧
    attestation.confirmsEntitlementToDiploma

end QuebecLaw.ProfessionalCode.DietitianPermitAttestations
