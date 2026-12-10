namespace QuebecLaw.TrustCompanies.OriginalSupervisoryInformation

/-- Section 3. May 27, 2020 publication plus fifteen days, in YYYYMMDD form. -/
def commencementDate : Nat := 20200611

def originalVersionApplies (date : Nat) (verifiedVersionGoverns : Prop) : Prop :=
  commencementDate ≤ date ∧ verifiedVersionGoverns

inductive ListedInformation where
  | riskProfileRating
  | interventionStageRating
  | authorityInstructionOrderRecommendationOrReport
  | companyReportOrSelfAssessment
  | relatedCorrespondence

structure ListedInformationFacts where
  heldByAuthorizedCompanyForItsAuthoritySupervision : Prop
  category : ListedInformation
  riskRatingAssignedToCompany : Prop
  authorityEstablishedRating : Prop
  thirdPersonRatingBasedOnAuthorityInformation : Prop
  interventionStageAssignedUnderAuthorityFramework : Prop
  authorityInstrumentConcernsCompany : Prop
  companyProducedReportAtAuthorityRequest : Prop
  correspondenceBetweenAuthorityAndDirectorOrOfficerAboutSectionOneInformation : Prop

/-- Section 1. Additional information types protected under parent Act section 156. -/
def listedInformationConfidential (facts : ListedInformationFacts) : Prop :=
  facts.heldByAuthorizedCompanyForItsAuthoritySupervision ∧
    match facts.category with
    | .riskProfileRating =>
        facts.riskRatingAssignedToCompany ∧
          (facts.authorityEstablishedRating ∨ facts.thirdPersonRatingBasedOnAuthorityInformation)
    | .interventionStageRating => facts.interventionStageAssignedUnderAuthorityFramework
    | .authorityInstructionOrderRecommendationOrReport => facts.authorityInstrumentConcernsCompany
    | .companyReportOrSelfAssessment => facts.companyProducedReportAtAuthorityRequest
    | .relatedCorrespondence =>
        facts.correspondenceBetweenAuthorityAndDirectorOrOfficerAboutSectionOneInformation

def privilegeInformationConfidential (advocateOrNotarySecrecy litigationPrivilege
    evidentiaryCommunicationRestriction protectedInCompanysFavour companyCommunicatedItToAuthority :
    Prop) : Prop :=
  (advocateOrNotarySecrecy ∨ litigationPrivilege ∨ evidentiaryCommunicationRestriction) ∧
    protectedInCompanysFavour ∧ companyCommunicatedItToAuthority

inductive ProceedingInitiator where
  | concernedCompany
  | ministerOfFinance
  | authority
  | attorneyGeneral
  | other
  deriving DecidableEq

def proceedingWithin157ParagraphTwo (initiator : ProceedingInitiator)
    (administrationOrEnforcementOfTrustCompaniesAct administrationOrEnforcementOfCorporationsAct :
      Prop) : Prop :=
  initiator ≠ .other ∧
    (administrationOrEnforcementOfTrustCompaniesAct ∨ administrationOrEnforcementOfCorporationsAct)

/-- Section 2. Conditions of the concerned company's use as evidence under section 157(2). -/
def evidenceUseAuthorized (date : Nat) (verifiedVersionGoverns concernedAuthorizedCompanyUses
    informationUnderSectionOne qualifyingProceeding orderProhibitsOrRestrictsDisclosure
    inCameraOrder : Prop) : Prop :=
  originalVersionApplies date verifiedVersionGoverns ∧ concernedAuthorizedCompanyUses ∧
    informationUnderSectionOne ∧ qualifyingProceeding ∧
    (orderProhibitsOrRestrictsDisclosure ∨ inCameraOrder)

end QuebecLaw.TrustCompanies.OriginalSupervisoryInformation
