namespace QuebecLaw.FinancialCooperatives.MembershipAndGeneralMeetings

def membershipApplicationSufficient190 (boardResolutionNamesSignatory ratifiedBySpecialResolution
    specialMeeting annualMeetingNoticeStatesObject : Bool) : Bool :=
  boardResolutionNamesSignatory && ratifiedBySpecialResolution &&
    (specialMeeting || annualMeetingNoticeStatesObject)

def filingSufficient190 (certifiedCopyAndProofSentToAuthority : Bool)
    (daysFromRatification : Nat) : Bool :=
  certifiedCopyAndProofSentToAuthority && daysFromRatification <= 10

inductive FederationTransitionAction where
  | seekAdmissionElsewhere
  | seekConstitutionOfFederation
  | amalgamateWithOtherFederationsMember
  | windUp
  | seekExemptionFrom186

def transitionDeadlineSatisfied (elapsedDays : Nat) (extensionDeadline : Option Nat) : Bool :=
  elapsedDays <= extensionDeadline.getD 90

def withdrawalActionTimely191 (_ : FederationTransitionAction)
    (daysFromWithdrawalRatificationOrExpulsionDecision : Nat) (extensionDeadline : Option Nat) :
    Bool :=
  transitionDeadlineSatisfied daysFromWithdrawalRatificationOrExpulsionDecision extensionDeadline

def dissolutionActionTimely192 (_ : FederationTransitionAction)
    (daysFromRegisterDepositOfNotice : Nat) (extensionDeadline : Option Nat) : Bool :=
  transitionDeadlineSatisfied daysFromRegisterDepositOfNotice extensionDeadline

def federationMembershipContinues193 (anotherFederationUndertakesAdmission
    newFederationConstituted amendedArticlesObtained amalgamationIntoOtherFederationsMember
    dissolved exemptedByMinister : Bool) : Bool :=
  !(anotherFederationUndertakesAdmission ||
    (newFederationConstituted && amendedArticlesObtained) ||
    amalgamationIntoOtherFederationsMember || dissolved || exemptedByMinister)

def admissionAcceptanceAvailable194 (authorityConsidersPreviousObligationsFulfilled
    agreedTermsOfPerformanceWithPreviousFederation : Bool) : Bool :=
  authorityConsidersPreviousObligationsFulfilled || agreedTermsOfPerformanceWithPreviousFederation

def admissionConditions195 (founderUnder7 applicationMade qualifyingSharesSubscribedAndPaid
    undertakesBylawCompliance admittedByBoardOrAuthorizedPerson : Bool) : Bool :=
  qualifyingSharesSubscribedAndPaid && undertakesBylawCompliance &&
    (founderUnder7 || (applicationMade && admittedByBoardOrAuthorizedPerson))

def affiliateMembershipBar196 (creditUnionOrFederation sameNetworkAsTargetCreditUnion : Bool) :
    Bool :=
  creditUnionOrFederation && sameNetworkAsTargetCreditUnion

def auxiliaryOnly197 (groupOfPersons personOrPartnershipLacksCommonCharacteristic
    section200_1Exception : Bool) : Bool :=
  groupOfPersons || (personOrPartnershipLacksCommonCharacteristic && !section200_1Exception)

def auxiliaryBylawSufficient198 (atLeastOneAuxiliaryClass admissionConditions rightsAndObligations
    withdrawalSuspensionAndExpulsionConditions : Bool) : Bool :=
  atLeastOneAuxiliaryClass && admissionConditions && rightsAndObligations &&
    withdrawalSuspensionAndExpulsionConditions

def auxiliaryVotingOrOfficeAvailable199 : Bool := false

def formerMemberAdmissionAvailable200_1 (naturalPersonFormerMember ceasedCommonCharacteristic
    timelyReapplication compliesWithFederationStandards boardActs : Bool) : Bool :=
  naturalPersonFormerMember && ceasedCommonCharacteristic && timelyReapplication &&
    compliesWithFederationStandards && boardActs

def commonCharacteristicLimitSatisfied200_1 (membersWithoutCharacteristic totalMembers : Nat)
    (federationMaximum : Option Nat) : Bool :=
  membersWithoutCharacteristic <= totalMembers &&
    match federationMaximum with
    | some limit => membersWithoutCharacteristic <= limit
    | none => membersWithoutCharacteristic * 100 <= totalMembers * 3

def rightsAndObligationsMaintained201 (lostCommonCharacteristicBecauseOfAmalgamationOrArticlesChange :
    Bool) : Bool :=
  lostCommonCharacteristicBecauseOfAmalgamationOrArticlesChange

def auxiliaryOnly202 (minorOrPersonLackingContractualCapacity : Bool) : Bool :=
  minorOrPersonLackingContractualCapacity

def qualifyingShareSubscriptionWithoutAuthorization202 (minorOrPersonLackingContractualCapacity
    qualifyingCreditUnionShare : Bool) : Bool :=
  minorOrPersonLackingContractualCapacity && qualifyingCreditUnionShare

def mayRequestWithdrawal203 (owesNoDebts requestedShareRepaymentAndDepositWithdrawal : Bool) :
    Bool :=
  owesNoDebts && requestedShareRepaymentAndDepositWithdrawal

def withdrawalEffective203 (qualifyingSharesAndDepositsFullyRepaid : Bool) : Bool :=
  qualifyingSharesAndDepositsFullyRepaid

structure DisciplineFacts204 where
  boardAction : Bool
  writtenGroundsGiven : Bool
  opportunityForObservations : Bool
  violatesBylaws : Bool
  failsUndertakings : Bool
  insufficientFundsChequeOccasions : Nat
  savingsAccountRemainsOverdrawnDespiteNotice : Bool
  federationClassifiesActivityAsUnacceptableFinancialRisk : Bool

def disciplineAvailable204 (f : DisciplineFacts204) : Bool :=
  f.boardAction && f.writtenGroundsGiven && f.opportunityForObservations &&
    (f.violatesBylaws || f.failsUndertakings || f.insufficientFundsChequeOccasions >= 2 ||
      f.savingsAccountRemainsOverdrawnDespiteNotice ||
      f.federationClassifiesActivityAsUnacceptableFinancialRisk)

def disciplineDocumentationSufficient205 (minutesRecordJustifyingFacts noticeToMemberWithReasons
    meansAllowsProofOfReceipt : Bool) (daysFromDecision : Nat) : Bool :=
  minutesRecordJustifyingFacts && noticeToMemberWithReasons &&
    meansAllowsProofOfReceipt && daysFromDecision <= 15

def suspensionWithinLimit206 (months : Nat) : Bool :=
  months <= 6

def disciplineEffective207 (boardPassedResolution : Bool) : Bool :=
  boardPassedResolution

def meetingOrOfficeRightsRestricted208 (memberCurrentlySuspended : Bool) : Bool :=
  memberCurrentlySuspended

def belongsToGeneralMeeting209 (member auxiliary : Bool) : Bool :=
  member && !auxiliary

def representativeAllowed210 (memberIsNaturalPerson representativeIsNaturalPerson : Bool)
    (membersRepresented : Nat) : Bool :=
  !memberIsNaturalPerson && representativeIsNaturalPerson && membersRepresented == 1

def distributedMeetingConditions211 (creditUnionDesignatedCircumstances
    meansAllowsInstantCommunication : Bool) : Bool :=
  creditUnionDesignatedCircumstances && meansAllowsInstantCommunication

def ordinaryNoticeTiming212 (daysBeforeMeeting : Nat) : Bool :=
  10 <= daysBeforeMeeting && daysBeforeMeeting <= 45

def noticeContentSufficient212 (statesPlaceDateTimeAndBusiness draftSpecialResolutionOnAgenda
    copyOrSummaryEnclosed : Bool) : Bool :=
  statesPlaceDateTimeAndBusiness && (!draftSpecialResolutionOnAgenda || copyOrSummaryEnclosed)

def noticeWaived213 (expressWaiver attended attendedExpresslyToObjectForDefectiveNotice :
    Bool) : Bool :=
  expressWaiver || (attended && !attendedExpresslyToObjectForDefectiveNotice)

def quorumSufficient214 (nonAuxiliaryPresent : Nat) (bylawQuorum : Option Nat)
    (reconvenedAfterQuorumFailure sameMattersAsFirstNotice : Bool) : Bool :=
  match bylawQuorum with
  | none => nonAuxiliaryPresent > 0
  | some minimum => nonAuxiliaryPresent >= minimum ||
      (nonAuxiliaryPresent > 0 && reconvenedAfterQuorumFailure && sameMattersAsFirstNotice)

def maximumVotesPerMember215 : Nat := 1

def membershipDurationAllowsVote216 (elapsedDays : Nat) : Bool :=
  elapsedDays >= 90

def ordinaryDecisionPassed216_1 (yesVotes votesCast : Nat)
    (castingVoteAllowed chairCastsInFavour : Bool) : Bool :=
  votesCast > 0 && yesVotes <= votesCast &&
    (yesVotes * 2 > votesCast ||
      (yesVotes * 2 == votesCast && castingVoteAllowed && chairCastsInFavour))

def specialDecisionPassed216_1 (yesVotes votesCast : Nat) : Bool :=
  votesCast > 0 && yesVotes <= votesCast && yesVotes * 3 >= votesCast * 2

inductive ResolutionKind216_2 where
  | ordinary
  | special
  deriving DecidableEq

def resolutionKind216_2 (requiresTwoThirds : Bool) : ResolutionKind216_2 :=
  if requiresTwoThirds then .special else .ordinary

end QuebecLaw.FinancialCooperatives.MembershipAndGeneralMeetings
