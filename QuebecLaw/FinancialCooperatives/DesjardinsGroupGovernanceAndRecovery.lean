namespace QuebecLaw.FinancialCooperatives.DesjardinsGroupGovernanceAndRecovery

def groupWithdrawalAvailable (cooperativeDissolves : Prop) : Prop := cooperativeDissolves

def memberCreditUnionExclusionOrWithdrawalAvailable : Bool := false

def thirdPartyIssueAllowed (groupCooperative capitalOrInvestmentShare groupBylawsAuthorize :
    Prop) : Prop := groupCooperative ∧ capitalOrInvestmentShare ∧ groupBylawsAuthorize

def thirdPartyTransferAllowed (eligibleForThirdPartyIssue groupBylawsRestrictTransfer : Prop) :
    Prop := eligibleForThirdPartyIssue ∧ ¬ groupBylawsRestrictTransfer

def separateFundPurchaseAllowed (fundEstablishedForCapitalShares groupCooperativeCapitalShare :
    Prop) : Prop := fundEstablishedForCapitalShares ∧ groupCooperativeCapitalShare

def thirdPartyIssueBylawsCompliant (provideForThirdPartyIssue specifyShareTerms : Prop) :
    Prop := provideForThirdPartyIssue → specifyShareTerms

def holderResolutionApproved (votesInFavour votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesInFavour ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesInFavour

def adverseAmendmentMayTakeEffect (approvedByAffectedHolderMeeting : Prop) : Prop :=
  approvedByAffectedHolderMeeting

def votingWeight (bylawWeight : Option Nat) : Nat := bylawWeight.getD 1

def holderMeetingCompliant (followsSpecialFederationMeetingRules
    representationCompliesWithSection298 : Prop) : Prop :=
  followsSpecialFederationMeetingRules ∧ representationCompliesWithSection298

def nonShareCapitalSecurityIssueAllowed (issuedByFederation issuedByMemberCreditUnion
    bylawsAuthorizeMemberIssuance notCapitalStockOrShareCapital designedForAdequateCapital :
    Prop) : Prop :=
  (issuedByFederation ∨ (issuedByMemberCreditUnion ∧ bylawsAuthorizeMemberIssuance)) ∧
    notCapitalStockOrShareCapital ∧ designedForAdequateCapital

def discretionaryInterestApplies (securityTermsProvideFederationSoleDiscretion : Prop) :
    Prop := securityTermsProvideFederationSoleDiscretion

def officerOrManagerDutyCompliant (prudenceDiligenceHonestyAndLoyalty
    ownCooperativeAndGroupInterestsConflict favoursGroupInterest : Prop) : Prop :=
  prudenceDiligenceHonestyAndLoyalty ∧
    (ownCooperativeAndGroupInterestsConflict → favoursGroupInterest)

def groupInterestAssessedCompliantly (treatsGroupAsSingleEntityIncludingFund : Prop) :
    Prop := treatsGroupAsSingleEntityIncludingFund

def adaptedSection103ReferenceApplies (groupCooperativeOrFund : Prop) : Prop :=
  groupCooperativeOrFund

def oversightBylawDepartureAvailable (specifiedSupervisionOrEthicsProvisions groupBylaw :
    Prop) : Prop := specifiedSupervisionOrEthicsProvisions ∧ groupBylaw

def oversightBoardDissolutionAllowed (federationOrders groupBylawConditionsMet : Prop) :
    Prop := federationOrders ∧ groupBylawConditionsMet

inductive OversightRecipient where
  | creditUnionBoard | federation | otherCreditUnionOrgan | federationBoard | otherFederationOrgan

inductive CreditUnionSubstitute where
  | federation | otherCreditUnionOrgan

def creditUnionOversightRecipient (substitute : Option CreditUnionSubstitute) :
    OversightRecipient :=
  match substitute with
  | none => .creditUnionBoard
  | some .federation => .federation
  | some .otherCreditUnionOrgan => .otherCreditUnionOrgan

def federationOversightRecipient (bylawsIdentifyOtherFederationOrgan : Bool) :
    OversightRecipient :=
  if bylawsIdentifyOtherFederationOrgan then .otherFederationOrgan else .federationBoard

def ethicsRulesCompliant (protectGroup protectCooperatives protectTheirMembers : Prop) :
    Prop := protectGroup ∧ protectCooperatives ∧ protectTheirMembers

def groupReplacesNetwork (legalPersonBelongsToGroup applies61_1_63_1OrChapterXDivisionI :
    Prop) : Prop := legalPersonBelongsToGroup ∧ applies61_1_63_1OrChapterXDivisionI

def federationAdditionalMissionCompliant (desjardinsRiskManagement groupFinancialHealthAndSustainability :
    Prop) : Prop := desjardinsRiskManagement ∧ groupFinancialHealthAndSustainability

def shareExchangeAvailable (capitalOrInvestmentSharesOfClassOrSeries issuedByGroupCreditUnions
    replacementIssuedBySameCreditUnionsOrAnotherGroupCooperative : Prop) : Prop :=
  capitalOrInvestmentSharesOfClassOrSeries ∧ issuedByGroupCreditUnions ∧
    replacementIssuedBySameCreditUnionsOrAnotherGroupCooperative

def exchangeRouteAvailable (allAffectedHoldersConsent meetingApprovesAsAdverseBylawAmendment :
    Prop) : Prop := allAffectedHoldersConsent ∨ meetingApprovesAsAdverseBylawAmendment

inductive ApprovedExchangeEffect where
  | exchange | compelledTransferAtPar
  deriving DecidableEq

def effectOfApprovedExchange (votedAgainst : Bool) : ApprovedExchangeEffect :=
  if votedAgainst then .compelledTransferAtPar else .exchange

def expandedInterventionPowerAvailable (federationConsidersGroupFinancialPositionWarrants
    groupCooperative : Prop) : Prop :=
  federationConsidersGroupFinancialPositionWarrants ∧ groupCooperative

def federationMayRequestFundIntervention (mayExerciseSection407_1Powers : Prop) : Prop :=
  mayExerciseSection407_1Powers

def recoveryPlanCompliant (establishedByFederation specifiesOperations
    aimsForActivityContinuityOnDeterioration : Prop) : Prop :=
  establishedByFederation ∧ specifiesOperations ∧ aimsForActivityContinuityOnDeterioration

def planRevisionRequired (authorityIntervalReached authorityRequiresRevision : Prop) : Prop :=
  authorityIntervalReached ∨ authorityRequiresRevision

def planSubmissionRequired (planOrAmendment : Prop) : Prop := planOrAmendment

def writtenInstructionsRequired (authorityFindsContinuityOrImplementationProblem
    federationGivenWrittenObservationOpportunity : Prop) : Prop :=
  authorityFindsContinuityOrImplementationProblem ∧ federationGivenWrittenObservationOpportunity

def deteriorationNoticeCompliant (financialDeterioration notifiedAuthorityWithoutDelay : Prop) :
    Prop := financialDeterioration → notifiedAuthorityWithoutDelay

def recoveryOrderRequirementsMet (authorityConsidersPublicInterest federationRequestsOrder
    federationGivenDispatchSensitiveObservationOpportunity : Prop) : Prop :=
  authorityConsidersPublicInterest ∧
    (federationRequestsOrder ∨ federationGivenDispatchSensitiveObservationOpportunity)

def recoveryOrderFormCompliant (written publishedInBulletin : Prop) : Prop :=
  written ∧ publishedInBulletin

/-- This models the statutory finality language, without resolving external review doctrines. -/
def orderReviewAvailableUnderThisSection : Bool := false

def federationRecoveryPowersActive (authorityOrder recoveryOperationsOngoing : Prop) : Prop :=
  authorityOrder ∧ recoveryOperationsOngoing

def fundBoardPowersSuspended (authorityOrder recoveryOperationsOngoing : Prop) : Prop :=
  authorityOrder ∧ recoveryOperationsOngoing

def recoveryEnds (authorityOrdersClosureAfterFinancialPositionRectified
    resolutionBoardOrdersSection40_12Operations : Prop) : Prop :=
  authorityOrdersClosureAfterFinancialPositionRectified ∨ resolutionBoardOrdersSection40_12Operations

def fundAssetDistributionCompliant (allGroupLegalPersonsCanPayDepositorsAndCreditorsFullyProperlyPromptly :
    Prop) : Prop := allGroupLegalPersonsCanPayDepositorsAndCreditorsFullyProperlyPromptly

def mutualizationCompliant (interventionCostsSharedBetweenGroupCooperatives : Prop) :
    Prop := interventionCostsSharedBetweenGroupCooperatives

def fundInterventionRequired (appearsNecessaryToProtectCooperativeCreditors : Prop) :
    Prop := appearsNecessaryToProtectCooperativeCreditors

inductive FundIntervention where
  | assignEnterprisePart | transferEnterprisePartBetweenCreditUnions | amalgamateCreditUnions
  | dissolveCreditUnion | createBadAssetLiquidationEntity

def interventionAllowed (action : FundIntervention) (targetsQualifyingCreditUnion
    depositsPreviouslyTransferredToAuthorizedInstitution : Prop) : Prop :=
  targetsQualifyingCreditUnion ∧
    match action with
    | .dissolveCreditUnion => depositsPreviouslyTransferredToAuthorizedInstitution
    | _ => True

def compensationRequired (fundOrdersTransferToAnotherCreditUnionOrAmalgamation : Prop) :
    Prop := fundOrdersTransferToAnotherCreditUnionOrAmalgamation

end QuebecLaw.FinancialCooperatives.DesjardinsGroupGovernanceAndRecovery
