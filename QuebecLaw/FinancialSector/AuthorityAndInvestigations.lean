namespace QuebecLaw.FinancialSector.AuthorityAndInvestigations

/-- Section 1. AMF established as legal person and State mandatary. -/
def authorityConstituted
    (legalPerson stateMandatary : Prop) : Prop :=
  legalPerson ∧ stateMandatary

/-- Section 2. Authority alone bound where it acts in its own name; State-domain assets may answer for its obligations. -/
def ownNameBindsOnlyAuthority
    (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- Section 3. National-capital head office and initial/change Gazette publication. -/
def officePublicationCompliant
    (officeInNationalCapital initialLocationPublished relocationOccurred relocationNoticePublished : Prop) : Prop :=
  officeInNationalCapital ∧ initialLocationPublished ∧ (relocationOccurred → relocationNoticePublished)

/-- Section 4. Six mission branches including separately numbered derivatives supervision. -/
def missionFunctionsMet
    (consumerAssistance solvencyAndLegalCompliance distributionSupervision securitiesMarketSupervision derivativesSupervision compensationProgramsAndFunds : Prop) : Prop :=
  consumerAssistance ∧ solvencyAndLegalCompliance ∧ distributionSupervision ∧ securitiesMarketSupervision ∧ derivativesSupervision ∧ compensationProgramsAndFunds

/-- Section 6. Appropriate regulatory structure and coordination requirements. -/
def administrativeStructureCompliant
    (appropriateForRegulation coordinatesDirectoratesIndustryDisclosureAndInvestigations : Prop) : Prop :=
  appropriateForRegulation ∧ coordinatesDirectoratesIndustryDisclosureAndInvestigations

/-- Section 7. Statutory jurisdiction and administrative assignments; general information/reference centre function. -/
def authorityStatutoryJurisdiction
    (conferredByThisAct conferredByScheduleOneOrOtherAct entrustedByActOrGovernment : Prop) : Prop :=
  conferredByThisAct ∨ conferredByScheduleOneOrOtherAct ∨ entrustedByActOrGovernment

/-- Section 8. Five statutory objectives guiding the Authority's exercise of functions. -/
def functionsFollowStatutoryObjectives
    (fostersConfidence promotesQualityCompetitiveAvailability effectiveInnovativeFramework dependableInformation consumerProtectionAndDisputeResolution : Prop) : Prop :=
  fostersConfidence ∧ promotesQualityCompetitiveAvailability ∧ effectiveInnovativeFramework ∧ dependableInformation ∧ consumerProtectionAndDisputeResolution

/-- Section 8.1. Annual publication before June 30, Québec business scope, separate exclusion for credit-agent financial position. -/
def annualOnlinePublicationCompliant
    (coveredInstitution QuebecBusinessDataAndAnalysisPublished creditAssessmentAgent financialPositionDataAndAnalysisPublished : Prop) (month day : Nat) : Prop :=
  coveredInstitution → (month < 6 ∨ (month = 6 ∧ day < 30)) ∧ QuebecBusinessDataAndAnalysisPublished ∧ (¬ creditAssessmentAgent → financialPositionDataAndAnalysisPublished)

/-- Section 9. Qualifying Act and delegation or appointment routes, excluding M-11.5. -/
def inspectionDesignationAvailable
    (coveredAct miningOilAndGasTransparencyAct staffDesignated nonStaffAuthorizedInWriting selfRegulatorDelegationAgreementCompliant : Prop) : Prop :=
  coveredAct ∧ ¬ miningOilAndGasTransparencyAct ∧ (staffDesignated ∨ nonStaffAuthorizedInWriting ∨ selfRegulatorDelegationAgreementCompliant)

/-- Section 10. Reasonable-time inspection entry and statutory relevance rules for demands, examination, copying and custodian cooperation. -/
def inspectionEntryAuthority
    (authorizedInspector reasonableTime coveredActivitiesAtEstablishment : Prop) : Prop :=
  authorizedInspector ∧ reasonableTime ∧ coveredActivitiesAtEstablishment

/-- Section 11. Inspector must identify and show authorization on request; good-faith immunity modeled separately. -/
def inspectionIdentificationCompliant
    (requested identificationProduced authorizationDocumentShown : Prop) : Prop :=
  requested → identificationProduced ∧ authorizationDocumentShown

/-- Section 12. Reasonable grounds and private investigation on initiative or request. -/
def investigationAvailable
    (reasonableGroundsCoveredActContravention initiatedByAuthorityOrRequest heldInCamera : Prop) : Prop :=
  reasonableGroundsCoveredActContravention ∧ initiatedByAuthorityOrRequest ∧ heldInCamera

/-- Section 13. Authority may assign all or part of §12 powers to eligible §9 persons. -/
def investigationDelegationAvailable
    (authorityAuthorized section9FirstOrSecondParagraphPerson : Prop) : Prop :=
  authorityAuthorized ∧ section9FirstOrSecondParagraphPerson

/-- Section 14. Investigator inherits commissioner powers and immunity except ordering imprisonment. -/
def commissionerPowerAvailable
    (authorizedInvestigator commissionerPower powerToOrderImprisonment : Prop) : Prop :=
  authorizedInvestigator ∧ commissionerPower ∧ ¬ powerToOrderImprisonment

/-- Section 14.1. Authority may prohibit communications except to the person's lawyer. -/
def investigationCommunicationMayBeProhibited
    (informationRelatesToInvestigation recipientIsPersonsLawyer : Prop) : Prop :=
  informationRelatesToInvestigation ∧ ¬ recipientIsPersonsLawyer

/-- Section 14.2. Witness may be assisted by lawyer of choice. -/
def chosenLawyerAssistanceAvailable
    (calledToTestifyInInvestigationOrExamination : Prop) : Prop :=
  calledToTestifyInInvestigationOrExamination

/-- Section 15. Transmit all investigation reports to Authority. -/
def investigatorReportDutyMet
    (investigator allReportsTransmittedToAuthority : Prop) : Prop :=
  investigator → allReportsTransmittedToAuthority

/-- Section 15.1. Specified secrecy refusal bar for accountant audit/interim review and geologist/engineer mining reports. Separate accountant search-response rule pending. -/
def professionalSecrecyRefusalBar
    (coveredEntitySubjectToListedInvestigation authorizedRecipient accountantAuditOrInterimReview geologistOrEngineerMiningReport otherProtectedProfessionalSecrecy : Prop) : Prop :=
  coveredEntitySubjectToListedInvestigation ∧ authorizedRecipient ∧ (accountantAuditOrInterimReview ∨ geologistOrEngineerMiningReport) ∧ ¬ otherProtectedProfessionalSecrecy

/-- Section 15.2. Confidentiality and closed authorization set for §15.1 material. -/
def obtainedInformationUseCompliant
    (obtainedUnderSection151 usedOrCommunicated authorizedUnder153To157 : Prop) : Prop :=
  (obtainedUnderSection151 ∧ usedOrCommunicated) → authorizedUnder153To157

/-- Section 15.3. Internal access and use limited to covered purpose and role need. -/
def internalSection151AccessAllowed
    (withinAuthority investigationOrSearchPurpose dutiesRequireKnowledge : Prop) : Prop :=
  withinAuthority ∧ investigationOrSearchPurpose ∧ dutiesRequireKnowledge

/-- Section 15.4. Communication to authorized investigator or expert for relevant purposes with equivalent undertaking. -/
def investigativeSupportCommunicationAllowed
    (authorizedInvestigatorOrExpert investigationOrSearchPurpose obtainedEquivalentConfidentialityUndertaking : Prop) : Prop :=
  authorizedInvestigatorOrExpert ∧ investigationOrSearchPurpose ∧ obtainedEquivalentConfidentialityUndertaking

/-- Section 15.5. Testimony and production limit applies to current and former roles; civil use prohibition and §19.1 route recorded separately. -/
def mayTestifyOrProduceSection151Material
    (coveredCurrentOrFormerPerson necessaryForPostInvestigationOrSearchProceeding authorityIsParty : Prop) : Prop :=
  coveredCurrentOrFormerPerson ∧ necessaryForPostInvestigationOrSearchProceeding ∧ authorityIsParty

/-- Section 15.6. Five limited recipient routes for §15.1 material; further §15.7 safeguards apply to Canadian authority and MOU routes. -/
def section151ExternalCommunicationAvailable
    (quebecPoliceAndOffenceGroundsAndNecessity canadianSecuritiesAuthorityAndNecessity otherMouSignatoryAndNecessity accountantsOrderAgreementAndMatchingAuditMaterial geologistsOrEngineersOrderAndMatchingMiningMaterial : Prop) : Prop :=
  quebecPoliceAndOffenceGroundsAndNecessity ∨ canadianSecuritiesAuthorityAndNecessity ∨ otherMouSignatoryAndNecessity ∨ accountantsOrderAgreementAndMatchingAuditMaterial ∨ geologistsOrEngineersOrderAndMatchingMiningMaterial

/-- Section 15.7. Prior undertaking for regulator routes and refusal when paragraph 3 lacks equivalent protection. -/
def regulatoryRecipientSafeguardsMet
    (paraTwoOrThreeCommunication priorPurposeAndEquivalentConfidentialityUndertaking paraThreeCommunication authorityFindsEquivalentProtectionLacking : Prop) : Prop :=
  (paraTwoOrThreeCommunication → priorPurposeAndEquivalentConfidentialityUndertaking) ∧ (paraThreeCommunication → ¬ authorityFindsEquivalentProtectionLacking)

/-- Section 16. Authority authorization necessary for access; includes voluntary guideline materials despite A-2.1 §§9 and 59. -/
def authorityInformationAccessAllowed
    (coveredInformationOrDocument generalOrSpecificAuthorization : Prop) : Prop :=
  coveredInformationOrDocument ∧ generalOrSpecificAuthorization

/-- Section 16.1. Bars compelled evidence in specified proceedings, preserving enumerated statutory exceptions. -/
def compelledEvidenceBar
    (civilOrAdministrativeProceeding evidenceObtainedInExerciseOfCoveredFunctions proceedingUnderThisActOrSection7Act preservedStatutoryException : Prop) : Prop :=
  civilOrAdministrativeProceeding ∧ evidenceObtainedInExerciseOfCoveredFunctions ∧ ¬ proceedingUnderThisActOrSection7Act ∧ ¬ preservedStatutoryException

/-- Section 17. Two grounds for summary dismissal with mandatory applicant notice. -/
def investigationRequestMayBeDismissed
    (frivolous clearlyUnfounded : Prop) : Prop :=
  frivolous ∨ clearlyUnfounded

/-- Section 17.0.1. Permits reports to Authority notwithstanding enumerated privacy and confidentiality obligations, preserving lawyer/notary-client secrecy. -/
def protectedDisclosureAvailable
    (believedEvidenceOfPastImpendingOrRequestedContravention section7Act recipientAuthority lawyerOrNotaryClientSecrecy : Prop) : Prop :=
  believedEvidenceOfPastImpendingOrRequestedContravention ∧ section7Act ∧ recipientAuthority ∧ ¬ lawyerOrNotaryClientSecrecy

/-- Section 2. State-domain ownership does not bar enforcement of Authority obligations. -/
def authorityAssetsAnswerForAuthorityObligation (authorityProperty authorityObligation : Prop) :
    Prop :=
  authorityProperty ∧ authorityObligation

/-- Section 10. A custodian must provide and facilitate examination of requested documents. -/
def custodyObligationMet (custodyPossessionOrControl authorizedRequest communicated
    facilitatedExamination : Prop) : Prop :=
  (custodyPossessionOrControl ∧ authorizedRequest) → communicated ∧ facilitatedExamination

/-- Section 11. Good faith in exercising inspection functions bars proceedings for the acts. -/
def inspectorProceedingsBarred (authorizedInspector actedInFunctions inGoodFaith : Prop) : Prop :=
  authorizedInspector ∧ actedInFunctions ∧ inGoodFaith

/-- Section 15.5. Section 19.1 supplies its own authorized-purpose route. -/
def civilSuitUseBar (obtainedUnderSection151 usedOrCommunicatedForCivilSuit : Prop) : Prop :=
  obtainedUnderSection151 ∧ usedOrCommunicatedForCivilSuit

def section191PurposeUseAllowed (obtainedUnderSection151 forSection191Purpose : Prop) : Prop :=
  obtainedUnderSection151 ∧ forSection191Purpose

/-- Section 17. A dismissed applicant must be informed. -/
def dismissalNoticeDutyMet (requestDismissed applicantInformed : Prop) : Prop :=
  requestDismissed → applicantInformed

end QuebecLaw.FinancialSector.AuthorityAndInvestigations
