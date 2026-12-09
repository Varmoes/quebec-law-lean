namespace QuebecLaw.ProfessionalCode.BoardGovernanceAndRegulations

def electedOfficeHeld (member enteredOffice endingEvent : Prop) : Prop :=
  member ∧ enteredOffice ∧ ¬endingEvent

def electedDirectorDeemedResigned (noLongerMeetsCandidateEligibility : Prop) : Prop :=
  noLongerMeetsCandidateEligibility

def boardAppointmentRequiredForUnfilledSeat (candidates positions : Nat) : Prop :=
  candidates < positions

def youngDirectorAppointmentRequired (alreadyHasElectedDirectorAtMost35 : Prop) : Prop :=
  ¬alreadyHasElectedDirectorAtMost35

def youngDirectorCandidateEligible (age : Nat) (member : Prop) : Prop :=
  member ∧ age ≤ 35

/-- §78. Pair of Office appointees and minimum appointees outside any professional order. -/
def officeAppointmentCounts (directors : Nat) : Option (Nat × Nat) :=
  if directors = 8 then some (2, 1)
  else if 9 ≤ directors ∧ directors ≤ 12 then some (3, 2)
  else if 13 ≤ directors ∧ directors ≤ 17 then some (4, 2)
  else none

/-- The archives carry this date for the terms, duties, powers and allowance block. -/
def appointeeTermAndAllowanceRulesApply (officeAppointee : Prop) (date : Nat) : Prop :=
  officeAppointee ∧ 19840425 ≤ date

def boardRepresentationPrinciplesMet (appointmentTendsTowardGenderParity
    culturalCompositionReflectsSocietyAsFarAsPossible : Prop) : Prop :=
  appointmentTendsTowardGenderParity ∧ culturalCompositionReflectsSocietyAsFarAsPossible

def electedReplacementRegionAllowed (domicileInRepresentedRegion noCandidateFromRegion :
    Prop) : Prop :=
  domicileInRepresentedRegion ∨ noCandidateFromRegion

def nonparticipationRequiresReplacement (threeConsecutiveParticipationFailures
    boardAcceptsReason : Prop) : Prop :=
  threeConsecutiveParticipationFailures ∧ ¬boardAcceptsReason

def directorEthicsPublicationCompliant (publicAccessIncludingWebsite publishedInAnnualReport :
    Prop) : Prop :=
  publicAccessIncludingWebsite ∧ publishedInAnnualReport

def presidentGovernanceRoleCompliant (generalSupervision implementationOversight
    actsAsOfficer holdsIncompatibleStatutoryFunction : Prop) : Prop :=
  generalSupervision ∧ implementationOversight ∧ ¬(actsAsOfficer ∨ holdsIncompatibleStatutoryFunction)

def presidentReplacementAllowed (electedDirector authorizedDesignation : Prop) : Prop :=
  electedDirector ∧ authorizedDesignation

def annualMeetingMinimumMet (meetings : Nat) : Prop := 6 ≤ meetings

def specialMeetingTriggered (requestedByPresident : Prop) (requesters directors : Nat) : Prop :=
  requestedByPresident ∨ (0 < directors ∧ requesters ≤ directors ∧ directors ≤ 4 * requesters)

def boardQuorum (participating directors : Nat) : Prop :=
  participating ≤ directors ∧ directors < 2 * participating

def decisionCarries (support participating : Nat) (presidentCastsDecidingVote : Prop) : Prop :=
  support ≤ participating ∧
    (participating < 2 * support ∨
      (0 < participating ∧ participating = 2 * support ∧ presidentCastsDecidingVote))

def dismissalVoteSufficient (votes directors : Nat) : Prop :=
  0 < directors ∧ votes ≤ directors ∧ 2 * directors ≤ 3 * votes

def syndicDismissalNoticeTimely (notice meeting : Int) : Prop := notice + 30 ≤ meeting

def officeNotifiedTimely (decision notified : Int) : Prop :=
  decision ≤ notified ∧ notified ≤ decision + 30

def specialAssessmentEffective (boardResolved majorityOfVotingMembersApproved : Prop) : Prop :=
  boardResolved ∧ majorityOfVotingMembersApproved

def annualAssessmentContinues (annualResolutionApplies notAmended : Prop) : Prop :=
  annualResolutionApplies ∧ notAmended

def liabilitySecurityApproved (maintainedSecurity applicableMeansApproved : Prop) : Prop :=
  maintainedSecurity ∧ applicableMeansApproved

def insuranceOperatingCost (premiums administration contributions otherInherentExpenses : Nat) :
    Nat :=
  premiums + administration + contributions + otherInherentExpenses

def strikeOffRequired (assessmentOrContributionFailure securityOrPaymentFailure
    agreementBreach unpaidSpecifiedFees : Prop) : Prop :=
  assessmentOrContributionFailure ∨ securityOrPaymentFailure ∨ agreementBreach ∨ unpaidSpecifiedFees

def discretionaryBoardPowerAvailable (listedPower conditionsMet : Prop) : Prop :=
  listedPower ∧ conditionsMet

def pilotDurationCompliant (initialYears extensionYears : Nat) (officeConsultedForExtension :
    Prop) : Prop :=
  initialYears ≤ 2 ∧ extensionYears ≤ 1 ∧ (0 < extensionYears → officeConsultedForExtension)

def pilotFinalReportingCompliant (monthsSinceCompletion : Nat)
    (evaluationAndReportSent reportPublished : Prop) : Prop :=
  monthsSinceCompletion ≤ 6 ∧ evaluationAndReportSent ∧ reportPublished

def pilotRegulationExempt (boardAdopted necessaryToImplementQualifyingPilot : Prop) : Prop :=
  boardAdopted ∧ necessaryToImplementQualifyingPilot

def formerMemberClaimPayableFromFund (faultWhileMemberAndContributor
    withinApplicablePostMembershipPeriod limitsAndConditionsMet : Prop) : Prop :=
  faultWhileMemberAndContributor ∧ withinApplicablePostMembershipPeriod ∧ limitsAndConditionsMet

def insuranceSkillsRequirement (officersAndManagersQualified : Prop)
    (qualifiedCommitteeMembers totalCommitteeMembers : Nat) : Prop :=
  officersAndManagersQualified ∧ qualifiedCommitteeMembers ≤ totalCommitteeMembers ∧
    2 * totalCommitteeMembers ≤ 3 * qualifiedCommitteeMembers

def insuranceDelegationPermitted (specifiedByRegulation withinInsurersActLimits : Prop) : Prop :=
  specifiedByRegulation ∧ withinInsurersActLimits

def committeeMayRetainExpert (boardAuthorized : Prop) : Prop := boardAuthorized

def proceedingsUseAuthorizedInsurerCapacity (relatedToOrderInsurerActivities : Prop) : Prop :=
  relatedToOrderInsurerActivities

def personalInsuranceInformationMustBeDisclosed (listedInformation obtainedInCommitteeFunctions
    neededToProtectPublic : Prop) : Prop :=
  listedInformation ∧ obtainedInCommitteeFunctions ∧ neededToProtectPublic

def syndicReferralRequired (reasonableGroundsForSection116Offence : Prop) : Prop :=
  reasonableGroundsForSection116Offence

def professionalInspectionReferralRequired (reasonableGroundsForSection112Inspection : Prop) :
    Prop :=
  reasonableGroundsForSection112Inspection

def financialInsuranceInformationAccessRequired (neededForSection852 obtainedInInsuranceActivity
    personalInformation requestedOrAnnualAccess : Prop) : Prop :=
  neededForSection852 ∧ obtainedInInsuranceActivity ∧ ¬personalInformation ∧
    requestedOrAnnualAccess

def ethicsCodeCompliant (generalAndSpecialDuties integrityDuty allRequiredProvisions : Prop) :
    Prop :=
  generalAndSpecialDuties ∧ integrityDuty ∧ allRequiredProvisions

/-- §88. The trigger is established from the appropriate account, due date or discovery event. -/
def paidAccountConciliationTimely (trigger application regulatedMinimum : Int) : Prop :=
  45 ≤ regulatedMinimum ∧ trigger ≤ application ∧ application ≤ trigger + regulatedMinimum

def disciplinaryAccountConciliationTimely (decision application : Int)
    (qualifyingDecision alreadyReferred : Prop) : Prop :=
  qualifyingDecision ∧ ¬alreadyReferred ∧ decision ≤ application ∧ application ≤ decision + 45

def accountProceedingsPermitted (conciliationPeriodExpired recoveryImperilled
    designatedPersonAuthorized : Prop) : Prop :=
  conciliationPeriodExpired ∨ (recoveryImperilled ∧ designatedPersonAuthorized)

def practitionerMayHoldClientProperty (boardRegulationExpresslyAuthorizes : Prop) : Prop :=
  boardRegulationExpresslyAuthorizes

def misusedPropertyCompensationRequired (regulationAuthorizesHolding professionalMisuse
    illicitEntrustment knewOrShouldHaveKnown : Prop) : Prop :=
  regulationAuthorizesHolding ∧ professionalMisuse ∧ ¬(illicitEntrustment ∨ knewOrShouldHaveKnown)

def inspectionProcedureRegulationCompliant (fixesComposition memberCountFixed procedureFixed :
    Prop) : Prop :=
  fixesComposition ∧ memberCountFixed ∧ procedureFixed

def professionalRecordsRegulationCompliant (ordinaryCustodyStandards specialTransitionStandards :
    Prop) : Prop :=
  ordinaryCustodyStandards ∧ specialTransitionStandards

def mandatoryRegulatoryDutyTriggered (subjectEnumeratedUnderSection93 : Prop) : Prop :=
  subjectEnumeratedUnderSection93

def optionalRegulatoryPowerAvailable (subjectEnumeratedUnderSection94 conditionsMet : Prop) :
    Prop :=
  subjectEnumeratedUnderSection94 ∧ conditionsMet

def externalStandardMayBeMadeMandatory (authorizedRegulation standardEstablishedByGovernmentOrBody :
    Prop) : Prop :=
  authorizedRegulation ∧ standardEstablishedByGovernmentOrBody

def ordinaryRegulationApprovalRouteCompliant (officeExamined officeRecommendation
    governmentApproved : Prop) : Prop :=
  officeExamined ∧ officeRecommendation ∧ governmentApproved

def equivalenceRegulationApprovalRouteCompliant (officeExamined consultedRelevantMinisters
    officeApproved : Prop) : Prop :=
  officeExamined ∧ consultedRelevantMinisters ∧ officeApproved

def websiteRegulationProcedureCompliant (tookGuidelinesIntoAccount transmittedToOffice
    publishedOnWebsite : Prop) : Prop :=
  tookGuidelinesIntoAccount ∧ transmittedToOffice ∧ publishedOnWebsite

def websiteRegulationEffectiveDay (publication : Int) (specifiedDate : Option Int) : Int :=
  max (publication + 15) (specifiedDate.getD (publication + 15))

end QuebecLaw.ProfessionalCode.BoardGovernanceAndRegulations
