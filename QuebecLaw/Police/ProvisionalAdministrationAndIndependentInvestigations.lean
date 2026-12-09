namespace QuebecLaw.Police.ProvisionalAdministrationAndIndependentInvestigations

def section276InitialReportComplies
    (filedWithMinisterAsSoonAsPracticable includesDetailedObservationsAndRecommendations : Bool) :
    Bool :=
  filedWithMinisterAsSoonAsPracticable && includesDetailedObservationsAndRecommendations

def section276FinalReportComplies
    (mandateExpired madeFullProvisionalAdministrationReportToMinisterAtExpiry : Bool) : Bool :=
  !mandateExpired || madeFullProvisionalAdministrationReportToMinisterAtExpiry

def section277EmployerBearsProvisionalAdministrationCosts
    (ministerDecidedOtherwise : Bool) : Bool :=
  !ministerDecidedOtherwise

inductive ProvisionalAdministrationMinisterOutcome where
  | liftDirectorSuspensionOnSetConditions
  | orderEmployingMunicipalityToApplySection87
  | recommendMontrealPoliceChiefDismissalUnderCharterSection110
  deriving DecidableEq

def section278OutcomePermitted (outcome : ProvisionalAdministrationMinisterOutcome)
    (ministerExaminedAdministratorReport employingMunicipality montrealPoliceChief : Bool) :
    Bool :=
  ministerExaminedAdministratorReport &&
    match outcome with
    | .liftDirectorSuspensionOnSetConditions => true
    | .orderEmployingMunicipalityToApplySection87 => employingMunicipality && !montrealPoliceChief
    | .recommendMontrealPoliceChiefDismissalUnderCharterSection110 => montrealPoliceChief

def section278MinisterMayEndAppointment (tookAuthorizedSection278Outcome : Bool) : Bool :=
  tookAuthorizedSection278Outcome

def section279PoliceForceInquiryPermitted (ministerOrPersonsDesignatedByMinister : Bool) : Bool :=
  ministerOrPersonsDesignatedByMinister

def section280MunicipalForceInquiryMayBeCommissioned
    (requestByMunicipalityServedOrGroupOfItsCitizens inquiryConcernsMunicipalForce : Bool) : Bool :=
  requestByMunicipalityServedOrGroupOfItsCitizens && inquiryConcernsMunicipalForce

def section281ServiceAdequacyInquiryMayBeCommissioned
    (ministerInitiative requestByRepresentativePoliceAssociationOrGroupOfMunicipalCitizens :
      Bool) : Bool :=
  ministerInitiative || requestByRepresentativePoliceAssociationOrGroupOfMunicipalCitizens

def section282InquiryRefusalNoticeComplies
    (refusedInquiry informedConcernedRequestorInWriting includedReasons : Bool) : Bool :=
  !refusedInquiry || (informedConcernedRequestorInWriting && includedReasons)

def section283InquiryPowersAndImmunity (investigatorUnderDivision : Bool) : Bool :=
  investigatorUnderDivision

def section283ImprisonmentPower : Bool := false

def section284InvestigationReportComplies
    (sentToMinister sentToMunicipalityIfItRequestedInquiry statesObservationsAndRecommendations
      blamesPersonOrRecommendsSanctionsAgainstPerson : Bool) : Bool :=
  sentToMinister && sentToMunicipalityIfItRequestedInquiry && statesObservationsAndRecommendations &&
    !blamesPersonOrRecommendsSanctionsAgainstPerson

def section285MinisterMustDirectCorrection (appropriateToDirectCorrection : Bool) : Bool :=
  appropriateToDirectCorrection

def section285CorrectionPeriodComplies (reasonableTimeAllowed : Bool) : Bool :=
  reasonableTimeAllowed

inductive AllegationReportingAuthority where
  | policeDirector
  | competentSpecialConstableAuthority

def section286MinisterNoticeRequired
    (_authority : AllegationReportingAuthority)
    (criminalAllegationAgainstOfficerOrSpecialConstable
      consultedProsecutionDirector considersFrivolousOrUnfounded : Bool) : Bool :=
  criminalAllegationAgainstOfficerOrSpecialConstable &&
    !(consultedProsecutionDirector && considersFrivolousOrUnfounded)

def section286MinisterNoticeComplies (noticeRequired notifiedMinisterWithoutDelay : Bool) :
    Bool :=
  !noticeRequired || notifiedMinisterWithoutDelay

def section286IndependentBureauNoticeRequired
    (policeDirector allegationOfOfficialDutySexualOffenceAgainstPoliceOfficer : Bool) : Bool :=
  policeDirector && allegationOfOfficialDutySexualOffenceAgainstPoliceOfficer

def section286IndependentBureauNoticeComplies (noticeRequired notifiedBureauWithoutDelay : Bool) :
    Bool :=
  !noticeRequired || notifiedBureauWithoutDelay

inductive FileProgressReporter where
  | policeDirector
  | independentInvestigationsBureau
  | competentSpecialConstableAuthority

def section287InitialProgressNoticeComplies (_reporter : FileProgressReporter)
    (processingFile notifiedMinisterInWriting : Bool) (daysAfterApplicableSection286Notice : Nat) :
    Bool :=
  !processingFile || (notifiedMinisterInWriting && decide (daysAfterApplicableSection286Notice ≤ 45))

def section287SubsequentProgressNoticeComplies
    (processingFile notifiedMinisterInWriting : Bool) (monthsSincePreviousReportingPoint : Nat) :
    Bool :=
  !processingFile || (notifiedMinisterInWriting && decide (monthsSincePreviousReportingPoint ≤ 3))

def section288FileSubmissionRequired
    (fileComplete processedByPoliceDirectorOrCompetentSpecialConstableAuthority : Bool) : Bool :=
  fileComplete && processedByPoliceDirectorOrCompetentSpecialConstableAuthority

def section288SubmissionComplies (submittedToDirectorOfCriminalAndPenalProsecutions : Bool) :
    Bool :=
  submittedToDirectorOfCriminalAndPenalProsecutions

def section289InvestigationOrderPermitted
    (criminalAllegationAgainstPoliceOfficerOrSpecialConstable designatedForceOrPeaceOfficer
      reopening reopeningExpedient : Bool) : Bool :=
  criminalAllegationAgainstPoliceOfficerOrSpecialConstable && designatedForceOrPeaceOfficer &&
    (!reopening || reopeningExpedient)

def section289DefaultInvestigationCostAllocationApplies (concernedPoliceForcesDecidedOtherwise :
    Bool) : Bool :=
  !concernedPoliceForcesDecidedOtherwise

inductive IndependentInvestigationIncident where
  | death
  | seriousInjuryUnderRegulation
  | injuryFromFirearmUsedByPoliceOfficer
  | other
  deriving DecidableEq

def section289_1IncidentInvestigationRequired
    (personIsOnDutyPoliceOfficer duringInterventionOrPoliceCustody : Bool)
    (event : IndependentInvestigationIncident) : Bool :=
  !personIsOnDutyPoliceOfficer && duringInterventionOrPoliceCustody &&
    decide (event ≠ .other)

def section289_1InvestigationPurposeComplies
    (clarifiesEventAndRelatedCircumstances impartial transparent : Bool) : Bool :=
  clarifiesEventAndRelatedCircumstances && impartial && transparent

def section289_1SexualOffenceInvestigationRequired
    (bureauNotifiedOfAllegedDutyRelatedSexualOffenceByOfficer directorConsidersFrivolousOrUnfounded
      directorConsidersProsecutionConsultationNecessary consultedProsecutionDirector : Bool) :
    Bool :=
  bureauNotifiedOfAllegedDutyRelatedSexualOffenceByOfficer &&
    !(directorConsidersFrivolousOrUnfounded &&
      (!directorConsidersProsecutionConsultationNecessary || consultedProsecutionDirector))

def section289_1_1TerminationPermitted
    (investigationConcernsDeathOrSeriousInjury publicConfidenceWouldBeSeverelyUndermined
      directorConvincedInterventionDidNotContribute directorConsidersProsecutionConsultationNecessary
      consultedProsecutionDirector : Bool) : Bool :=
  investigationConcernsDeathOrSeriousInjury && !publicConfidenceWouldBeSeverelyUndermined &&
    directorConvincedInterventionDidNotContribute &&
    (!directorConsidersProsecutionConsultationNecessary || consultedProsecutionDirector)

def section289_1_1BureauMustCompleteOnNewFact
    (informedOfNewFactThatWouldHaveJustifiedCompletionIfKnownInTime : Bool) : Bool :=
  informedOfNewFactThatWouldHaveJustifiedCompletionIfKnownInTime

def section289_2ReportingComplies
    (occurrenceUnderSection289_1 directorNotifiedBureauWithoutDelay
      directorNotifiedOwnForceInternalAffairs : Bool) : Bool :=
  !occurrenceUnderSection289_1 ||
    (directorNotifiedBureauWithoutDelay && directorNotifiedOwnForceInternalAffairs)

def section289_3MinisterMayDirectExceptionalInvestigation
    (exceptionalCase involvesPeaceOfficer relatedToDuties occurrenceUnderSection289_1 : Bool) :
    Bool :=
  exceptionalCase && involvesPeaceOfficer && relatedToDuties && !occurrenceUnderSection289_1

structure IndependentInvestigationFileTransmission where
  sentToProsecutionDirector : Bool
  sentToCoronerIfAppropriate : Bool
  sentToPoliceEthicsCommissionerIfAppropriate : Bool
  sentToForceInternalAffairsIfAppropriate : Bool
  sentToPublicProtectorIfAppropriate : Bool

def section289_3_1FileTransmissionComplies
    (completedSection289_1Or289_3Investigation : Bool)
    (transmission : IndependentInvestigationFileTransmission) : Bool :=
  !completedSection289_1Or289_3Investigation ||
    (transmission.sentToProsecutionDirector && transmission.sentToCoronerIfAppropriate &&
      transmission.sentToPoliceEthicsCommissionerIfAppropriate &&
      transmission.sentToForceInternalAffairsIfAppropriate && transmission.sentToPublicProtectorIfAppropriate)

end QuebecLaw.Police.ProvisionalAdministrationAndIndependentInvestigations
