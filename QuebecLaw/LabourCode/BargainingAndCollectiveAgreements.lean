namespace QuebecLaw.LabourCode

def section52_bargainingNoticeRequirements
    (betweenCertifiedAssociationAndEmployer written statesMeetingDayTimeAndPlace : Prop)
    (advanceNoticeDays : Nat) : Prop :=
  betweenCertifiedAssociationAndEmployer ∧ written ∧ statesMeetingDayTimeAndPlace ∧
    8 ≤ advanceNoticeDays

inductive BargainingNoticeWindow where
  | approachingAgreementExpiry (daysBeforeExpiry : Nat) (agreementSpecifiesDifferentWindow : Bool)
  | approachingAwardExpiry (daysBeforeExpiry : Nat)
  | followingDeemedExpiryUnder45_2 (daysAfterDeemedExpiry : Nat)

def section52_noticeWithinWindow (compliesWithDifferentAgreementWindow : Prop) :
    BargainingNoticeWindow → Prop
  | .approachingAgreementExpiry _ true => compliesWithDifferentAgreementWindow
  | .approachingAgreementExpiry days false | .approachingAwardExpiry days => 0 < days ∧ days ≤ 90
  | .followingDeemedExpiryUnder45_2 days => 0 < days ∧ days ≤ 30

inductive BargainingNoticeTransmission where
  | fax | messenger | registeredMail | bailiffService

def section52_1_noticeMethodPermitted (_method : BargainingNoticeTransmission) : Prop := True

inductive DeemedBargainingNoticeEvent where
  | agreementOrAwardExpiry (date : Nat)
  | deemedExpiryUnder45_2 (date : Nat)
  | certificationOfNewAssociation (date : Nat)

def section52_2_deemedReceiptDate : DeemedBargainingNoticeEvent → Nat
  | .agreementOrAwardExpiry date => date
  | .deemedExpiryUnder45_2 date => date + 30
  | .certificationOfNewAssociation date => date + 90

def section52_2_tribunalMayDetermineExpiry
    (interestedPersonRequests agreementExpiryNotClearlyIndicated : Prop) : Prop :=
  interestedPersonRequests ∧ agreementExpiryNotClearlyIndicated

def section53_negotiationsBegin (noticeReceivedOrDeemedReceived : Prop) : Prop :=
  noticeReceivedOrDeemedReceived

def section53_negotiationConductRequired (begunAndContinuedDiligently inGoodFaith : Prop) : Prop :=
  begunAndContinuedDiligently ∧ inGoodFaith

def section53_1_refusalOrDelayProhibited (employerOrCertifiedAssociation refusesOrDelays
    soleGroundDisagreementAboutCertificationScope : Prop) : Prop :=
  employerOrCertifiedAssociation ∧ refusesOrDelays ∧ soleGroundDisagreementAboutCertificationScope

def section54_conciliationRequestRequirements
    (requestByPartyDuringNegotiations notifiedOtherPartySameDay : Prop) : Prop :=
  requestByPartyDuringNegotiations ∧ notifiedOtherPartySameDay

def section54_ministerMustDesignate (receivedRequest designatedConciliator : Prop) : Prop :=
  receivedRequest → designatedConciliator

def section55_ministerMayDesignateOnOwnInitiative (negotiationsOngoing : Prop) : Prop :=
  negotiationsOngoing

def section55_ministerInformsParties (appointedConciliatorOnOwnInitiative informedParties : Prop) :
    Prop :=
  appointedConciliatorOnOwnInitiative → informedParties

def section56_partiesMustAttend (conciliatorCalledMeeting partiesAttend : Prop) : Prop :=
  conciliatorCalledMeeting → partiesAttend

def section57_conciliatorMustReport (ministerRequestedReport reportPrepared : Prop) : Prop :=
  ministerRequestedReport → reportPrepared

def section58_strikeOrLockoutRightAcquired
    (qualifyingActualOrDeemedNoticeReceipt agreementReached mutualDecisionToArbitrate : Prop)
    (daysFromReceipt : Nat) : Prop :=
  qualifyingActualOrDeemedNoticeReceipt ∧ 90 ≤ daysFromReceipt ∧
    ¬ agreementReached ∧ ¬ mutualDecisionToArbitrate

def section58_1_strikeOrLockoutNotificationRequirements
    (ministerNotifiedInWriting numberOfEmployeesInNegotiationUnitStated : Prop)
    (hoursAfterDeclaration : Nat) : Prop :=
  ministerNotifiedInWriting ∧ numberOfEmployeesInNegotiationUnitStated ∧ hoursAfterDeclaration ≤ 48

def section58_2_tribunalMayOrderLastOfferBallot
    (employerRequests tribunalConsidersBallotWouldFosterNegotiationOrAgreement
      notPreviouslyOrderedDuringThisNegotiation : Prop) : Prop :=
  employerRequests ∧ tribunalConsidersBallotWouldFosterNegotiationOrAgreement ∧
    notPreviouslyOrderedDuringThisNegotiation

def section58_2_ballotRequirements
    (secret withinTribunalTiming forAssociationMembersInUnit coversLastOffersOnAllOutstandingIssues
      supervisedByTribunal : Prop) : Prop :=
  secret ∧ withinTribunalTiming ∧ forAssociationMembersInUnit ∧
    coversLastOffersOnAllOutstandingIssues ∧ supervisedByTribunal

def section59_employmentFreezePeriod (petitionFiledOrAgreementExpired
    strikeOrLockoutRightExercised arbitrationAwardHandedDown : Prop) : Prop :=
  petitionFiledOrAgreementExpired ∧ ¬ strikeOrLockoutRightExercised ∧ ¬ arbitrationAwardHandedDown

def section59_employerChangeProhibited (duringFreezePeriod changesEmploymentConditions
    writtenConsentFromEachPetitioningAndApplicableCertifiedAssociation : Prop) : Prop :=
  duringFreezePeriod ∧ changesEmploymentConditions ∧
    ¬ writtenConsentFromEachPetitioningAndApplicableCertifiedAssociation

def section59_agreementConditionsContinue (partiesStipulatedContinuation newAgreementSigned : Prop) :
    Prop :=
  partiesStipulatedContinuation ∧ ¬ newAgreementSigned

def section60_adviceOrDirectionToStopServicesProhibited (duringSection59Period
    advisesOrDirectsEmployeesNotToContinueServiceUnderSameConditions : Prop) : Prop :=
  duringSection59Period ∧ advisesOrDirectsEmployeesNotToContinueServiceUnderSameConditions

def section61_certifiedAssociationSubrogated (associationCertified priorAgreementInForce
    madeByAnotherAssociation : Prop) : Prop :=
  associationCertified ∧ priorAgreementInForce ∧ madeByAnotherAssociation

def section61_agreementTerminationOrNullityNoticeRequirements (certifiedAssociationSubrogated
    writtenNoticeSentToEmployerAndTribunal : Prop) : Prop :=
  certifiedAssociationSubrogated ∧ writtenNoticeSentToEmployerAndTribunal

def section61_1_loggingSubrogationIncludesContributionDeductions (loggingOperation
    certifiedAssociationSubrogated : Prop) : Prop :=
  loggingOperation ∧ certifiedAssociationSubrogated

def section61_1_loggingAgreementTerminationOrNullityBarred (loggingOperation
    agreementTermThreeYearsOrLess : Prop) : Prop :=
  loggingOperation ∧ agreementTermThreeYearsOrLess

def section62_employmentTermAllowed (relatesToEmploymentConditions contraryToPublicOrder
    prohibitedByLaw : Prop) : Prop :=
  relatesToEmploymentConditions ∧ ¬ contraryToPublicOrder ∧ ¬ prohibitedByLaw

def section63_membershipBasedDismissalObligationBarred
    (collectiveAgreementRequiresDismissal basedSolelyOnRefusalDelaySuspensionOrExclusion
      hiredContraryToAgreement tookPartInAntiAssociationActivityWithEmployerInstigationOrAssistance :
      Prop) : Prop :=
  collectiveAgreementRequiresDismissal ∧ basedSolelyOnRefusalDelaySuspensionOrExclusion ∧
    ¬ hiredContraryToAgreement ∧ ¬ tookPartInAntiAssociationActivityWithEmployerInstigationOrAssistance

def section64_clauseNullityAloneInvalidatesAgreement : Prop := False

def section65_termRequirements (specifiedTerm minimumOneYear firstAgreementForCertifiedGroup
    termAtMostThreeYears : Prop) : Prop :=
  specifiedTerm ∧ minimumOneYear ∧ (firstAgreementForCertifiedGroup → termAtMostThreeYears)

end QuebecLaw.LabourCode
