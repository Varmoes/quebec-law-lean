namespace QuebecLaw.FinancialCooperatives.OriginalSupervisoryInformation

inductive SupervisoryInformationKind where
  | protectedInformationCommunicatedToAuthority
      (professionalSecrecyLitigationPrivilegeOrEvidenceRestriction : Bool)
  | riskProfileRating (madeByAuthorityFederationOrThirdPartyUsingTheirInformation : Bool)
  | interventionStageRating (assignedUnderAuthorityFramework : Bool)
  | supervisoryInstructionOrderRecommendationOrReport
      (madeByAuthorityOrFederationUnderActPowers : Bool)
  | cooperativeReportOrSelfAssessment (requestedByAuthorityOrFederationUnderInspectionPowers : Bool)
  | supervisoryCorrespondence (concernsListedInformationAndCoveredParties : Bool)
  | other

def classifiedConfidential1 (financialServicesCooperative
    heldByCooperativeInRelationToItsSupervisionByAuthority : Bool)
    (kind : SupervisoryInformationKind) : Bool :=
  financialServicesCooperative && heldByCooperativeInRelationToItsSupervisionByAuthority &&
    match kind with
    | .protectedInformationCommunicatedToAuthority qualifying => qualifying
    | .riskProfileRating qualifying => qualifying
    | .interventionStageRating qualifying => qualifying
    | .supervisoryInstructionOrderRecommendationOrReport qualifying => qualifying
    | .cooperativeReportOrSelfAssessment qualifying => qualifying
    | .supervisoryCorrespondence qualifying => qualifying
    | .other => false

inductive Initiator where
  | concernedCooperative
  | minister
  | authority
  | attorneyGeneral
  | other
  deriving DecidableEq

def coveredProceeding564_2_2 (concerningAdministrationOrEnforcementOfCooperativesAct : Bool)
    (initiator : Initiator) : Bool :=
  concerningAdministrationOrEnforcementOfCooperativesAct && initiator != .other

def cooperativeMayUseAsEvidence2 (concernedCooperative informationCoveredBySection1
    coveredProceeding protectivePublicationDisclosureOrDisseminationOrder inCameraOrder : Bool) :
    Bool :=
  concernedCooperative && informationCoveredBySection1 && coveredProceeding &&
    (protectivePublicationDisclosureOrDisseminationOrder || inCameraOrder)

def originalCommencementDate3 : Nat := 20200611

/-- The date is an ordered YYYYMMDD encoding of a valid civil date. -/
def originalVersionApplies (date : Nat) (originalVersionVerified : Bool) : Bool :=
  date >= originalCommencementDate3 && originalVersionVerified

end QuebecLaw.FinancialCooperatives.OriginalSupervisoryInformation
