namespace QuebecLaw.CivilProcedure

structure ClassActionAuthorizationNotice where
  publishedOrNotified : Bool
  describesClassAndApplicableSubclasses : Bool
  statesCollectiveIssuesAndConclusions : Bool
  identifiesRepresentativeLawyerContactAndDistrict : Bool
  statesRightToIntervene : Bool
  statesOptOutRightProcedureAndDeadline : Bool
  explainsCostsProtection : Bool
  includesRegistryAddressAndOtherRequiredInformation : Bool
  identifiesMembersDesignatedForIndividualNotification : Bool

/-- Article 579. Checks the ordinary notice. An abbreviated notice requires judicial authorization. -/
def ClassActionAuthorizationNotice.meetsOrdinaryRequirements
    (notice : ClassActionAuthorizationNotice) : Bool :=
  notice.publishedOrNotified && notice.describesClassAndApplicableSubclasses &&
    notice.statesCollectiveIssuesAndConclusions &&
    notice.identifiesRepresentativeLawyerContactAndDistrict && notice.statesRightToIntervene &&
    notice.statesOptOutRightProcedureAndDeadline && notice.explainsCostsProtection &&
    notice.includesRegistryAddressAndOtherRequiredInformation &&
    notice.identifiesMembersDesignatedForIndividualNotification

def classActionAbbreviatedNoticePermitted (courtAuthorized : Bool) : Bool := courtAuthorized

/-- Article 580. The independent originating application must have the same subject matter. -/
def classMemberOptedOut
    (informedClerkBeforeExpiry sameSubjectApplicationNotDiscontinuedByExpiry : Bool) : Bool :=
  informedClerkBeforeExpiry || sameSubjectApplicationNotDiscontinuedByExpiry

/-- Article 581. Applies at any stage of the class action. -/
def courtMayOrderProtectiveClassNotice (considersNecessaryToProtectMemberRights : Bool) : Bool :=
  considersNecessaryToProtectMemberRights

def protectiveClassNoticeContentsCompliant
    (clearAndConcise describesClass identifiesPartiesRepresentativeAndLawyerContacts : Bool) :
    Bool :=
  clearAndConcise && describesClass && identifiesPartiesRepresentativeAndLawyerContacts

/-- Article 582. The notice requirement comes from one of the specified municipal instruments. -/
def municipalClaimNoticeByOneClassMemberEffectiveForAll
    (qualifyingMunicipalNoticeRequirement noticeSentByOneClassMember : Bool) : Bool :=
  qualifyingMunicipalNoticeRequirement && noticeSentByOneClassMember

def municipalClaimNoticeInsufficiencyCannotBeUrgedAgainstRepresentative
    (qualifyingMunicipalClassNotice : Bool) : Bool :=
  qualifyingMunicipalClassNotice

/-- Article 583. The three-month period is supplied as a calendar finding. -/
def classActionAuthorizationAtRiskOfLapse
    (threeMonthsExpired originatingApplicationFiledInTime : Bool) : Bool :=
  threeMonthsExpired && !originatingApplicationFiledInTime

def lapseApplicationNoticeMeetsArticle583
    (courtSpecifiedPublicationMethodUsed membersNotified : Bool) (daysBeforePresentation : Nat) :
    Bool :=
  courtSpecifiedPublicationMethodUsed && membersNotified && decide (15 ≤ daysBeforePresentation)

def classActionLapsePreventedByFiling
    (filerIsRepresentativeOrMemberSeekingSubstitution filedOriginatingApplicationAtOffice : Bool) :
    Bool :=
  filerIsRepresentativeOrMemberSeekingSubstitution && filedOriginatingApplicationAtOffice

/-- Article 584. -/
def defendantMayRaiseClassActionPreliminaryException
    (concernsSubstantialNumberOfMembers collectiveIssue : Bool) : Bool :=
  concernsSubstantialNumberOfMembers && collectiveIssue

def defendantMaySplitClassProceedingOrBringCrossApplication : Bool := false

inductive ClassRepresentativeAct where
  | amendPleading
  | discontinueApplication
  | withdrawPleading
  | renounceJudgmentRights

/-- Article 585. The court may impose protective conditions when authorizing. -/
def representativeMayTakeAuthorizedAct
    (_act : ClassRepresentativeAct) (courtAuthorized applicableProtectiveConditionsMet : Bool) :
    Bool :=
  courtAuthorized && applicableProtectiveConditionsMet

def classRepresentativeAdmissionBindsMembers (courtConsidersAdmissionPrejudicial : Bool) : Bool :=
  !courtConsidersAdmissionPrejudicial

/-- Article 586. The court may limit pleadings or trial participation. -/
def classMemberMayVoluntarilyInterveneForPlaintiffs
    (assistsRepresentativeOrSupportsApplicationOrContentions
      courtConsidersHelpfulToClassAndAuthorizes : Bool) : Bool :=
  assistsRepresentativeOrSupportsApplicationOrContentions &&
    courtConsidersHelpfulToClassAndAuthorizes

inductive ClassActionExamination where
  | pretrialOrMedical (memberIsRepresentativeOrIntervenor : Bool)
  | witnessOutsideCourtsPresence

/-- Article 587. An exception requires judicial authorization on the collective issues. -/
def classActionExaminationAllowed
    (examination : ClassActionExamination) (courtAuthorizedExceptionHelpfulToCollectiveIssues :
      Bool) : Bool :=
  courtAuthorizedExceptionHelpfulToCollectiveIssues || match examination with
    | .pretrialOrMedical memberIsRepresentativeOrIntervenor => memberIsRepresentativeOrIntervenor
    | .witnessOutsideCourtsPresence => false

/-- Article 588. Class composition and collective law or fact conditions can support review. -/
def courtMayReviseOrAnnulClassAuthorization
    (partyApplied courtConsidersRelevantConditionsNoLongerSatisfied : Bool) : Bool :=
  partyApplied && courtConsidersRelevantConditionsNoLongerSatisfied

def courtMayAllowClassConclusionsAmendmentOnRevision (authorizationRevised : Bool) : Bool :=
  authorizationRevised

def courtMayModifyOrDivideClassOnOwnInitiative (circumstancesRequire : Bool) : Bool :=
  circumstancesRequire

def proceedingContinuesUnderBookTwoAfterClassAuthorizationAnnulled
    (authorizationAnnulled : Bool) : Bool :=
  authorizationAnnulled

/-- Article 589. The representative's sufficient interest survives extinction of personal claim. -/
def classRepresentativeRetainsStandingDespiteExtinguishedClaim : Bool := true

def representativeMayWaiveClassStatus
    (courtAuthorized courtCanAppointAnotherClassMember : Bool) : Bool :=
  courtAuthorized && courtCanAppointAnotherClassMember

def classMemberMaySeekRepresentativeSubstitution
    (representativeNoLongerAdequate personalClaimExtinguished : Bool) : Bool :=
  representativeNoLongerAdequate || personalClaimExtinguished

def substituteMayDeclineConfirmationOfPriorAct
    (courtAuthorized priorActCausedIrreparablePrejudice : Bool) : Bool :=
  courtAuthorized && priorActCausedIrreparablePrejudice

def substituteProtectedFromCostsForUnconfirmedPriorAct
    (actPredatesSubstitution actUnconfirmed courtOrderedOtherwise : Bool) : Bool :=
  actPredatesSubstitution && actUnconfirmed && !courtOrderedOtherwise

structure ClassSettlementNotice where
  saysApprovalWillBeRequestedAtStatedDateAndPlace : Bool
  describesSettlementAndExecutionMethod : Bool
  explainsClaimsProofProcedure : Bool
  informsMembersMayBeHeardOnSettlementAndAnyRemainder : Bool

/-- Article 590. A transaction notice includes particulars beyond the general notice required
    for approval of a transaction, acceptance of tender or acquiescence. -/
def ClassSettlementNotice.meetsArticle590 (notice : ClassSettlementNotice) : Bool :=
  notice.saysApprovalWillBeRequestedAtStatedDateAndPlace &&
    notice.describesSettlementAndExecutionMethod && notice.explainsClaimsProofProcedure &&
    notice.informsMembersMayBeHeardOnSettlementAndAnyRemainder

def classSettlementTenderAcceptanceOrAcquiescenceValid
    (membersNotified courtApproved : Bool) : Bool :=
  membersNotified && courtApproved

/-- Article 591. The judgment describes the class. The clerk opt-out and deemed opt-out
    routes both exclude a member from binding effect. -/
def classActionJudgmentBindsMember (inClass hasOptedOut : Bool) : Bool :=
  inClass && !hasOptedOut

def firstInstanceCourtMustOrderFinalClassJudgmentNotice (judgmentFinal : Bool) : Bool :=
  judgmentFinal

def finalClassJudgmentNoticeMeetsArticle591
    (noticePublished statesSubstance knownMembersNotified : Bool) : Bool :=
  noticePublished && statesSubstance && knownMembersNotified

inductive ClassMonetaryRecovery where
  | collective
  | individual

/-- Article 592. The judgment must state the mode if granting monetary relief. -/
def classMonetaryJudgmentSpecifiesRecoveryMode
    (awardsDamagesOrMonetaryReimbursement : Bool) (mode : Option ClassMonetaryRecovery) : Bool :=
  !awardsDamagesOrMonetaryReimbursement || mode.isSome

end QuebecLaw.CivilProcedure
