import QuebecLaw.TrustCompanies.OriginalSupervisoryInformation

open QuebecLaw.TrustCompanies.OriginalSupervisoryInformation

private def riskRating (authorityEstablished thirdPersonBasedOnAuthorityData : Prop) :
    ListedInformationFacts where
  heldByAuthorizedCompanyForItsAuthoritySupervision := True
  category := .riskProfileRating
  riskRatingAssignedToCompany := True
  authorityEstablishedRating := authorityEstablished
  thirdPersonRatingBasedOnAuthorityInformation := thirdPersonBasedOnAuthorityData
  interventionStageAssignedUnderAuthorityFramework := False
  authorityInstrumentConcernsCompany := False
  companyProducedReportAtAuthorityRequest := False
  correspondenceBetweenAuthorityAndDirectorOrOfficerAboutSectionOneInformation := False

example : listedInformationConfidential (riskRating False True) :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ listedInformationConfidential (riskRating False False) := fun h =>
  h.2.2.elim id id

example : proceedingWithin157ParagraphTwo .attorneyGeneral False True :=
  ⟨by decide, Or.inr trivial⟩

example : evidenceUseAuthorized 20200611 True True True True False True :=
  ⟨⟨by decide, trivial⟩, trivial, trivial, trivial, Or.inr trivial⟩

example : ¬ evidenceUseAuthorized 20200611 True True True True False False :=
  fun h => h.2.2.2.2.elim id id

example : ¬ evidenceUseAuthorized 20200610 True True True True True False := by
  simp [evidenceUseAuthorized, originalVersionApplies, commencementDate]
