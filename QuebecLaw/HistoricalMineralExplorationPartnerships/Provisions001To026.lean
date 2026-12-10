namespace QuebecLaw.HistoricalMineralExplorationPartnerships.Provisions001To026

/-- S-26 s. 1. Extended oath-officer definition. -/
def historicalPartnershipOathOfficerRecognized (justiceOfPeace superiorCourtCommissioner
    otherPersonWithOathTakingPowers : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (justiceOfPeace ∨ superiorCourtCommissioner ∨
    otherPersonWithOathTakingPowers)

/-- S-26 s. 2. Capital, minimum founders and subscriptions, execution and filing. -/
def historicalMineralPartnershipDeclarationCore (founders authorizedCapital totalSubscribedAndPaid :
    Nat) (form1ExecutedInTriplicate beforeQualifiedOathOfficer paidInCash originalRetained
    requiredCopiesMailedAndCourtEntry : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (3 ≤ founders ∧ authorizedCapital = 10000 ∧ 1000 ≤
    totalSubscribedAndPaid ∧ form1ExecutedInTriplicate ∧ beforeQualifiedOathOfficer ∧ paidInCash ∧
    originalRetained ∧ requiredCopiesMailedAndCourtEntry)

/-- S-26 s. 3. Formation depends on completion of prior formalities. -/
def historicalMineralPartnershipFormationRecognized (section2FormalitiesObserved : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (section2FormalitiesObserved)

/-- S-26 s. 4. Later subscription, acceptance and full payment. -/
def historicalMineralPartnershipSubscriptionCreatesMembership (subscribedInWritingInForm2
    executiveCommitteeAccepted sharesFullyPaid : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (subscribedInWritingInForm2 ∧ executiveCommitteeAccepted ∧
    sharesFullyPaid)

/-- S-26 s. 5. Statutory naming elements. -/
def historicalMineralPartnershipNameCore (containsRequiredPartnershipWords
    containsCombinedSurnamesOfTwoShareholders endsWithNoPersonalLiabilityWords : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (containsRequiredPartnershipWords ∧
    containsCombinedSurnamesOfTwoShareholders ∧ endsWithNoPersonalLiabilityWords)

/-- S-26 s. 6. Par and issue price and no installments or successive calls. -/
def historicalMineralPartnershipShareIssueComplies (parDollars issueDollars : Nat)
    (installmentsOrSuccessiveCalls : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (parDollars = 10 ∧ issueDollars = parDollars ∧ ¬
    installmentsOrSuccessiveCalls)

/-- S-26 s. 7. Receipt form and signatures. -/
def historicalMineralPartnershipReceiptValid (substantiallyForm3 chairmanSigned
    otherCommitteeMemberCountersigned : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (substantiallyForm3 ∧ chairmanSigned ∧
    otherCommitteeMemberCountersigned)

/-- S-26 s. 8. Ordinary transfer execution and registration. -/
def historicalMineralPartnershipVoluntaryTransferCore (saleUnderExecutionOrJudgment duplicateForm4
    bothPartiesSignedBeforeJusticeOfPeace attestationSigned registeredInBooks : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (¬ saleUnderExecutionOrJudgment ∧ duplicateForm4 ∧
    bothPartiesSignedBeforeJusticeOfPeace ∧ attestationSigned ∧ registeredInBooks)

/-- S-26 s. 9. Excluded holders. -/
def historicalMineralPartnershipShareholdingBarApplies (corporation firm partnership association : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (corporation ∨ firm ∨ partnership ∨ association)

/-- S-26 s. 10. Cash rule and later in-kind exception. -/
def historicalMineralPartnershipSharePaymentComplies (paidCash foundingSubscription
    writtenAgreementForInKindOrServices trueValueDocumented swornSupportBeforeOathOfficer
    markedAndRetainedInRecords : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (paidCash ∨ (¬ foundingSubscription ∧
    writtenAgreementForInKindOrServices ∧ trueValueDocumented ∧ swornSupportBeforeOathOfficer ∧
    markedAndRetainedInRecords))

/-- S-26 s. 11. Cap for shareholder-as-such. -/
def historicalMineralPartnershipShareholderLiabilityWithinCap (liability unpaidOnShareholdersOwnShares :
    Nat) (liableOnlyAsShareholder : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (liableOnlyAsShareholder ∧ liability ≤
    unpaidOnShareholdersOwnShares)

/-- S-26 s. 12. Ban on subscription commissions. -/
def historicalMineralPartnershipSubscriptionCommissionProhibited (paidByPartnership
    commissionForSubscriptionOrProcurement : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (paidByPartnership ∧ commissionForSubscriptionOrProcurement)

/-- S-26 s. 13. Registered home office location. -/
def historicalMineralPartnershipHeadOfficeComplies (withinQuebec atPlaceStatedInForm1Declaration : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (withinQuebec ∧ atPlaceStatedInForm1Declaration)

/-- S-26 s. 14. Committee size and chair. -/
def historicalMineralPartnershipCommitteeCore (numberOfShareholdersOnCommittee : Nat)
    (chairChosenFromAmongCommitteeMembers : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (numberOfShareholdersOnCommittee = 3 ∧
    chairChosenFromAmongCommitteeMembers)

/-- S-26 s. 15. Majority approval for disposition. -/
def historicalMineralPartnershipAlienationApprovalCore (majorityOfOutstandingShares
    votedAtMeetingCalledForPurpose signedWritingAfterNoticeToAllShareholders : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (majorityOfOutstandingShares ∧ (votedAtMeetingCalledForPurpose ∨
    signedWritingAfterNoticeToAllShareholders))

/-- S-26 s. 16. Right to inspect and take extracts. -/
def historicalMineralPartnershipShareholderInspectionRight (shareholder ordinaryBusinessHours : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (shareholder ∧ ordinaryBusinessHours)

/-- S-26 s. 17. Banking and two-signature cheque gate. -/
def historicalMineralPartnershipBankingCore (fundsDepositedInPartnershipNameAtQuebecCharteredBank
    paymentsByChequeOnThatBank signedByTwoCommitteeMembers : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (fundsDepositedInPartnershipNameAtQuebecCharteredBank ∧
    paymentsByChequeOnThatBank ∧ signedByTwoCommitteeMembers)

/-- S-26 s. 18. Exclusive purpose and lending and borrowing prohibitions. -/
def historicalMineralPartnershipUseComplies (usedOnlyForMineralProspectingAndExploration borrowedMoney
    lentMoney : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (usedOnlyForMineralProspectingAndExploration ∧ ¬ borrowedMoney ∧ ¬
    lentMoney)

/-- S-26 s. 19. Two-shareholder and quarter-of-shares quorum. -/
def historicalMineralPartnershipMeetingQuorumCore (presentShareholders representedShares
    outstandingShares : Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (2 ≤ presentShareholders ∧ 0 < outstandingShares ∧ 4 *
    representedShares ≥ outstandingShares)

/-- S-26 s. 20. Proxy appointment and qualification. -/
def historicalMineralPartnershipProxyAppointmentCore (qualifyingProxy entitledToAttendAndVotePersonally
    writtenSignedForm5 qualifiedOfficerAttestation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (qualifyingProxy ∧ entitledToAttendAndVotePersonally ∧
    writtenSignedForm5 ∧ qualifiedOfficerAttestation)

/-- S-26 s. 21. Thirty-day statement and certification gate. -/
def historicalMineralPartnershipAnnualStatementCore (daysAfterAnniversary : Nat) (requiredContents
    twoCommitteeMembersCertifiedUnderOath originalKept : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (daysAfterAnniversary ≤ 30 ∧ requiredContents ∧
    twoCommitteeMembersCertifiedUnderOath ∧ originalKept)

/-- S-26 s. 22. Delegated record custody and notice. -/
def historicalMineralPartnershipExternalRecordCustodyCore (committeeOrMajorityOfShares
    appointedByWrittenInstrument residentInHeadOfficeLocation
    specialRepresentativeOfAuthorizedTrustCompany certifiedCopyPromptlySentToInspector : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (committeeOrMajorityOfShares ∧ appointedByWrittenInstrument ∧
    residentInHeadOfficeLocation ∧ specialRepresentativeOfAuthorizedTrustCompany ∧
    certifiedCopyPromptlySentToInspector)

/-- S-26 s. 23. Excludes specified companies statutes. -/
def historicalMineralPartnershipCorporateStatuteExclusion (isCoveredPartnership
    isInformationActOrDeclarationAct : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (isCoveredPartnership ∧ isInformationActOrDeclarationAct)

/-- S-26 s. 24. Summary statutory fine. -/
def historicalMineralPartnershipSummaryFineInRange (fineDollars : Nat) (contravenedAct
    withoutLawfulExcuse : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (contravenedAct ∧ withoutLawfulExcuse ∧ 100 ≤ fineDollars ∧
    fineDollars ≤ 1000)

/-- S-26 s. 25. Absolute debt-payment prerequisite. -/
def historicalMineralPartnershipShareholderDistributionPermitted (allPartnershipDebtsPaid : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (allPartnershipDebtsPaid)

end QuebecLaw.HistoricalMineralExplorationPartnerships.Provisions001To026
