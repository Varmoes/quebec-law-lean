namespace QuebecLaw.LabourCode

def section109LockoutProhibitionApplies (associationAcquiredRightToStrike : Bool) : Bool :=
  !associationAcquiredRightToStrike

inductive Section109_1ServiceAuthorization where
  | agreement (withinScope institutionUnder111_2 tribunalApproved : Bool)
  | list (withinScope transmittedInPublicServiceOtherThanInstitution approvedForInstitutionUnder111_2 : Bool)
  | tribunalDecisionUnderChapterV_1OrV_1_1 (coversServices : Bool)
  | none
  deriving Repr, DecidableEq

def Section109_1ServiceAuthorization.permits : Section109_1ServiceAuthorization → Bool
  | .agreement withinScope institution approved => withinScope && (!institution || approved)
  | .list withinScope transmitted approved => withinScope && (transmitted || approved)
  | .tribunalDecisionUnderChapterV_1OrV_1_1 covered => covered
  | .none => false

inductive Section109_1Use where
  | newlyHiredToDischargeAffectedUnitDuties
  | anotherEmployersWorkerOrContractorAtAffectedEstablishmentForAffectedUnitDuties
  | affectedUnitEmployeeAtAffectedEstablishment (authorization : Section109_1ServiceAuthorization)
  | affectedUnitEmployeeAtEmployersOtherEstablishment
  | employersEmployeeFromOtherEstablishmentAtAffectedEstablishment
  | otherPersonAtAffectedEstablishment (otherEstablishmentEmployeesInAffectedUnit : Bool)
  | ownEmployeeAtAffectedEstablishmentDischargesAffectedUnitDuties
  | other
  deriving Repr, DecidableEq

def section109_1UseProhibited (lawfulStrikeOrLockoutOngoing : Bool) (use : Section109_1Use) : Bool :=
  lawfulStrikeOrLockoutOngoing &&
    match use with
    | .affectedUnitEmployeeAtAffectedEstablishment authorization => !authorization.permits
    | .otherPersonAtAffectedEstablishment exception => !exception
    | .other => false
    | _ => true

def section109_2ExemptionApplies (associationOrRepresentedEmployeesViolateQualifyingInstrument
    necessaryToEnsureCompliance : Bool) : Bool :=
  associationOrRepresentedEmployeesViolateQualifyingInstrument && necessaryToEnsureCompliance

def section109_3ConservationExceptionApplies (necessaryToAvoidPropertyDestructionOrSeriousDeterioration
    exclusivelyConservation designedToContinueOtherwiseProhibitedProduction : Bool) : Bool :=
  necessaryToAvoidPropertyDestructionOrSeriousDeterioration && exclusivelyConservation &&
    !designedToContinueOtherwiseProhibitedProduction

def section109_4MinisterMaySendInvestigator (applicationMade : Bool) : Bool :=
  applicationMade

def section109_4WorkplaceVisitPermitted (reasonableTime : Bool) : Bool := reasonableTime

inductive Section109_4Companion where
  | associationDesignee
  | employerDesignee
  | other (investigatorConsidersNecessary : Bool)
  deriving Repr, DecidableEq

def section109_4CompanionPermitted : Section109_4Companion → Bool
  | .associationDesignee | .employerDesignee => true
  | .other necessary => necessary

def section109_4IdentificationCompliant (requested identifiedAndProducedMinisterSignedCertificate :
    Bool) : Bool :=
  !requested || identifiedAndProducedMinisterSignedCertificate

def section109_4ReportCompliant (investigationCompleted reportToMinisterAndCopiesToParties : Bool) :
    Bool :=
  !investigationCompleted || reportToMinisterAndCopiesToParties

def section109_4InquiryAuthorityApplies (forInvestigation isPowerToOrderImprisonment : Bool) : Bool :=
  forInvestigation && !isPowerToOrderImprisonment

def section110EmployeeStatusPreserved (stoppedWorkSolelyDueToStrikeOrLockout : Bool) : Bool :=
  stoppedWorkSolelyDueToStrikeOrLockout

def section110OtherInterruptionNotPrevented (interruptionIsNeitherStrikeNorLockout : Bool) : Bool :=
  interruptionIsNeitherStrikeNorLockout

def section110_1EmployeeHasRecallPriority (previouslyOnStrikeOrLockedOut stoppageEnded
    employerProvedGoodAndSufficientReason : Bool) : Bool :=
  previouslyOnStrikeOrLockedOut && stoppageEnded && !employerProvedGoodAndSufficientReason

def section110_1NonRecallArbitrationRequiredAndTimely (disputeBetweenEmployerAndCertifiedAssociation
    relatedToAffectedEmployeesNonRecall withinSixMonthsOfWhenEmploymentShouldResume : Bool) :
    Bool :=
  disputeBetweenEmployerAndCertifiedAssociation && relatedToAffectedEmployeesNonRecall &&
    withinSixMonthsOfWhenEmploymentShouldResume

def section110_1ReferencedRepresentationAndGrievanceRulesApply (qualifyingNonRecallDispute : Bool) : Bool :=
  qualifyingNonRecallDispute

def section111_0_15GeneralCodeProvisionApplies (publicServiceLabourRelations
    inconsistentWithThisDivision : Bool) : Bool :=
  publicServiceLabourRelations && !inconsistentWithThisDivision

inductive Section111_0_16Service where
  | municipalityOrIntermunicipalAgency
  | healthInstitutionUnderG_1_021OrS_4_2 (institutionUnder111_2 : Bool)
  | creeHealthInstitutionOrRegionalCouncilUnderS_5 (institutionUnder111_2 : Bool)
  | fixedScheduleLandTransportOrBusOrBoat
  | gasOrElectricityEnterpriseOrGasStorage
  | waterworksSewerPurificationOrTreatment
  | designatedForestFireProtectionOrganization
  | specifiedWasteOrAnimalResidueEnterprise
  | specifiedAmbulanceHealthCommunicationsBloodOrTransplantOrganService
  | stateMandatary (isSAQ personnelAppointedUnderPublicServiceAct : Bool)
  | other
  deriving Repr, DecidableEq

def section111_0_16IsPublicService : Section111_0_16Service → Bool
  | .healthInstitutionUnderG_1_021OrS_4_2 institution
  | .creeHealthInstitutionOrRegionalCouncilUnderS_5 institution => !institution
  | .stateMandatary saq appointed => !saq && !appointed
  | .other => false
  | _ => true

inductive Section111_0_17Initiator where
  | tribunal
  | employerOrCertifiedAssociationWithinService
  | otherPerson (tribunalFindsSufficientInterest : Bool)
  deriving Repr, DecidableEq

def section111_0_17TribunalMayOrder (strikeMayEndangerPublicHealthOrSafety
    publicServiceOrComparableByNatureOfOperations : Bool) (initiator : Section111_0_17Initiator) :
    Bool :=
  strikeMayEndangerPublicHealthOrSafety && publicServiceOrComparableByNatureOfOperations &&
    match initiator with
    | .tribunal | .employerOrCertifiedAssociationWithinService => true
    | .otherPerson sufficient => sufficient

def section111_0_17ComparableServiceDeemedPublic (qualifyingComparableService ordered : Bool) :
    Bool :=
  qualifyingComparableService && ordered

def section111_0_17StrikeExerciseSuspended (decisionNotified to18And23RequirementsCompliedWith :
    Bool) : Bool :=
  decisionNotified && !to18And23RequirementsCompliedWith

def section111_0_17_1OrderAppliesAtNegotiationStage (orderStillInForce : Bool) : Bool :=
  orderStillInForce

def section111_0_17_1MayRevoke (tribunalInitiativeOrPartyRequest : Bool) : Bool :=
  tribunalInitiativeOrPartyRequest

def section111_0_17_2OpportunityToMakeRepresentationsCompliant (partiesGivenOpportunity
    applicableSufficientlyInterestedPersonGivenOpportunity : Bool) : Bool :=
  partiesGivenOpportunity && applicableSufficientlyInterestedPersonGivenOpportunity

def section111_0_18NegotiationAndFilingCompliant (essentialServicesNegotiated
    agreementReached agreementForwardedToTribunal certifiedAssociationSentListToEmployerAndTribunal :
    Bool) : Bool :=
  essentialServicesNegotiated &&
    if agreementReached then agreementForwardedToTribunal else certifiedAssociationSentListToEmployerAndTribunal

def section111_0_18TribunalMayDesignateAssistance (ownInitiativeOrEitherPartyRequest : Bool) :
    Bool :=
  ownInitiativeOrEitherPartyRequest

def section111_0_18FiledListMayBeAmended (tribunalRequested : Bool) : Bool := tribunalRequested

def section111_0_18SubsequentAgreementPrevails (agreementReachedAfterListFiled : Bool) : Bool :=
  agreementReachedAfterListFiled

def section111_0_19TribunalMustAssessSufficiency (receivedAgreementOrList : Bool) : Bool :=
  receivedAgreementOrList

def section111_0_19PartiesMustAttend (tribunalConvenedMeeting : Bool) : Bool :=
  tribunalConvenedMeeting

def section111_0_19MayRecommendAndOrderPostponement (servicesConsideredInsufficient : Bool) :
    Bool :=
  servicesConsideredInsufficient

def section111_0_19OrderedPostponementContinues
    (postponementOrdered associationInformedTribunalOfIntendedResponse : Bool) : Bool :=
  postponementOrdered && !associationInformedTribunalOfIntendedResponse

def section111_0_22DerogationProhibited (derogatesFromAgreementOrList : Bool) : Bool :=
  derogatesFromAgreementOrList

def section111_0_22ListAbsolutelyNull (employeesListed ordinarilyRequired : Nat) : Bool :=
  decide (ordinarilyRequired < employeesListed)

def section111_0_23NoticeCompliant (acquiredRightUnder58 notBarredUnder24Or26
    writtenWithTimeNotifiedToMinisterAndOtherParty
    serviceSubjectTo111_0_17 tribunalNotified : Bool) (clearWorkingDays : Nat) : Bool :=
  acquiredRightUnder58 && notBarredUnder24Or26 && writtenWithTimeNotifiedToMinisterAndOtherParty &&
    (!serviceSubjectTo111_0_17 || tribunalNotified) && decide (7 ≤ clearWorkingDays)

def section111_0_23NoticeMayBeRenewed (afterDayInOriginalNotice : Bool) : Bool :=
  afterDayInOriginalNotice

inductive Section111_0_23EssentialServicesFiling where
  | agreementToTribunal
  | listToTribunalAndEmployer
  deriving Repr, DecidableEq

def section111_0_23EssentialServicesFilingTimely (_filing : Section111_0_23EssentialServicesFiling)
    (clearWorkingDaysWithout18FourthParagraphEffect : Nat) : Bool :=
  decide (7 ≤ clearWorkingDaysWithout18FourthParagraphEffect)

def section111_0_23EssentialWorkerConditionChangeBar (providesEssentialServices
    partiesAgreedToChange : Bool) : Bool :=
  providesEssentialServices && !partiesAgreedToChange

def section111_0_23_1NoticeCompliant (writtenNoticeOfCancelledStoppageOrIntendedReturn
    ministerAndOtherPartyNotified duringPublicServiceWorkingHours
    serviceSubjectTo111_0_17 tribunalNotified : Bool) : Bool :=
  writtenNoticeOfCancelledStoppageOrIntendedReturn && ministerAndOtherPartyNotified &&
    duringPublicServiceWorkingHours && (!serviceSubjectTo111_0_17 || tribunalNotified)

def section111_0_23_1NoImmediateWorkDuty (afterIndicatedStoppageOrReturnTime : Bool)
    (elapsedMinutesAfterValidReceipt : Nat) (agreedShorterPeriodInMinutes : Option Nat) : Bool :=
  afterIndicatedStoppageOrReturnTime &&
    decide (elapsedMinutesAfterValidReceipt < min 240 (agreedShorterPeriodInMinutes.getD 240))

def section111_0_23_1EssentialServicesContinue (subjectTo111_0_17 returnedToWork : Bool) : Bool :=
  subjectTo111_0_17 && !returnedToWork

def section111_0_24TribunalMaySuspend (subjectTo111_0_17 strikeApprehendedOrInProgress
    insufficientServicesEndangerHealthOrSafety : Bool) : Bool :=
  subjectTo111_0_17 && strikeApprehendedOrInProgress && insufficientServicesEndangerHealthOrSafety

def section111_0_24SuspensionActive (decisionNotified
    tribunalSatisfiedSufficientEssentialServicesWillBeMaintained : Bool) : Bool :=
  decisionNotified && !tribunalSatisfiedSufficientEssentialServicesWillBeMaintained

def section111_0_26LockoutProhibited (serviceSubjectTo111_0_17Decision : Bool) : Bool :=
  serviceSubjectTo111_0_17Decision

def section111_1GeneralCodeProvisionApplies (publicOrParapublicLabourRelations
    inDivisionI_1OfChapterIV inconsistentWithThisDivision : Bool) : Bool :=
  publicOrParapublicLabourRelations && !inDivisionI_1OfChapterIV && !inconsistentWithThisDivision

inductive Section111_2Employer where
  | governmentOrDepartment
  | governmentAgencyOrBody (personnelAppointedUnderPublicServiceAct : Bool)
  | educationHigherEducationOrHealthAndSocialServicesEmployer (N_0_1Applies : Bool)
  | other
  deriving Repr, DecidableEq

def section111_2IsPublicOrParapublicEmployer : Section111_2Employer → Bool
  | .governmentOrDepartment => true
  | .governmentAgencyOrBody appointed | .educationHigherEducationOrHealthAndSocialServicesEmployer appointed =>
      appointed
  | .other => false

def section111_2IsInstitution (healthAndSocialServicesEmployerUnderN_0_1Section6 : Bool) : Bool :=
  healthAndSocialServicesEmployerUnderN_0_1Section6

end QuebecLaw.LabourCode
