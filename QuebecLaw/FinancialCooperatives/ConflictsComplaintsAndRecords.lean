namespace QuebecLaw.FinancialCooperatives.ConflictsComplaintsAndRecords

def conflictDisclosureRequired (officerOrManager conflict : Prop) : Prop :=
  officerOrManager ∧ conflict

def chiefManagerEmploymentConflict (chiefManagerParticipatesInDeliberationsOrDecisions
    concernsOwnEmploymentConditions : Prop) : Prop :=
  chiefManagerParticipatesInDeliberationsOrDecisions ∧ concernsOwnEmploymentConditions

def conflictDisclosureCompliant (officerSitsOnBoard disclosedAtMeeting recordedInMinutes
    promptlyDisclosedInWritingToBoard : Prop) : Prop :=
  (officerSitsOnBoard ∧ disclosedAtMeeting ∧ recordedInMinutes) ∨
    (promptlyDisclosedInWritingToBoard ∧ (disclosedAtMeeting → recordedInMinutes))

def officerRecusalCompliant (disclosed abstainedFromVoting avoidedInfluence
    withdrewDuringDiscussionAndVote : Prop) : Prop :=
  disclosed ∧ abstainedFromVoting ∧ avoidedInfluence ∧ withdrewDuringDiscussionAndVote

def boardDisqualificationApplies (dismissedForSection118Or118_2
    withinFiveYearsFromDismissal coveredBoard : Prop) : Prop :=
  dismissedForSection118Or118_2 ∧ withinFiveYearsFromDismissal ∧ coveredBoard

def controlledGroupInstructionsCompliant (writtenInstructionsToControlledGroups
    aimedAtEndingConflicts copySentToAuthority : Prop) (daysAfterAdoption : Nat) : Prop :=
  writtenInstructionsToControlledGroups ∧ aimedAtEndingConflicts ∧ copySentToAuthority ∧
    daysAfterAdoption ≤ 10

def instructionsBindingOnPerson (cooperativeIssuedStatutoryInstructions personIsAddressee :
    Prop) : Prop :=
  cooperativeIssuedStatutoryInstructions ∧ personIsAddressee

def armLengthDutyApplies (restrictedParty remunerationOrEmploymentMatter : Prop) : Prop :=
  restrictedParty ∧ ¬ remunerationOrEmploymentMatter

def restrictedPartyDealingCompliant (sameMannerAsArmLength atLeastAsAdvantageousForCooperative :
    Prop) : Prop :=
  sameMannerAsArmLength ∧ atLeastAsAdvantageousForCooperative

structure RestrictedPartyGrounds where
  cooperativeOfficerOrManager : Prop
  officerOrManagerOfFederationToWhichCreditUnionBelongs : Prop
  groupWithMajorityCooperativeOfficersOnItsBoard : Prop
  economicTieToCoveredOfficerOrManager : Prop
  designatedByAuthority : Prop

def restrictedParty (g : RestrictedPartyGrounds) (groupInSameFinancialGroup : Prop) : Prop :=
  ¬ groupInSameFinancialGroup ∧
    (g.cooperativeOfficerOrManager ∨ g.officerOrManagerOfFederationToWhichCreditUnionBelongs ∨
      g.groupWithMajorityCooperativeOfficersOnItsBoard ∨ g.economicTieToCoveredOfficerOrManager ∨
      g.designatedByAuthority)

def designationPermitted (authorityThinksLikelyPreferentialTreatmentDetrimental :
    Prop) : Prop := authorityThinksLikelyPreferentialTreatmentDetrimental

def designationReviewAvailable (requestByDesignatedPartyOrCooperative : Prop) : Prop :=
  requestByDesignatedPartyOrCooperative

def designationProcessCompliant (makingDesignationOrRefusingReview bothOfferedObservations
    bothNotifiedOfDecision : Prop) : Prop :=
  (makingDesignationOrRefusingReview → bothOfferedObservations) ∧ bothNotifiedOfDecision

def boardApprovalRequired (restrictedParty designatedSecurityAssetOrServiceContract
    minimalCooperativeObligations : Prop) : Prop :=
  restrictedParty ∧ designatedSecurityAssetOrServiceContract ∧ ¬ minimalCooperativeObligations

def approvalProcessCompliant (requiredOpinionObtainedBeforeBoardApproval boardApproved :
    Prop) : Prop :=
  requiredOpinionObtainedBeforeBoardApproval ∧ boardApproved

def restrictedCreditRuleApplies (coveredBorrower creditCardOrUsualLimit
    qualifiesForNoAuthorityException : Prop) : Prop :=
  coveredBorrower ∧ ¬ creditCardOrUsualLimit ∧ ¬ qualifiesForNoAuthorityException

def restrictedCreditAllowed (compliesWithEthicsRules compliesWithCreditStandards : Prop) :
    Prop :=
  compliesWithEthicsRules ∧ compliesWithCreditStandards

def complaintPolicyCompliant (definesRegistrableComplaint requiresIndividualRecord
    prescribesRecordMaintenance completeSummaryOnWebsite disseminatedToConcernedClientele :
    Prop) : Prop :=
  definesRegistrableComplaint ∧ requiresIndividualRecord ∧ prescribesRecordMaintenance ∧
    completeSummaryOnWebsite ∧ disseminatedToConcernedClientele

def registrationNoticeCompliant (registrationDateIncluded examinationRightExplained : Prop)
    (daysAfterRegistration : Nat) : Prop :=
  registrationDateIncluded ∧ examinationRightExplained ∧ daysAfterRegistration ≤ 10

inductive Examiner where
  | authority | federation

def examinerFor (memberCreditUnion : Bool) : Examiner :=
  if memberCreditUnion then .federation else .authority

def examinationRequestEligible (complaintRegistered dissatisfiedWithProcessingOrOutcome : Prop) :
    Prop :=
  complaintRegistered ∧ dissatisfiedWithProcessingOrOutcome

def cooperativeMustSendExaminationRecord (eligibleComplainantRequests : Prop) : Prop :=
  eligibleComplainantRequests

def authorityMustExamine (recordSentToAuthority : Prop) : Prop := recordSentToAuthority

def consensualResolutionPermitted (partiesConsentToConciliationOrMediation
    partiesConsentToExtension freeOfCharge : Prop) (daysAfterFirstSession : Nat) : Prop :=
  partiesConsentToConciliationOrMediation ∧ freeOfCharge ∧
    (daysAfterFirstSession ≤ 60 ∨ partiesConsentToExtension)

def sessionMaterialAdmissibleUnderThisSection (partiesAgreeOtherwise : Prop) : Prop :=
  partiesAgreeOtherwise

def neutralMayBeCompelledToDiscloseOrProduceUnderThisSection : Bool := false

def rightOfAccessToConciliationOrMediationRecord : Bool := false

def authorityRecordDisclosureAllowed (sendingCooperativeAuthorizes : Prop) : Prop :=
  sendingCooperativeAuthorizes

def complaintsReportCompliant (sentOnAuthorityDate coversPrescribedPeriod
    includesComplaintNumbersAndNature memberCreditUnion copySentToFederation : Prop) : Prop :=
  sentOnAuthorityDate ∧ coversPrescribedPeriod ∧ includesComplaintNumbersAndNature ∧
    (memberCreditUnion → copySentToFederation)

structure CooperativeBooks where
  keptAtHeadOffice : Prop
  articlesCertificatesBylawsAndAddressNotice : Prop
  meetingMinutesAndResolutions : Prop
  boardMembersDomicilesAndTermDates : Prop
  securitiesRegister : Prop
  serviceFeesList : Prop

def cooperativeBooksCompliant (b : CooperativeBooks) : Prop :=
  b.keptAtHeadOffice ∧ b.articlesCertificatesBylawsAndAddressNotice ∧
    b.meetingMinutesAndResolutions ∧ b.boardMembersDomicilesAndTermDates ∧
    b.securitiesRegister ∧ b.serviceFeesList

def memberMayExamine (isMember duringOfficeHours securitiesRegister : Prop) : Prop :=
  isMember ∧ duringOfficeHours ∧ ¬ securitiesRegister

def memberEntitledToFreeCopyOfArticlesAndBylaws (memberRequests : Prop) : Prop :=
  memberRequests

def securitiesRegisterCompliant (additionalSection49Details alphabeticalHolderNamesAndAddresses
    quantities issueAndApplicableTransferDetails outstandingAmounts
    applicableDebtInstrumentsAdaptedDetails : Prop) : Prop :=
  additionalSection49Details ∧ alphabeticalHolderNamesAndAddresses ∧ quantities ∧
    issueAndApplicableTransferDetails ∧ outstandingAmounts ∧ applicableDebtInstrumentsAdaptedDetails

def internalRecordsCompliant (keptAtHeadOffice boardAndOversightMinutes compliancePrograms
    authorityAndMinisterOrders statutoryWrittenInstructions applicableFederationAgreements :
    Prop) : Prop :=
  keptAtHeadOffice ∧ boardAndOversightMinutes ∧ compliancePrograms ∧ authorityAndMinisterOrders ∧
    statutoryWrittenInstructions ∧ applicableFederationAgreements

def internalRecordsAccess (officerOrAuditor otherwiseProvidedByLaw : Prop) : Prop :=
  officerOrAuditor ∨ otherwiseProvidedByLaw

def accountingRecordsCompliant (memberCreditUnion : Bool)
    (neededForFinancialReport financialStatementRecords dailyDepositorTransactionsAndBalances :
      Prop) : Prop :=
  if memberCreditUnion then neededForFinancialReport else
    financialStatementRecords ∧ dailyDepositorTransactionsAndBalances

end QuebecLaw.FinancialCooperatives.ConflictsComplaintsAndRecords
