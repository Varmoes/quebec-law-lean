namespace QuebecLaw.FinancialCooperatives.WindingUpAndSupervisoryPowers

def finalAccountSufficient547_65 (initialAndRemainingAssetsIdentified disposalAndProceedsReported
    obligationsPerformedForgivenOrProvidedForReported courseOfWindingUpReported : Bool) : Bool :=
  initialAndRemainingAssetsIdentified && disposalAndProceedsReported &&
    obligationsPerformedForgivenOrProvidedForReported && courseOfWindingUpReported

def courtSupervisionRequired547_66 (authorityApprovalCannotBeGiven : Bool) : Bool :=
  authorityApprovalCannotBeGiven

def closureNoticeSufficient547_67 (sentToRegistrar signed statesFinalAccountApproved
    describesProcessAndApplicableCourtOrderCompliance : Bool) : Bool :=
  sentToRegistrar && signed && statesFinalAccountApproved &&
    describesProcessAndApplicableCourtOrderCompliance

def booksMustBePreserved547_68 (withinFiveYearsAfterClosure requiredAsEvidenceInProceeding : Bool) :
    Bool :=
  withinFiveYearsAfterClosure || requiredAsEvidenceInProceeding

def courtSupervisionApplicationSufficient547_69 (qualifiedApplicant authorityIsApplicant
    liquidatorIsApplicant authorityNotified liquidatorNotified : Bool) : Bool :=
  qualifiedApplicant && (authorityIsApplicant || authorityNotified) &&
    (liquidatorIsApplicant || liquidatorNotified)

def registerCommunicationSufficient547_70 (clerkSentJudgmentAndRegistrarDeposited
    appealed clerkPromptlySentAppealNoticeAndRegistrarDeposited : Bool) : Bool :=
  clerkSentJudgmentAndRegistrarDeposited &&
    (!appealed || clerkPromptlySentAppealNoticeAndRegistrarDeposited)

inductive WindingUpOrder547_71 where
  | stayProceedings
  | identifyOrProvideForObligations
  | instructLiquidator
  | approveDepositAssumptionArrangement
  | requireProvisionForLiability
  | establishClaimDeadline
  | rankPreAmalgamationShares
  | approveFinalAccount

def courtOrderWithinScope547_71 (_ : WindingUpOrder547_71)
    (rulingOnApplication concernsWindingUp : Bool) : Bool :=
  rulingOnApplication && concernsWindingUp

def immovableCollateralAppraisalAvailable548 (authorityConsidersValueBelowLoanAndInterest
    authorityConsidersSecurityInsufficient : Bool) : Bool :=
  authorityConsidersValueBelowLoanAndInterest || authorityConsidersSecurityInsufficient

def bookValueAdjustmentAvailable548 (qualifyingAppraisalCompleted : Bool) : Bool :=
  qualifyingAppraisalCompleted

inductive ArchiveEdition where
  | french
  | english

def appraisalObjectMatches549 (edition : ArchiveEdition) (assetInQuestion immovable : Bool) :
    Bool :=
  match edition with
  | .french => assetInQuestion
  | .english => immovable

def adjustmentObjectMatches549 (edition : ArchiveEdition) (assetInQuestion recordedLoan : Bool) :
    Bool :=
  match edition with
  | .french => assetInQuestion
  | .english => recordedLoan

def appraisalAvailable549 (authorityConsidersMarketValueBelowBookValue : Bool) : Bool :=
  authorityConsidersMarketValueBelowBookValue

def priorAppraisalProcessSufficient550 (notifiedCooperative creditUnion notifiedFederation
    opportunityForObservations : Bool) : Bool :=
  notifiedCooperative && (!creditUnion || notifiedFederation) && opportunityForObservations

def valuationReductionNoticeSufficient550 (writtenToCooperative auditorApplicable writtenToAuditor :
    Bool) : Bool :=
  writtenToCooperative && (!auditorApplicable || writtenToAuditor)

def appraisalChargedToCooperative551 (authorityDecidesOtherwise : Bool) : Bool :=
  !authorityDecidesOtherwise

def auditOversightSufficient552 (ensuresCooperativeActivitiesAndOperationsAuditedUnderAct : Bool) :
    Bool :=
  ensuresCooperativeActivitiesAndOperationsAuditedUnderAct

def federationInspectionRequired553 (authorityConsidersAdvisable : Bool) : Bool :=
  authorityConsidersAdvisable

def independentCreditUnionInspectionRequired554 (outsideFederation authorityConsidersAdvisable :
    Bool) : Bool :=
  outsideFederation && authorityConsidersAdvisable

def inspectionScopeSufficient555 (financialPoliciesPracticesAndControlsEvaluated
    accuracyOfStatementsVerified applicableRuleComplianceChecked : Bool) : Bool :=
  financialPoliciesPracticesAndControlsEvaluated && accuracyOfStatementsVerified &&
    applicableRuleComplianceChecked

def ownInitiativeInquiryAvailable556 (coveredCooperativeIssuerOrControlledHoldingCompany
    authorityConsidersExpedientForAct : Bool) : Bool :=
  coveredCooperativeIssuerOrControlledHoldingCompany && authorityConsidersExpedientForAct

def qualifiedInspectionRequest557 (boardSupervisoryBoardOrFederationRequested : Bool)
    (membersRequesting totalMembers : Nat) : Bool :=
  boardSupervisoryBoardOrFederationRequested ||
    (totalMembers > 0 && membersRequesting <= totalMembers &&
      (membersRequesting >= 100 || membersRequesting * 3 >= totalMembers))

def inspectionEntryPermitted558 (coveredInspectionOrInvestigation
    establishmentOfLegalPersonUnderExamination reasonableTime : Bool) : Bool :=
  coveredInspectionOrInvestigation && establishmentOfLegalPersonUnderExamination && reasonableTime

def requiredDocumentsMustBeProvided559 (authorityCanRequire : Bool) : Bool :=
  authorityCanRequire

def identificationSufficient560 (requested identifiesSelf
    producesCertificateSignedByExecutiveOrAuthorizedStaff : Bool) : Bool :=
  !requested || (identifiesSelf && producesCertificateSignedByExecutiveOrAuthorizedStaff)

def interferenceProhibited561 (hindersCoveredInspectorOrInvestigator : Bool) : Bool :=
  hindersCoveredInspectorOrInvestigator

def documentSeizureAuthorized562 (actorExercisingAuthorityInspectionPowers
    reasonableGroundsCoveredOffence relevantDocument copyLeftWithPerson : Bool) : Bool :=
  actorExercisingAuthorityInspectionPowers && reasonableGroundsCoveredOffence &&
    relevantDocument && copyLeftWithPerson

def retentionTimeSatisfied563 (daysSinceSeizure : Nat) (timelyProceeding : Bool)
    (courtOrderedTimeLimit : Option Nat) : Bool :=
  match courtOrderedTimeLimit with
  | some limit => limit <= 180 && daysSinceSeizure <= limit
  | none => daysSinceSeizure <= 90 || timelyProceeding

def publicInterestInquiryAvailable564 (withinAuthorityJurisdiction
    authorityConsidersPublicInterestRequires : Bool) : Bool :=
  withinAuthorityJurisdiction && authorityConsidersPublicInterestRequires

def supervisoryConfidentiality564_1 (informationPrescribedByMinisterialRegulation
    heldByCooperativeInRelationToAuthoritySupervision : Bool) : Bool :=
  informationPrescribedByMinisterialRegulation && heldByCooperativeInRelationToAuthoritySupervision

def evidenceException564_2 (attorneyGeneralMinisterOrAuthorityUsing
    concernedCooperativeUsing compliesWithRegulation proceedingUnderThisAct
    personCompellableUsing proceedingUnderThisActOrOtherAuthorityAct
    proceedingBroughtByListedParty : Bool) : Bool :=
  attorneyGeneralMinisterOrAuthorityUsing ||
    (proceedingBroughtByListedParty &&
      ((concernedCooperativeUsing && compliesWithRegulation && proceedingUnderThisAct) ||
        (personCompellableUsing && proceedingUnderThisActOrOtherAuthorityAct)))

def supervisoryConfidentialityNotWaived564_3 (coveredCommunicationOutsideListedCases
    privilegedMaterialCommunicatedToAuthority : Bool) : Bool :=
  coveredCommunicationOutsideListedCases || privilegedMaterialCommunicatedToAuthority

def protectionsDisapplied564_4 (mustBePublicByLaw
    heldByCooperativeInDocumentSentUnderAnotherAct : Bool) : Bool :=
  mustBePublicByLaw || heldByCooperativeInDocumentSentUnderAnotherAct

def separateEntityRequirementAvailable564_5 (nonCooperativeActivity standaloneEnterprise
    authorityConsidersApplicationDifficultOrIneffective : Bool) (grossRevenueBasisPoints : Nat) :
    Bool :=
  nonCooperativeActivity && standaloneEnterprise && authorityConsidersApplicationDifficultOrIneffective &&
    grossRevenueBasisPoints >= 200

def instructionSufficient565 (addressedToCooperativeOrSecurityFund written specificToAddressee
    priorNotice opportunityToSubmitObservations : Bool) : Bool :=
  addressedToCooperativeOrSecurityFund && written && specificToAddressee &&
    priorNotice && opportunityToSubmitObservations

end QuebecLaw.FinancialCooperatives.WindingUpAndSupervisoryPowers
