namespace QuebecLaw.ProfessionalCode.TribunalAppealsAndDisciplinaryNotices

def withinDays (trigger action days : Int) : Prop :=
  trigger ≤ action ∧ action ≤ trigger + days

inductive AppealKind where
  | disciplinary
  | listedAdministrativeDecision

def factumPeriod : AppealKind → Int
  | .disciplinary => 60
  | .listedAdministrativeDecision => 30

/-- §§167 and 182.4. The trigger depends on which party files. -/
def factumFilingCompliant (kind : AppealKind) (trigger filed : Int) (filedOriginal : Prop)
    (copiesFiled : Nat) (copiesProvidedToRequiredParties : Prop) : Prop :=
  withinDays trigger filed (factumPeriod kind) ∧ filedOriginal ∧ copiesFiled = 3 ∧
    copiesProvidedToRequiredParties

def documentaryCopyMayBeAdmitted (copyOrExtract originalUnavailable : Prop) : Prop :=
  copyOrExtract ∧ originalUnavailable

def newEvidenceMayBeAuthorized (exceptionalCircumstances justiceRequires indispensableEvidence
    signedSwornApplication opposingPartyNotified : Prop) : Prop :=
  exceptionalCircumstances ∧ justiceRequires ∧ indispensableEvidence ∧
    signedSwornApplication ∧ opposingPartyNotified

def entitledToAssistanceOrRepresentation (partyToAppeal : Prop) : Prop := partyToAppeal

def hearingDateSetByAuthorizedJudge (chairOrDesignatedJudge : Prop) : Prop :=
  chairOrDesignatedJudge

def priorityHearingAvailable (partyApplied applicationServed chairOrDesigneeApproved : Prop) :
    Prop :=
  partyApplied ∧ applicationServed ∧ chairOrDesigneeApproved

def alternateAppealVenuePermitted (applicationServed tribunalApproved qualifyingDistrict :
    Prop) : Prop :=
  applicationServed ∧ tribunalApproved ∧ qualifyingDistrict

def hearingRestrictionPermitted (moralityOrPublicOrderSupportsRestriction : Prop) : Prop :=
  moralityOrPublicOrderSupportsRestriction

def hearingOrderContempt (validClosedHearingOrDisclosureOrder breachedByActOrOmission : Prop) :
    Prop :=
  validClosedHearingOrDisclosureOrder ∧ breachedByActOrOmission

def importedHearingRuleApplies (sections149Or14901 asAdapted : Prop) : Prop :=
  sections149Or14901 ∧ asAdapted

inductive Disposition where
  | confirms
  | alters
  | quashes

def dispositionAvailable (_disposition : Disposition) (caseProperlyBeforeTribunal : Prop) :
    Prop :=
  caseProperlyBeforeTribunal

def maySubstitutePenalty (listedSection156Penalty tribunalConsidersShouldHaveBeenImposed : Prop) :
    Prop :=
  listedSection156Penalty ∧ tribunalConsidersShouldHaveBeenImposed

/-- §175. Costs against a private complainant require acquittal on every
    count and an abusive, frivolous or clearly unfounded complaint. -/
def privateComplainantCostsPermitted (acquittedOnAllCounts abusiveFrivolousOrClearlyUnfounded :
    Prop) : Prop :=
  acquittedOnAllCounts ∧ abusiveFrivolousOrClearlyUnfounded

def penaltyAfterReversingAcquittalPermitted (foundGuiltyAfterAcquittal partiesOfferedHearing
    listedSection156Penalty : Prop) : Prop :=
  foundGuiltyAfterAcquittal ∧ partiesOfferedHearing ∧ listedSection156Penalty

def decisionFormCompliant (written signedByDecidingJudges conclusionsAndReasons
    includedApplicableDisclosureBan : Prop) : Prop :=
  written ∧ signedByDecidingJudges ∧ conclusionsAndReasons ∧ includedApplicableDisclosureBan

/-- §§177 and 182.7. The appropriate enforcement recipient depends on the appeal route. -/
def finalDecisionServiceTimely (decision service : Int) (servedRequiredRecipients : Prop) : Prop :=
  withinDays decision service 10 ∧ servedRequiredRecipients

def deemedServedAtPronouncement (partyPresentWhenRendered : Prop) : Prop :=
  partyPresentWhenRendered

def finalDecisionEnforceable (servedOnRouteSpecificEnforcementRecipient : Prop) : Prop :=
  servedOnRouteSpecificEnforcementRecipient

def costTaxationNoticeCompliant (properlyServed : Prop) (served taxation : Int) : Prop :=
  properlyServed ∧ served + 5 ≤ taxation

def costRevisionAvailable (timelyWithinThirtyDays servedOpposingParty : Prop) : Prop :=
  timelyWithinThirtyDays ∧ servedOpposingParty

def costsMayBeHomologated (voluntaryPaymentMissing filedBillWithCompetentCourt : Prop) : Prop :=
  voluntaryPaymentMissing ∧ filedBillWithCompetentCourt

def clericalCorrectionAvailable (clericalError tribunalOnOwnInitiative executionStarted
    qualifiedApplicationServed : Prop) : Prop :=
  clericalError ∧
    ((tribunalOnOwnInitiative ∧ ¬executionStarted) ∨ qualifiedApplicationServed)

def decisionRevisionAvailable (materialNewFact qualifyingDefect withinFifteenDays
    partyAppliedForRelief withinSixMonthsOfDecision impossibleToActSooner : Prop) : Prop :=
  (materialNewFact ∨ qualifyingDefect) ∧
    (withinFifteenDays ∨ (partyAppliedForRelief ∧ withinSixMonthsOfDecision ∧ impossibleToActSooner))

def officeDecisionTransmissionTimely (decision transmission : Int) : Prop :=
  withinDays decision transmission 45

def disciplinaryMemberNoticeRequired (listedFinalDecisionOrFollowup : Prop) : Prop :=
  listedFinalDecisionOrFollowup

def disciplinaryNewspaperNoticeRequired (permanentStrikingOffRestrictionOrSuspension
    permitOrSpecialistCertificateRevoked : Prop) : Prop :=
  permanentStrikingOffRestrictionOrSuspension ∨ permitOrSpecialistCertificateRevoked

def publicationToOrderMembersCompliant (publicationSentToEachMember delimitedSpace clearHeading :
    Prop) : Prop :=
  publicationSentToEachMember ∧ delimitedSpace ∧ clearHeading

def disciplinaryAnnualReportCompliant (presentedToBoard summarizesComplaints
    summarizesDismissalsAndConvictions : Prop) : Prop :=
  presentedToBoard ∧ summarizesComplaints ∧ summarizesDismissalsAndConvictions

def officeDisclosurePermitted (listedDecision subjectToDisclosureBan nameOfOrderIncluded : Prop) :
    Prop :=
  listedDecision ∧ ¬subjectToDisclosureBan ∧ nameOfOrderIncluded

def administrativeAppealAvailable (decisionUnderEnumeratedProvision : Prop) : Prop :=
  decisionUnderEnumeratedProvision

def administrativeAppealFilingCompliant (decisionService filed : Int)
    (servedRequiredSecretary detailedGrounds filedAtProperCourtOffice : Prop) : Prop :=
  withinDays decisionService filed 30 ∧ servedRequiredSecretary ∧ detailedGrounds ∧
    filedAtProperCourtOffice

def administrativeRecordTransmissionTimely (appealNotice transmission : Int)
    (boardSecretaryObtainedExtension : Prop) (extendedDeadline : Int) : Prop :=
  appealNotice ≤ transmission ∧
    (transmission ≤ appealNotice + 30 ∨
      (boardSecretaryObtainedExtension ∧ transmission ≤ extendedDeadline))

def administrativeAppealDecisionEnforceable (statutorilyEnforceableDespiteAppeal
    tribunalOrdersOtherwise tribunalOrdersProvisionalExecution : Prop) : Prop :=
  (statutorilyEnforceableDespiteAppeal ∧ ¬tribunalOrdersOtherwise) ∨
    (¬statutorilyEnforceableDespiteAppeal ∧ tribunalOrdersProvisionalExecution)

def administrativeAlternateDistrictEligible (professionalDomicile nonmemberAppellantDomicile :
    Prop) : Prop :=
  professionalDomicile ∨ nonmemberAppellantDomicile

def costsMayBeAwarded (costsConnectedToStatutoryHearingExpenses : Prop) : Prop :=
  costsConnectedToStatutoryHearingExpenses

def administrativeOfficeTransmissionRequired (permanentStrikingOffRestrictionOrSuspension
    decisionOrApplicableFollowup : Prop) : Prop :=
  permanentStrikingOffRestrictionOrSuspension ∧ decisionOrApplicableFollowup

end QuebecLaw.ProfessionalCode.TribunalAppealsAndDisciplinaryNotices
