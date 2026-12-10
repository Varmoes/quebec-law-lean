namespace QuebecLaw.FinancialCooperatives.FederationEthicsAndCommittees

def riskActivityClassificationAvailable336_1 (memberConduct unacceptableFinancialRiskToCreditUnion :
    Bool) : Bool :=
  memberConduct && unacceptableFinancialRiskToCreditUnion

def boardCommitteeAvailable337 (federationBylawsAuthorize : Bool) : Bool :=
  federationBylawsAuthorize

def specialCommitteeAvailable341 (particularMatter facilitatesFederationOperations
    requestedByGeneralMeeting : Bool) : Bool :=
  particularMatter || facilitatesFederationOperations || requestedByGeneralMeeting

def specialCommitteeRequired341 (requestedByGeneralMeeting : Bool) : Bool :=
  requestedByGeneralMeeting

def specialCommitteeSizeSufficient342 (members : Nat) : Bool :=
  members >= 3

def specialCommitteeInformationUseAllowed343 (boardAuthorizes informationRelevantToMandate :
    Bool) : Bool :=
  boardAuthorizes && informationRelevantToMandate

def specialCommitteeReportingSufficient344 (underBoardDirection reportsFindingsAndRecommendationsToBoard
    requestedByMeeting reportsToMeeting : Bool) : Bool :=
  underBoardDirection && reportsFindingsAndRecommendationsToBoard &&
    (!requestedByMeeting || reportsToMeeting)

inductive EthicsFunction345 where
  | inspectionIndependenceAndImpartiality
  | observeAdoptedRules
  | interveneInConflict
  | performEntrustedEthicsMandate
  | adviseOnPoliciesAndInterests

inductive ArchiveEdition where
  | french
  | english

def conflictRequestMatches345 (edition : ArchiveEdition) (directorBoardRequested
    creditUnionSupervisoryBoardRequested : Bool) : Bool :=
  match edition with
  | .french => directorBoardRequested && creditUnionSupervisoryBoardRequested
  | .english => directorBoardRequested || creditUnionSupervisoryBoardRequested

def ethicsFunctionAvailable345 (edition : ArchiveEdition) (directorBoardRequested
    creditUnionSupervisoryBoardRequested ethicsMandateEntrusted : Bool) : EthicsFunction345 → Bool
  | .interveneInConflict =>
    conflictRequestMatches345 edition directorBoardRequested creditUnionSupervisoryBoardRequested
  | .performEntrustedEthicsMandate => ethicsMandateEntrusted
  | _ => true

structure Rules346 where
  protectsFederationCreditUnionsAndMembers : Bool
  contractProcedureForRelatedParties : Bool
  creditConditionsForRelatedParties : Bool
  confidentialityProtection : Bool
  groupOrInstitutionConflictConduct : Bool
  applicableBodyInterventionProcedure : Bool

def rulesSufficient346 (f : Rules346) : Bool :=
  f.protectsFederationCreditUnionsAndMembers && f.contractProcedureForRelatedParties &&
    f.creditConditionsForRelatedParties && f.confidentialityProtection &&
    f.groupOrInstitutionConflictConduct && f.applicableBodyInterventionProcedure

def inspectorRulesRequired347 (personsInChargeOfCreditUnionInspection : Bool) : Bool :=
  personsInChargeOfCreditUnionInspection

def ruleApprovalAndTransmissionSufficient348 (submittedForApproval approvedWithoutAmendment
    copySentToAuthority : Bool) (daysAfterApproval : Nat) : Bool :=
  submittedForApproval && approvedWithoutAmendment && copySentToAuthority &&
    daysAfterApproval <= 30

def complaintWithinDuty349 (federationMember auxiliary bylawPermitsAuxiliaryComplaint : Bool) :
    Bool :=
  federationMember && (!auxiliary || bylawPermitsAuxiliaryComplaint)

def complaintProcessingSufficient349 (replied correctiveNeedAndComplianceChecked
    otherBodiesNeedNotice otherBodiesNotified : Bool) : Bool :=
  replied && correctiveNeedAndComplianceChecked && (!otherBodiesNeedNotice || otherBodiesNotified)

def boardNoticeRequired350 (ethicsOrConductRuleBreached boardBelievesCoveredContravention :
    Bool) : Bool :=
  ethicsOrConductRuleBreached || boardBelievesCoveredContravention

def authorityNoticeRequired350 (boardConsidersTimelyAppropriateRemedyNeglected : Bool) : Bool :=
  boardConsidersTimelyAppropriateRemedyNeglected

def recordsMayBeRequired351 (officerManagerOrEmployee usefulForEthicsBoardFunctions : Bool) : Bool :=
  officerManagerOrEmployee && usefulForEthicsBoardFunctions

def observationsAndRecommendationsSufficient352 (observationsReported
    recommendationsConsideredAppropriate recommendationsMade : Bool) : Bool :=
  observationsReported && (!recommendationsConsideredAppropriate || recommendationsMade)

def annualEthicsReportSufficient353 (sentToAuthority reportsActivities reportsRuleBreaches
    withinFourMonthsOfYearEnd : Bool) : Bool :=
  sentToAuthority && reportsActivities && reportsRuleBreaches && withinFourMonthsOfYearEnd

def opinionRequired354 (questionSubmittedByListedPersonOrBody : Bool) : Bool :=
  questionSubmittedByListedPersonOrBody

def ordinarySuspensionProcessSufficient355 (coveredPerson groundsEffectiveDateAndOpportunityInNotice
    noticeServed : Bool) (priorClearDays : Nat) : Bool :=
  coveredPerson && groundsEffectiveDateAndOpportunityInNotice && noticeServed && priorClearDays >= 3

def interimSuspensionAvailable355 (coveredPerson delayCouldPrejudiceMembersInBoardsOpinion :
    Bool) (durationDays : Nat) : Bool :=
  coveredPerson && delayCouldPrejudiceMembersInBoardsOpinion && durationDays <= 10

def suspensionDecisionNoticeSufficient355 (writtenNoticeToFederationBoard suspendedOfficerOrManager
    writtenNoticeToAuthority : Bool) (daysSinceDecision : Nat) : Bool :=
  writtenNoticeToFederationBoard && (!suspendedOfficerOrManager || writtenNoticeToAuthority) &&
    daysSinceDecision <= 5

def inspectionRecommendationsRequired356 (periodicInspectionReportReceived : Bool) : Bool :=
  periodicInspectionReportReceived

def generalReportSufficient357 (submittedToBoardAtFiscalYearEnd presentedAtAnnualMeeting
    addressesConflictPreventionOrResolution creditExtendedToRestrictedParties
    demonstratesApplicableCompliance : Bool) : Bool :=
  submittedToBoardAtFiscalYearEnd && presentedAtAnnualMeeting &&
    addressesConflictPreventionOrResolution &&
    (!creditExtendedToRestrictedParties || demonstratesApplicableCompliance)

def substitutionAvailable358 (directorBoardFailedToResolveConflict
    directorBoardFailedToApplyEthicsOrConductRule : Bool) : Bool :=
  directorBoardFailedToResolveConflict || directorBoardFailedToApplyEthicsOrConductRule

def ethicsBoardSizeSufficient359 (numberSetByBylaw : Bool) (members : Nat) : Bool :=
  numberSetByBylaw && members >= 5

def electionProcedureProvided360 (specifiedInFederationBylaw : Bool) : Bool :=
  specifiedInFederationBylaw

structure Disqualification361 where
  civilCodeDisqualification : Bool
  fraudOrDishonestyConviction : Bool
  pardoned : Bool
  employeeOfFederationOrMemberCreditUnion : Bool
  federationDirector : Bool
  officerManagerOrEmployeeOfAnotherFederation : Bool
  dismissedUnderListedSectionWithinFiveYears : Bool
  bylawDisqualification : Bool
  directorOfficerOrEmployeeOfCoveredFinancialGroupPerson : Bool
  groupVotingRightsBasisPoints : Nat

def disqualified361 (f : Disqualification361) : Bool :=
  f.civilCodeDisqualification || (f.fraudOrDishonestyConviction && !f.pardoned) ||
    f.employeeOfFederationOrMemberCreditUnion || f.federationDirector ||
    f.officerManagerOrEmployeeOfAnotherFederation || f.dismissedUnderListedSectionWithinFiveYears ||
    f.bylawDisqualification || f.directorOfficerOrEmployeeOfCoveredFinancialGroupPerson ||
    f.groupVotingRightsBasisPoints >= 1000

def officerSelectionSufficient362 (firstMeetingAfterOrganizationOrDuringOrAfterAnnualMeeting
    presidentAndSecretarySelectedFromMembers : Bool) : Bool :=
  firstMeetingAfterOrganizationOrDuringOrAfterAnnualMeeting && presidentAndSecretarySelectedFromMembers

def quorum363 (members present : Nat) : Bool :=
  present <= members && present * 2 > members

inductive CreditUnionPower364 where
  | examineBooksAndAccounts
  | timeLimitedManagementAgreement
  | servicesForMembers
  | jointlyEstablishOrAdministerServices
  | administerOrLiquidateCreditUnion
  | liquidateOrSequesterOnHypothec
  | gifts
  deriving DecidableEq

def listedPowerAvailable364 (agreementWithCreditUnionBoard fixedPeriod
    hypothecSecuresCreditUnionObligation : Bool) : CreditUnionPower364 → Bool
  | .timeLimitedManagementAgreement => agreementWithCreditUnionBoard && fixedPeriod
  | .liquidateOrSequesterOnHypothec => hypothecSecuresCreditUnionObligation
  | _ => true

def serviceProviderPermitted364 (federationOrSelectedLegalPersonOrPartnership : Bool) : Bool :=
  federationOrSelectedLegalPersonOrPartnership

def deemedPartyToServiceAgreement365 (noticeSentToCreditUnion : Bool) (yesVotes votesCast : Nat) :
    Bool :=
  noticeSentToCreditUnion && votesCast > 0 && yesVotes <= votesCast &&
    yesVotes * 3 >= votesCast * 2

def serviceWithdrawalSufficient365 (creditUnionBoardResolution
    copyForwardedToFederation : Bool) : Bool :=
  creditUnionBoardResolution && copyForwardedToFederation

end QuebecLaw.FinancialCooperatives.FederationEthicsAndCommittees
