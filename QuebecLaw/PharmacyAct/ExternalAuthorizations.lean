namespace QuebecLaw.PharmacyAct.ExternalAuthorizations

inductive TextVersion where
  | frenchArchive2026
  | frenchTextInEnglishPlaceholder2012

/-- Verify the legal applicability of the selected wording to the case.
The two archival bodies are in French and reflect different versions. -/
structure Context where
  verifiedApplicableText : TextVersion → Prop

/-- Section 1. A legal authorization to practise pharmacy from another
Canadian province or a Canadian territory opens the applicable permit route. -/
def qualifiesForPermitRoute (context : Context) (version : TextVersion)
    (legalAuthorizationToPractisePharmacy otherProvinceOrTerritoryOfCanada : Prop) : Prop :=
  context.verifiedApplicableText version ∧ legalAuthorizationToPractisePharmacy ∧
    otherProvinceOrTerritoryOfCanada

/-- Section 2. The common application documents and fee, plus proof of the
specified course in the earlier archived text. -/
def permitApplicationComplies (context : Context) (version : TextVersion)
    (legalAuthorizationToPractisePharmacy otherProvinceOrTerritoryOfCanada
      writtenApplicationToSecretary authorizationEvidence submittedPrescribedFee
      provedSuccessfulSpecifiedCourse : Prop) : Prop :=
  qualifiesForPermitRoute context version legalAuthorizationToPractisePharmacy
    otherProvinceOrTerritoryOfCanada ∧
    writtenApplicationToSecretary ∧ authorizationEvidence ∧ submittedPrescribedFee ∧
    match version with
    | .frenchArchive2026 => True
    | .frenchTextInEnglishPlaceholder2012 => provedSuccessfulSpecifiedCourse

end QuebecLaw.PharmacyAct.ExternalAuthorizations
