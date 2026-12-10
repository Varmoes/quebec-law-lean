namespace QuebecLaw.MunicipalElections.Provisions481To520

/-- E-2.2, s. 399.1. -/
def ReservePartyName399_1
    (writtenApplicationByLeader beforeAuthorizationApplication specifiesMunicipalityAndCouncil : Prop) (months : Nat) : Prop :=
  writtenApplicationByLeader ∧
    beforeAuthorizationApplication ∧ specifiesMunicipalityAndCouncil ∧ months ≤ 6

/-- E-2.2, s. 399.2. -/
def MinimumPartyMembership399_2 (qualifiedCardholdingMembers minimumUnder397 : Nat) : Prop :=
  minimumUnder397 ≤ qualifiedCardholdingMembers

/-- E-2.2, s. 399.3. -/
def AnnualMembershipList399_3
    (sentByApril1 listsNamesAndAddressesOfQualifyingMembers : Prop) (listedMembers minimumUnder397 : Nat) : Prop :=
  sentByApril1 ∧ listsNamesAndAddressesOfQualifyingMembers ∧ minimumUnder397 ≤ listedMembers

/-- E-2.2, s. 400. -/
def IndependentAuthorization400
    (independentCandidate appliedInWriting furnishesRequiredApplicationInformation : Prop) : Prop :=
  independentCandidate ∧ appliedInWriting ∧ furnishesRequiredApplicationInformation

/-- E-2.2, s. 400.1. -/
def AdvanceIndependentApplication400_1
    (eligibleElectorUndertakesIndependentCandidacy applicableStartingDateReached suppliesSection400Information hasRequiredElectoralSupport : Prop) : Prop :=
  eligibleElectorUndertakesIndependentCandidacy ∧
    applicableStartingDateReached ∧ suppliesSection400Information ∧ hasRequiredElectoralSupport

/-- E-2.2, s. 401. -/
def IndependentContributionCollection401
    (officialRepresentative validAuthorization restrictedPeriod solelyPaysQualifyingAuthorizationPeriodDebt : Prop) : Prop :=
  officialRepresentative ∧
    validAuthorization ∧ (restrictedPeriod → solelyPaysQualifyingAuthorizationPeriodDebt)

/-- E-2.2, s. 402. -/
def OrdinaryIndependentExpiry402 (electionYear : Nat) : Nat :=
  10000 * (electionYear + 2) + 1231

/-- E-2.2, s. 403. -/
def VoluntaryIndependentWithdrawal403
    (candidateAppliesInWriting allAuthorizationPeriodDebtsPaid : Prop) : Prop :=
  candidateAppliesInWriting ∧ allAuthorizationPeriodDebtsPaid

/-- E-2.2, s. 404. -/
def MandatoryPartyWithdrawal404 (authorizedParty failsMinimumMembership399_2 : Prop) : Prop :=
  authorizedParty ∧ failsMinimumMembership399_2

/-- E-2.2, s. 405. -/
def MandatoryNameChangeWithdrawal405
    (partyChangesName newNameIncludesIndependent newNameLikelyMisleading electionPeriod : Prop) : Prop :=
  partyChangesName ∧ (newNameIncludesIndependent ∨ newNameLikelyMisleading ∨ electionPeriod)

/-- E-2.2, s. 407. -/
def MandatoryCandidateWithdrawal407
    (independentCandidateDies independentCandidateJoinsParty prospectiveIndependentMissesNominationDeadline : Prop) : Prop :=
  independentCandidateDies ∨ independentCandidateJoinsParty ∨ prospectiveIndependentMissesNominationDeadline

/-- E-2.2, s. 408. -/
def PartyAssetsRemittance408
    (partyAuthorizationWithdrawn assetsRemittedToChiefElectoralOfficer : Prop) (daysFromNotice : Nat) : Prop :=
  partyAuthorizationWithdrawn ∧ assetsRemittedToChiefElectoralOfficer ∧ daysFromNotice ≤ 10

/-- E-2.2, s. 409. -/
def InsolventPartyProration409 (liabilities assets creditorClaim creditorPayment : Nat) : Prop :=
  assets < liabilities ∧
    creditorClaim ≤ liabilities ∧ creditorPayment * liabilities = assets * creditorClaim

/-- E-2.2, s. 410. -/
def PartyBalanceDestination410 (debtsPaid andRemainderRemittedForMunicipalGeneralFund : Prop) : Prop :=
  debtsPaid ∧ andRemainderRemittedForMunicipalGeneralFund

/-- E-2.2, s. 411. -/
def LiquidationAccount411 (forPartyLiquidation institutionHasQuebecOffice : Prop) : Prop :=
  forPartyLiquidation ∧ institutionHasQuebecOffice

/-- E-2.2, s. 412. -/
def TransitionRuleChange412
    (partyAuthorizationWithdrawnDuringElectionPeriod changeEnsuresTransitionToAuthorizedIndependents : Prop) : Prop :=
  partyAuthorizationWithdrawnDuringElectionPeriod ∧
    changeEnsuresTransitionToAuthorizedIndependents

/-- E-2.2, s. 413. -/
def VoluntaryCandidateRemittance413
    (authorizationWithdrawnAtCandidateRequest remainingCandidateAssetsRemittedToChiefElectoralOfficer : Prop) (daysFromNotice : Nat) : Prop :=
  authorizationWithdrawnAtCandidateRequest ∧
    remainingCandidateAssetsRemittedToChiefElectoralOfficer ∧ daysFromNotice ≤ 10

/-- E-2.2, s. 414. -/
def PartyMergerRequiresAuthorization414 (mergerOfAuthorizedParties : Prop) : Prop :=
  mergerOfAuthorizedParties

/-- E-2.2, s. 415. -/
def MergerApplication415
    (jointWrittenApplicationByLeaders containsPrescribedInformation balanceSheetsAtApplicationDateAttached : Prop) : Prop :=
  jointWrittenApplicationByLeaders ∧
    containsPrescribedInformation ∧ balanceSheetsAtApplicationDateAttached

/-- E-2.2, s. 416. -/
def MergerFinancialRecords416
    (requestedByChiefElectoralOfficer relevantBookAccountOrDocument : Prop) : Prop :=
  requestedByChiefElectoralOfficer ∧ relevantBookAccountOrDocument

/-- E-2.2, s. 417. -/
def MergerAuthorization417
    (compliesWithMergerSubdivision nameContainsIndependent likelyMisleading : Prop) : Prop :=
  compliesWithMergerSubdivision ∧ ¬ nameContainsIndependent ∧ ¬ likelyMisleading

/-- E-2.2, s. 418. -/
def OrdinaryMergerEffectiveDate418
    (authorizationDate : Nat) (laterApplicationDate : Option Nat) : Nat :=
  max authorizationDate (laterApplicationDate.getD authorizationDate)

/-- E-2.2, s. 419. -/
def PredecessorFinancialReport419
    (reportForApplyingParty coversPrescribedPeriod auditorReportAttachedIfRequested : Prop) (daysAfterMerger : Nat) : Prop :=
  reportForApplyingParty ∧
    coversPrescribedPeriod ∧ auditorReportAttachedIfRequested ∧ daysAfterMerger ≤ 60

/-- E-2.2, s. 420. -/
def SuccessorFinancialReport420
    (filedByApril1OfFollowingYear reportsPostMergerFiscalPeriod openingBalanceSheetAttached : Prop) : Prop :=
  filedByApril1OfFollowingYear ∧ reportsPostMergerFiscalPeriod ∧ openingBalanceSheetAttached

/-- E-2.2, s. 421. -/
def VerifyApplicationInformation421
    (measureChiefElectoralOfficerConsidersExpedient toVerifySupportingInformation : Prop) : Prop :=
  measureChiefElectoralOfficerConsidersExpedient ∧ toVerifySupportingInformation

/-- E-2.2, s. 422. -/
def OpportunityToBeHeardRequired422
    (intendsToRefuseOrWithdraw mandatoryWithdrawal partyRequestedWithResolution candidateRequested : Prop) : Prop :=
  intendsToRefuseOrWithdraw ∧
    ¬ mandatoryWithdrawal ∧ ¬ partyRequestedWithResolution ∧ ¬ candidateRequested

/-- E-2.2, s. 423. -/
def AuthorizationWebNotice423 (grantWithdrawalReplacementOrNameChange : Prop) : Prop :=
  grantWithdrawalReplacementOrNameChange

/-- E-2.2, s. 424. -/
def AuthorizationRegister424
    (registerForEachMunicipality prescribedInformationAboutAuthorizedPartiesAndIndependents : Prop) : Prop :=
  registerForEachMunicipality ∧ prescribedInformationAboutAuthorizedPartiesAndIndependents

/-- E-2.2, s. 425. -/
def RegisterUpdate425
    (authorizedPartyOrIndependent writtenUpdateByAuthorizedActor : Prop) (daysAfterChange : Nat) : Prop :=
  authorizedPartyOrIndependent ∧ writtenUpdateByAuthorizedActor ∧ daysAfterChange ≤ 30

/-- E-2.2, s. 426. -/
def TreasurerNotified426 (municipalRegisterInformationChanged : Prop) : Prop :=
  municipalRegisterInformationChanged

/-- E-2.2, s. 427. -/
def BelowValueContributionCents427
    (politicalGoodsOrServicesForPartyOrCandidate : Bool) (assessedValueCents chargedCents : Nat) : Nat :=
  if politicalGoodsOrServicesForPartyOrCandidate then assessedValueCents - chargedCents else 0

/-- E-2.2, s. 428. -/
def VolunteerNotContribution428
    (personallyAndVoluntarilyPerformed noCompensationOrConsideration : Prop) : Prop :=
  personallyAndVoluntarilyPerformed ∧ noCompensationOrConsideration

/-- E-2.2, s. 429. -/
def MayContribute429
    (municipalElector recipientAuthorizationValidForMunicipality undividedCoownerOrCooccupant designatedByPowerOfAttorney : Prop) : Prop :=
  municipalElector ∧
    recipientAuthorizationValidForMunicipality ∧ (undividedCoownerOrCooccupant → designatedByPowerOfAttorney)

/-- E-2.2, s. 430. -/
def ContributionPersonalAndVoluntary430
    (madePersonally fromOwnProperty voluntary withoutCompensationOrConsideration notReimbursed : Prop) : Prop :=
  madePersonally ∧
    fromOwnProperty ∧ voluntary ∧ withoutCompensationOrConsideration ∧ notReimbursed

/-- E-2.2, s. 431. -/
def OrdinaryContributionCap431
    (subjectToOrdinaryCap : Prop) (cumulativeCentsPerElectorRecipientAndFiscalYear : Nat) : Prop :=
  subjectToOrdinaryCap ∧ cumulativeCentsPerElectorRecipientAndFiscalYear ≤ 10000

/-- E-2.2, s. 432. -/
def SolicitationAuthority432
    (underOfficialRepresentativeResponsibility writtenDesignationFromOfficialRepresentative : Prop) : Prop :=
  underOfficialRepresentativeResponsibility ∨ writtenDesignationFromOfficialRepresentative

/-- E-2.2, s. 433. -/
def ContributionRecipient433
    (intendedAuthorizedRecipient officialRepresentative writtenDesignee : Prop) : Prop :=
  intendedAuthorizedRecipient ∧ (officialRepresentative ∨ writtenDesignee)

/-- E-2.2, s. 434. -/
def ContributionReceipt434
    (receiptIssued prescribedDuplicateAndContributionRemitted requiredIdentityAddressAmountAndSignedDeclaration : Prop) : Prop :=
  receiptIssued ∧
    prescribedDuplicateAndContributionRemitted ∧ requiredIdentityAddressAmountAndSignedDeclaration

end QuebecLaw.MunicipalElections.Provisions481To520
