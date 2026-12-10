import Std

namespace QuebecLaw.FinancialCooperatives.SecurityFundGovernance

/-- Section 493. -/
def headOfficeComplies (situatedInQuebec : Prop) : Prop := situatedInQuebec

/-- Section 494. -/
def governmentMustRefuseConstitutionForName (conformsToSection490
    conformsToEachOfSection17Paragraphs1To6 : Prop) : Prop :=
  ¬ conformsToSection490 ∨ ¬ conformsToEachOfSection17Paragraphs1To6

/-- Section 495. -/
def constitutionNoticeComplies (sentByGovernmentToAuthority sentToEnterpriseRegistrar
    depositedInEnterpriseRegister : Prop) : Prop :=
  sentByGovernmentToAuthority ∧ sentToEnterpriseRegistrar ∧ depositedInEnterpriseRegister

/-- Section 496. -/
inductive FundLegalStatus where
  | legalPerson
  deriving DecidableEq

def fundLegalStatus : FundLegalStatus := .legalPerson

/-- Section 497. -/
def boardAdministrationComplies (directors : Nat) (appointedByFederationBoard
    section387InspectionHeadAttendsAsObserver : Prop) : Prop :=
  directors = 7 ∧ appointedByFederationBoard ∧ section387InspectionHeadAttendsAsObserver

/-- Section 497.1. -/
def fundBylawsComply (adoptedByFundBoard : Prop) : Prop := adoptedByFundBoard

/-- Section 498. Compute the three-month window under the governing calendar. -/
def inauguralOfficerElectionsComply (withinThreeMonthsAfterSection495Publication
    presidentAndVicePresidentElectedFromBoard allAdditionalBylawOfficersElected : Prop) : Prop :=
  withinThreeMonthsAfterSection495Publication ∧ presidentAndVicePresidentElectedFromBoard ∧
    allAdditionalBylawOfficersElected

/-- Section 499. -/
def committeeMayExerciseBoardPower (committeeOfBoard boardDelegatedPower : Prop) : Prop :=
  committeeOfBoard ∧ boardDelegatedPower

/-- Section 500. Both consecutive and nonconsecutive reappointments count. -/
def directorTermYears : Nat := 3

def mayReappointDirector (priorReappointments : Nat) : Prop := priorReappointments < 2

/-- Section 501. -/
def directorRemainsInOfficeAfterExpiry (termExpired reappointedOrReplacedByFederation : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplacedByFederation

/-- Section 502. -/
def midtermVacancyFilledProperly (vacancyDuringTerm federationFills forRemainderOfTerm : Prop) : Prop :=
  vacancyDuringTerm ∧ federationFills ∧ forRemainderOfTerm

/-- Section 503. -/
def remunerationAndAllowancesMayBeDeterminedBy (isFundBoard : Prop) : Prop := isFundBoard

/-- Section 504. -/
def boardHasQuorum (totalMembers membersPresent : Nat) : Prop :=
  totalMembers < 2 * membersPresent

def boardDecisionHasMajority (votesCast votesInFavour : Nat) : Prop :=
  votesCast < 2 * votesInFavour

/-- Section 505. The effective date is the deposit date after Authority approval. -/
def changeResolutionEffectiveDate (boardResolved authorityApproved : Bool)
    (noticeDepositDate : Option Nat) : Option Nat :=
  if boardResolved && authorityApproved then noticeDepositDate else none

/-- Section 506. -/
def presidentExecutionDutyComplies (seesToExecutingBoardDecisions : Prop) : Prop :=
  seesToExecutingBoardDecisions

def vicePresidentMustReplace (presidentAbsent presidentUnableToAct : Prop) : Prop :=
  presidentAbsent ∨ presidentUnableToAct

/-- Section 507. -/
def firstBoardMeetingProperlyCalled (calledByFederationPresident : Prop) : Prop :=
  calledByFederationPresident

/-- Section 508. -/
def directorConflictDutiesCompliedWith (directOrIndirectInterest fundHasOrIntendsBusinessRelationship
    interestDisclosed abstainedOnRelatedMatters : Prop) : Prop :=
  (directOrIndirectInterest ∧ fundHasOrIntendsBusinessRelationship) →
    interestDisclosed ∧ abstainedOnRelatedMatters

/-- Section 509. -/
def recordAuthentic (minutesApprovedByFund copyOrExtractEmanatesFromFundOrFormsPartOfRecords
    certifiedByPresidentVicePresidentOrAuthorizedPerson : Prop) : Prop :=
  minutesApprovedByFund ∨
    (copyOrExtractEmanatesFromFundOrFormsPartOfRecords ∧ certifiedByPresidentVicePresidentOrAuthorizedPerson)

/-- Section 510. -/
inductive SecurityFundPower where
  | loansAndGrants | guaranteeCommitments | guaranteeAdvanceOrLoanRepayment
  | manageUnderFixedPeriodAgreement | acquireAssets | actAsLiquidatorOrSequestrator
  | actAsProvisionalAdministrator | replaceFederationGuaranteeUnderSection187
  | sellSection481Paragraph2Securities

def fundPowerRequirementsMet (power : SecurityFundPower)
    (inPursuitOfMission concernsMemberCreditUnion compliesWithSection187 : Prop) : Prop :=
  inPursuitOfMission ∧
    match power with
    | .replaceFederationGuaranteeUnderSection187 => compliesWithSection187
    | _ => concernsMemberCreditUnion

/-- Section 511. -/
def mayRequireCorrectiveMeasures (loanOrGrantToMemberCreditUnion correctsManagementPractices :
    Prop) : Prop :=
  loanOrGrantToMemberCreditUnion ∧ correctsManagementPractices

/-- Section 512. -/
def annualAssessmentPermitted (leviedOnMemberCreditUnion appliesToFundsFiscalYear : Prop) : Prop :=
  leviedOnMemberCreditUnion ∧ appliesToFundsFiscalYear

/-- Section 513. -/
def specialAssessmentPermitted (fundFindsUnsoundOrImprudentManagement federationSoInformedFund
    fiscalYearsDeterminedByFund : Prop) : Prop :=
  (fundFindsUnsoundOrImprudentManagement ∨ federationSoInformedFund) ∧ fiscalYearsDeterminedByFund

/-- Section 514. -/
def assessmentReportComplies (requiredReportSubmitted prescribedFormContentAndTimeRespected : Prop) :
    Prop :=
  requiredReportSubmitted ∧ prescribedFormContentAndTimeRespected

/-- Section 515. -/
def federationMayCollectAssessment (authorizedByAgreementWithFund : Prop) : Prop :=
  authorizedByAgreementWithFund

/-- Section 516. -/
def fundAdvertisementPermitted (casePrescribed mannerPrescribed formPrescribed : Prop) : Prop :=
  casePrescribed ∧ mannerPrescribed ∧ formPrescribed

/-- Section 517. -/
def fundInvestmentComplies (authorizedByPolicy policyEstablishedByBoard policyApprovedByAuthority :
    Prop) : Prop :=
  authorizedByPolicy ∧ policyEstablishedByBoard ∧ policyApprovedByAuthority

/-- Section 518. -/
def requiredIssuingCorporationHoldingsComply (acquiredAndHoldsSection475SecuritiesForSection482 :
    Prop) : Prop :=
  acquiredAndHoldsSection475SecuritiesForSection482

/-- Section 519. -/
def mayAcquireSecuringImmovable (immovableSecuresAmountOwedToFund acquiringToObtainPayment : Prop) :
    Prop :=
  immovableSecuresAmountOwedToFund ∧ acquiringToObtainPayment

def disposalRequirementComplies (disposedWithinSevenYears
    authorityGrantedExtensionAndComplies : Prop) : Prop :=
  disposedWithinSevenYears ∨ authorityGrantedExtensionAndComplies

/-- Section 520. -/
def headOfficeRecordsComply (keptAndPreservedAtHeadOffice directorRegisterContainsNamesAndAddresses
    booksContainBylawsResolutionsAndBoardAndCommitteeMinutes : Prop) : Prop :=
  keptAndPreservedAtHeadOffice ∧ directorRegisterContainsNamesAndAddresses ∧
    booksContainBylawsResolutionsAndBoardAndCommitteeMinutes

/-- Section 521. -/
def fundAccountingComplies (generallyAcceptedAccountingPrinciplesFollowed
    section510Paragraph9SeparateRegisterAndAccounts : Prop) : Prop :=
  generallyAcceptedAccountingPrinciplesFollowed ∧ section510Paragraph9SeparateRegisterAndAccounts

end QuebecLaw.FinancialCooperatives.SecurityFundGovernance
