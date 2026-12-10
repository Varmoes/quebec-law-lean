namespace QuebecLaw.DepositProtection.OriginalSupervisoryInformation

inductive InformationKind where
  | protectedInformationCommunicatedToAuthority (professionalSecrecyLitigationPrivilegeOrEvidenceRestriction : Bool)
  | riskProfileRating (madeByAuthorityOrThirdPersonUsingAuthorityInformation : Bool)
  | interventionStageRating (assignedUnderAuthorityFramework : Bool)
  | authorityInstructionOrderRecommendationOrReport (concernsInstitution : Bool)
  | institutionReportOrSelfAssessment (requestedByAuthority : Bool)
  | authorityAndDirectorOrOfficerCorrespondence (concernsListedInformation : Bool)
  | other

/-- Section 1 of the original regulation identifies information for the Act's confidentiality rule. -/
def classifiedConfidential1 (authorizedInstitution holdsInformationAboutItsAuthoritySupervision :
    Bool) (kind : InformationKind) : Bool :=
  authorizedInstitution && holdsInformationAboutItsAuthoritySupervision &&
    match kind with
    | .protectedInformationCommunicatedToAuthority covered => covered
    | .riskProfileRating covered => covered
    | .interventionStageRating covered => covered
    | .authorityInstructionOrderRecommendationOrReport covered => covered
    | .institutionReportOrSelfAssessment covered => covered
    | .authorityAndDirectorOrOfficerCorrespondence covered => covered
    | .other => false

inductive Initiator where
  | concernedInstitution
  | minister
  | authority
  | attorneyGeneral
  | other
  deriving DecidableEq

inductive ProceedingKind where
  | administrationOrEnforcementOfDepositInstitutionsAct
  | businessCorporationsAct
  | other

def proceedingWithin32_12_2 (initiator : Initiator) (kind : ProceedingKind)
    (quebecSavingsCompany : Bool) : Bool :=
  initiator != .other && match kind with
  | .administrationOrEnforcementOfDepositInstitutionsAct => true
  | .businessCorporationsAct => quebecSavingsCompany
  | .other => false

def institutionMayUseAsEvidence2 (concernedAuthorizedInstitution informationClassifiedUnder1
    qualifyingProceeding orderProhibitsOrRestrictsPublicationDisclosureOrDissemination
    inCameraOrder : Bool) : Bool :=
  concernedAuthorizedInstitution && informationClassifiedUnder1 && qualifyingProceeding &&
    (orderProhibitsOrRestrictsPublicationDisclosureOrDissemination || inCameraOrder)

/-- Valid civil dates are encoded as YYYYMMDD. Section 3 takes effect fifteen days after publication. -/
def originalCommencementDate3 : Nat := 20200611

def originalVersionApplies (date : Nat) (originalVersionVerified : Bool) : Bool :=
  date >= originalCommencementDate3 && originalVersionVerified

end QuebecLaw.DepositProtection.OriginalSupervisoryInformation
