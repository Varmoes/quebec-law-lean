namespace QuebecLaw.ProfessionalCode.DentalHygieneCanadianPermit

/-- Section 1. Qualifying Canadian authorization. -/
def qualifyingAuthorization (dentalHygieneAuthorization issuedByAnotherCanadianProvinceOrTerritory : Prop) : Prop :=
  dentalHygieneAuthorization ∧ issuedByAnotherCanadianProvinceOrTerritory

/-- Section 2. Application requirements. -/
def applicationRequirements (qualifyingAuthorization writtenRequestToSecretary proofOfAuthorization prescribedFeePaid : Prop) : Prop :=
  qualifyingAuthorization ∧ writtenRequestToSecretary ∧ proofOfAuthorization ∧ prescribedFeePaid

end QuebecLaw.ProfessionalCode.DentalHygieneCanadianPermit
