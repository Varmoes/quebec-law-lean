namespace QuebecLaw.DepositProtection.DepositScopeAndControl

/-- Section 1. Supervision and control and Québec deposit protection plan objectives. -/
def statutoryPurpose
    (supervisionOrControlOfAuthorizedInstitutionActivities stabilityThroughDepositProtectionOnActualOrApprehendedInsolvency : Prop) : Prop :=
  supervisionOrControlOfAuthorizedInstitutionActivities ∨ stabilityThroughDepositProtectionOnActualOrApprehendedInsolvency

/-- Section 1.0.1. Defines deposit institution activities by public deposit solicitation and receipt. -/
def depositInstitutionActivities
    (solicitsAndReceivesDepositsOfMoneyFromPublic : Prop) : Prop :=
  solicitsAndReceivesDepositsOfMoneyFromPublic

/-- Section 1.1. Default territorial application, six active exclusion categories, and exceptional ministerial inclusion for up to two years. -/
def quebecDepositCovered
    (depositOfMoneyMadeInQuebec otherwiseExcluded ministerExceptionValid : Prop) : Prop :=
  (depositOfMoneyMadeInQuebec ∧ ¬ otherwiseExcluded) ∨ ministerExceptionValid

/-- Section 1.2. Deposit activity, credit, and activities reserved to an authorized institution or bank. -/
def financialInstitutionActivity
    (depositInstitutionActivity credit activityReservedToAuthorizedInstitutionOrBank : Prop) : Prop :=
  depositInstitutionActivity ∨ credit ∨ activityReservedToAuthorizedInstitutionOrBank

/-- Section 1.3. Five classes including registered dealer, adviser and investment fund manager legal persons. -/
def authorizedFinancialInstitution
    (authorizedInsurer financialServicesCooperative authorizedTrustCompany otherAuthorizedDepositInstitution qualifyingRegisteredLegalPerson : Prop) : Prop :=
  authorizedInsurer ∨ financialServicesCooperative ∨ authorizedTrustCompany ∨ otherAuthorizedDepositInstitution ∨ qualifyingRegisteredLegalPerson

/-- Section 1.4. Foreign corporation, board, director and share deeming rules. -/
def foreignLegalPersonDeemedCorporation
    (constitutedOutsideQuebec corporationLikeVoting notOneMemberOneVote : Prop) : Prop :=
  constitutedOutsideQuebec ∧ corporationLikeVoting ∧ notOneMemberOneVote

/-- Section 1.5. Strict majority voting or director selection; enumerates other group classes below, with no holder in one-member-one-vote groups. -/
def businessCorporationControl
    (votingRightsBasisPoints : Nat) (canChooseMajorityOfDirectors : Prop) : Prop :=
  5000 < votingRightsBasisPoints ∨ canChooseMajorityOfDirectors

/-- Section 1.6. Separate 10% thresholds for decision voting rights or equity shares. -/
def significantInterest
    (decisionVotesBasisPoints equityBasisPoints : Nat) : Prop :=
  1000 ≤ decisionVotesBasisPoints ∨ 1000 ≤ equityBasisPoints

/-- Section 1.7. Control attributed to participants in a concerted and ongoing exercise; additional significant decision interest rule below. -/
def concertedControlAttributed
    (groupCanHaveController participatesInConcertedOngoingExercise : Prop) : Prop :=
  groupCanHaveController ∧ participatesInConcertedOngoingExercise

/-- Section 1.8. Deeming for common-control participants, trustees and family members plus mutual-company federation extension. -/
def concertedExercisePresumed
    (commonControllerParticipantGroup trusteesOfSameTrust familyTies sameMutualCompanyFederationExtension : Prop) : Prop :=
  commonControllerParticipantGroup ∨ trusteesOfSameTrust ∨ familyTies ∨ sameMutualCompanyFederationExtension

/-- Section 1.9. Holder of control treated as controlling downstream group. -/
def indirectControlAttributed
    (personControlsFirstGroup firstGroupControlsSecond : Prop) : Prop :=
  personControlsFirstGroup ∧ firstGroupControlsSecond

/-- Section 1.10. Attributes group interest, acquisition rights and exercisable votes to controller. -/
def controllerInterestOrRightAttributed
    (controlsGroup groupHoldsSignificantInterestOrAcquisitionRightOrVotes : Prop) : Prop :=
  controlsGroup ∧ groupHoldsSignificantInterestOrAcquisitionRightOrVotes

/-- Section 1.11. Entitlement deemed underlying security except intermediary acting as such. -/
def securityEntitlementTreatedAsSecurity
    (securityEntitlement securitiesIntermediaryActingInCapacity : Prop) : Prop :=
  securityEntitlement ∧ ¬ securitiesIntermediaryActingInCapacity

/-- Section 1.12. Common-control affiliation, controller excluded if natural person, and financial group where one affiliate is authorized deposit institution. -/
def affiliateGroups
    (commonHolderOfControl : Prop) : Prop :=
  commonHolderOfControl

/-- Section 1.13. Economic ties enumerate statutory categories and Authority-prescribed additions. -/
def economicTies
    (familyTies significantHolderAndCorporation partnerAndPartnership partnersInSamePartnership legalPersonAndDirectorOrOfficer successionOrTrustInterestOrRole prescribedTies : Prop) : Prop :=
  familyTies ∨ significantHolderAndCorporation ∨ partnerAndPartnership ∨ partnersInSamePartnership ∨ legalPersonAndDirectorOrOfficer ∨ successionOrTrustInterestOrRole ∨ prescribedTies

/-- Section 1.14. Family ties only for spouse, own/spouse’s children and own/spouse’s parents. -/
def statutoryFamilyTies
    (spouse ownOrSpousesChild ownOrSpousesParent : Prop) : Prop :=
  spouse ∨ ownOrSpousesChild ∨ ownOrSpousesParent

/-- Section 1.15. Qualifying paid consideration for shares; general and limited partnership branches separately modeled. -/
def legalPersonContributedCapitalSource
    (shareCapitalConsideration capitalStockConsideration otherListedCooperativeOrMutualShareConsideration : Prop) : Prop :=
  shareCapitalConsideration ∨ capitalStockConsideration ∨ otherListedCooperativeOrMutualShareConsideration

/-- Section 1.16. Equivalent scheme determined by comparison with Title III protection. -/
def equivalentScheme
    (lawProvidesProtectionSimilarToTitleThree : Prop) : Prop :=
  lawProvidesProtectionSimilarToTitleThree

/-- Section 2. AMF must supervise and control deposit institution activities in Québec. -/
def authoritySupervisionRequired
    (depositInstitutionActivitiesCarriedOnInQuebec : Prop) : Prop :=
  depositInstitutionActivitiesCarriedOnInQuebec

/-- Section 1.1. Ordinary exceptions for particular deposits, funds, sums and instruments. -/
def ordinaryDepositExclusion (bankNotCDICMember termExceedsPrescribedTerm qualifyingSecuritiesIssueFunds
    regulationOverridesSecuritiesException insuranceOrAnnuitySum validPromissoryNoteException
    prescribedDepositException : Prop) : Prop :=
  bankNotCDICMember ∨ termExceedsPrescribedTerm ∨
    (qualifyingSecuritiesIssueFunds ∧ ¬ regulationOverridesSecuritiesException) ∨
    insuranceOrAnnuitySum ∨ validPromissoryNoteException ∨ prescribedDepositException

def promissoryNoteExcluded (distributedToNaturalPerson : Prop) (termMonths debtDollars : Nat) :
    Prop :=
  termMonths ≤ 12 ∧ (distributedToNaturalPerson → 50000 ≤ debtDollars)

def ministerExceptionAvailable (exceptionalDetermination : Prop) (durationMonths : Nat) : Prop :=
  exceptionalDetermination ∧ durationMonths ≤ 24

/-- Section 1.4. A foreign equivalent organ is treated as the board. -/
def foreignOrganDeemedBoard (constitutedOutsideQuebec organHasUsualBoardPowers : Prop) : Prop :=
  constitutedOutsideQuebec ∧ organHasUsualBoardPowers

def foreignIssuedSecuritiesDeemedShares (deemedCorporation votesConferredThroughIssuedSecurities :
    Prop) : Prop :=
  deemedCorporation ∧ votesConferredThroughIssuedSecurities

/-- Section 1.5. Control candidates in group types other than business corporations. -/
def otherGroupControl (memberMutualCompanyInFederation generalPartnerOfLimitedPartnership
    determinativePartnerOfOtherPartnership trustee indivisionManager
    noIndivisionManager determinativeIndivisionCoowner groupCannotHaveController : Prop) :
    Prop :=
  ¬ groupCannotHaveController ∧
    (memberMutualCompanyInFederation ∨ generalPartnerOfLimitedPartnership ∨
      determinativePartnerOfOtherPartnership ∨ trustee ∨ indivisionManager ∨
      (noIndivisionManager ∧ determinativeIndivisionCoowner))

/-- Section 1.7. Concerted and ongoing voting participation can create a significant interest. -/
def concertedSignificantDecisionInterest (participatesInConcertedOngoingShareVotes :
    Prop) : Prop :=
  participatesInConcertedOngoingShareVotes

/-- Section 1.12. A non-natural-person controller may also belong to the affiliate set. -/
def controllerIsAffiliate (holderOfCommonControl naturalPerson : Prop) : Prop :=
  holderOfCommonControl ∧ ¬ naturalPerson

def affiliatedGroupsFormFinancialGroup (affiliateAggregate includesAuthorizedDepositInstitution :
    Prop) : Prop :=
  affiliateAggregate ∧ includesAuthorizedDepositInstitution

/-- Section 1.15. Limited partnerships use qualifying special-partner contributions. -/
def partnershipContributedCapitalSource (generalPartnership limitedPartnership partnerContributionForShare
    specialPartnerContributionToCommonStock : Prop) : Prop :=
  (generalPartnership ∧ partnerContributionForShare) ∨
    (limitedPartnership ∧ specialPartnerContributionToCommonStock)

end QuebecLaw.DepositProtection.DepositScopeAndControl
