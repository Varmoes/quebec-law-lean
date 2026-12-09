namespace QuebecLaw.Persons

inductive Article355DissolutionGround where
  | annulmentOfConstitutingAct
  | causeProvidedByConstitutingActOrLaw
  | fulfilmentOfCondition (confirmedByCourt : Bool)
  | achievementOfObject (confirmedByCourt : Bool)
  | impossibilityOfAchievingObject (confirmedByCourt : Bool)
  | otherLegitimateCause (confirmedByCourt : Bool)
  deriving Repr, DecidableEq

def article355Dissolved : Article355DissolutionGround → Bool
  | .annulmentOfConstitutingAct | .causeProvidedByConstitutingActOrLaw => true
  | .fulfilmentOfCondition confirmed | .achievementOfObject confirmed
  | .impossibilityOfAchievingObject confirmed | .otherLegitimateCause confirmed => confirmed

def article356NoticeCompliant (daysBeforeMeeting : Nat) (inopportune : Bool) : Bool :=
  decide (30 ≤ daysBeforeMeeting ∧ daysBeforeMeeting ≤ 45) && !inopportune

def article356MeetingConsent (expresslyConvenedForDissolution : Bool)
    (daysBeforeMeeting votesFor votesCast : Nat) (noticeInopportune : Bool) : Bool :=
  expresslyConvenedForDissolution && article356NoticeCompliant daysBeforeMeeting noticeInopportune &&
    decide (0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor)

def article357PersonalityContinues (purposeOfLiquidation : Bool) : Bool :=
  purposeOfLiquidation

structure Article358DirectorsFacts where
  compliantDeclarationFiledWithEnterpriseRegistrar : Bool
  syndicateOfCoOwners : Bool
  applicationForLandRegistrationMade : Bool
  liquidatorAppointedUnderBylaws : Bool
  deriving Repr

def article358DirectorsDutiesDischarged (facts : Article358DirectorsFacts) : Bool :=
  facts.compliantDeclarationFiledWithEnterpriseRegistrar &&
    (!facts.syndicateOfCoOwners || facts.applicationForLandRegistrationMade) &&
    facts.liquidatorAppointedUnderBylaws

def article358LiquidatorCommencementCompliant (beganLiquidationImmediately : Bool) : Bool :=
  beganLiquidationImmediately

def article358DirectorsPotentiallyLiable (facts : Article358DirectorsFacts) : Bool :=
  !article358DirectorsDutiesDischarged facts

def article358InterestedPersonMayApply (facts : Article358DirectorsFacts)
    (isInterested : Bool) : Bool :=
  !article358DirectorsDutiesDischarged facts && isInterested

inductive Article359NoticeSubject where
  | appointment
  | revocation
  deriving Repr, DecidableEq

def article359NoticeFilingCompliant (_subject : Article359NoticeSubject)
    (samePlace sameMannerAsDissolution : Bool) : Bool :=
  samePlace && sameMannerAsDissolution

def article359OpposableToThirdPersons (_subject : Article359NoticeSubject)
    (noticeAlreadyFiledInEnterpriseRegister : Bool) : Bool :=
  noticeAlreadyFiledInEnterpriseRegister

inductive Article360LiquidatorPower where
  | seisinOfLegalPersonsProperty
  | fullAdministrationOfPropertyOfOthers
  deriving Repr, DecidableEq

def article360LiquidatorPowers : List Article360LiquidatorPower :=
  [.seisinOfLegalPersonsProperty, .fullAdministrationOfPropertyOfOthers]

def article360MayRequireDocumentOrExplanation (requestedFromDirectorOrMember
    concernsLegalPersonsRightsOrObligations : Bool) : Bool :=
  requestedFromDirectorOrMember && concernsLegalPersonsRightsOrObligations

inductive Article361OrdinaryStage where
  | repayDebts
  | reimburseContributions
  | partitionAmongMembers
  | devolveResidueToState
  deriving Repr, DecidableEq

def article361OrdinarySequence : List Article361OrdinaryStage :=
  [.repayDebts, .reimburseContributions, .partitionAmongMembers, .devolveResidueToState]

inductive Article361MemberPartition where
  | proportionalToRights
  | equalShares
  deriving Repr, DecidableEq

def article361MemberPartition (rightsDetermineShares : Bool) : Article361MemberPartition :=
  if rightsDetermineShares then .proportionalToRights else .equalShares

def article361UseUndividedPartitionRules (necessary : Bool) : Bool :=
  necessary

inductive Article361ThirdPersonContributionDestination where
  | legalPersonOrTrustWithSimilarObjectives
  | state
  | equalMemberShares
  deriving Repr, DecidableEq

def article361ThirdPersonContributionDestinations (similarObjectivesTransferPossible
    propertyOfLittleValue : Bool) : List Article361ThirdPersonContributionDestination :=
  if similarObjectivesTransferPossible then [.legalPersonOrTrustWithSimilarObjectives]
  else if propertyOfLittleValue then [.state, .equalMemberShares]
  else [.state]

def article362MustRetainRecords (fiveYearsAfterClosureElapsed
    recordsRequiredAsEvidenceInProceedings : Bool) : Bool :=
  !fiveYearsAfterClosureElapsed || recordsRequiredAsEvidenceInProceedings

def article362MayDisposeOfRecords (fiveYearsAfterClosureElapsed
    recordsRequiredAsEvidenceInProceedings : Bool) : Bool :=
  !article362MustRetainRecords fiveYearsAfterClosureElapsed recordsRequiredAsEvidenceInProceedings

def article363RevenueMinisterTakesOverWithLiquidatorRightsAndObligations
    (fiveYearsFromDissolutionNoticeFilingElapsed liquidationCompleted courtExtensionApplies :
      Bool) : Bool :=
  fiveYearsFromDissolutionNoticeFilingElapsed && !liquidationCompleted && !courtExtensionApplies

def article364LiquidationClosed (closureNoticeFiled samePlace sameMannerAsDissolution : Bool) :
    Bool :=
  closureNoticeFiled && samePlace && sameMannerAsDissolution

def article364OtherRegistrationsCancelled (closureNoticeFiledInRegister
    registrationConcernsLegalPerson : Bool) : Bool :=
  closureNoticeFiledInRegister && registrationConcernsLegalPerson

end QuebecLaw.Persons
