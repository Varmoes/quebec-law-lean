namespace QuebecLaw.FinancialSector.TribunalHearingAndEvidence

def splitPermitted (advisableToProtectPartiesRights : Prop) : Prop :=
  advisableToProtectPartiesRights

def interventionPermitted (writtenRequest sufficientInterest : Prop) : Prop :=
  writtenRequest ∧ sufficientInterest

def impleadingPermitted (interestsMayBeAffectedByDecision : Prop) : Prop :=
  interestsMayBeAffectedByDecision

/-- Section 41 continues a multi-member hearing with the remaining members. -/
def selfRecusalSuspends (memberRecuses anotherMemberRemains replacementAppointed : Prop) :
    Prop :=
  memberRecuses ∧ ¬ anotherMemberRemains ∧ ¬ replacementAppointed

def recusalMotionCompliant (writtenFacts writtenGrounds : Prop) : Prop :=
  writtenFacts ∧ writtenGrounds

def filedRecusalSuspends (motionFiled presidentOrDesignateRuled : Prop) : Prop :=
  motionFiled ∧ ¬ presidentOrDesignateRuled

def withdrawalCompliant (priorProceedingNotified writtenNoticeFiled otherPartiesNotified
    oralAtHearing : Prop) : Prop :=
  (priorProceedingNotified ∧ writtenNoticeFiled ∧ otherPartiesNotified) ∨ oralAtHearing

def amendedPleadingAfterDiscontinuanceCompliant (allPartiesNotified filed clearlyShowsChanges :
    Prop) : Prop :=
  allPartiesNotified ∧ filed ∧ clearlyShowsChanges

def hearingLocationCompliant (practiceChamber remote atHeadOffice : Prop) : Prop :=
  (practiceChamber → remote) ∧ (remote ∨ atHeadOffice)

def remoteWitnessCompliant (appropriateMeans identified heardLive seenLive
    submissionsOpportunity tribunalAuthorizedWithoutImage : Prop) : Prop :=
  appropriateMeans ∧ identified ∧ heardLive ∧
    (seenLive ∨ (submissionsOpportunity ∧ tribunalAuthorizedWithoutImage))

def standingRequired (addressesTribunalOrWitness permissionToRemainSeated remote : Prop) :
    Prop :=
  addressesTribunalOrWitness ∧ ¬ permissionToRemainSeated ∧ ¬ remote

def hearingAttendanceCompliant (suitablyDressed dignifiedRespectful nonDisruptive : Prop) :
    Prop :=
  suitablyDressed ∧ dignifiedRespectful ∧ nonDisruptive

def tribunalRecordingPermitted (appropriateMeans : Prop) : Prop := appropriateMeans

def attendeeSoundRecordingPermitted (journalistStatusProved tribunalProhibits : Prop) :
    Prop :=
  journalistStatusProved ∧ ¬ tribunalProhibits

def attendeeRecordingRestrictions (recordsImages broadcastsSoundOrImages : Prop) : Prop :=
  ¬ recordsImages ∧ ¬ broadcastsSoundOrImages

def partyTranscriptCompliant (officialStenographer partyPays tribunalGetsFreeTechnicalCopy :
    Prop) : Prop :=
  officialStenographer ∧ partyPays ∧ tribunalGetsFreeTechnicalCopy

def interpreterCertificationCompliant (certifiedInterpreterNeeded swornCorrectTranslation :
    Prop) : Prop :=
  certifiedInterpreterNeeded → swornCorrectTranslation

def hearingDocumentServiceCompliant (sentToOtherParties sentToTribunal : Prop) : Prop :=
  sentToOtherParties ∧ sentToTribunal

def writtenClarificationCompliant (writingRequired filedWrittenResponseWithinSetPeriod :
    Prop) : Prop :=
  writingRequired → filedWrittenResponseWithinSetPeriod

def supportingDocumentMayBeOrdered (usefulToAnalyzeEvidence : Prop) : Prop :=
  usefulToAnalyzeEvidence

def planOfArgumentCompliant (summarizesArguments referencesEvidence referencesAuthorities :
    Prop) : Prop :=
  summarizesArguments ∧ referencesEvidence ∧ referencesAuthorities

inductive MinutesEntry where
  | recordNumber | startAndEndDatesAndTimes | tribunalMembersOrAssessors | partiesAndLawyers
  | clerk | certifiedInterpreter | witnesses | technologyUsed | hearingSteps | exhibitsAndEvidence
  | incidentsAndObjections | undertakingsAndDueDates | admissionsAndAgreements
  | ordersAndDecisions | advisementDate | otherUsefulInformation

def minutesCompliant (applicable included : MinutesEntry → Prop) : Prop :=
  ∀ entry, applicable entry → included entry

def subpoenaCompliant (signedByMemberOrPartyLawyer notifiedAtPartyExpense : Prop)
    (daysBeforeAppearance : Nat) (urgent tribunalShortened shorteningDecisionEnclosed :
      Prop) : Prop :=
  signedByMemberOrPartyLawyer ∧ notifiedAtPartyExpense ∧
    (10 ≤ daysBeforeAppearance ∨ (urgent ∧ tribunalShortened)) ∧
    (tribunalShortened → shorteningDecisionEnclosed)

def mayHaveChosenCounsel (calledToTestify : Prop) : Prop := calledToTestify

def witnessOpeningCompliant (swearsTruth thenStatesNameAndAddress : Prop) : Prop :=
  swearsTruth ∧ thenStatesNameAndAddress

def attendeeMustAnswer (presentAtHearing requiredToTestify : Prop) : Prop :=
  presentAtHearing ∧ requiredToTestify

def witnessExclusionPermitted (forProperAdministrationOfJustice : Prop) : Prop :=
  forProperAdministrationOfJustice

def expertDisclosureCompliant (reportAndResumeNotifiedAndFiled : Prop)
    (orderedDate : Option Nat) (filingDate daysBeforeHearing : Nat) : Prop :=
  reportAndResumeNotifiedAndFiled ∧
    (match orderedDate with
     | some setDate => filingDate = setDate
     | none => 30 ≤ daysBeforeHearing)

def jointExpertTribunalDecisionRequired (jointExpertEvidence allListedTermsAgreed : Prop) :
    Prop :=
  jointExpertEvidence ∧ ¬ allListedTermsAgreed

def expertOathCompliant (primaryDutyToEnlighten objective impartial thorough : Prop) :
    Prop :=
  primaryDutyToEnlighten ∧ objective ∧ impartial ∧ thorough

def applicantPresentsFirst (reviewOfBodyDecision : Prop) : Prop := ¬ reviewOfBodyDecision

def reviewOrderCompliant (tribunalDetermines processConsidered hearingAndContestationConsidered
    naturalJusticeAndEquityConsidered reconstructableRecordConsidered : Prop) : Prop :=
  tribunalDetermines ∧ processConsidered ∧ hearingAndContestationConsidered ∧
    naturalJusticeAndEquityConsidered ∧ reconstructableRecordConsidered

def priorCommunicationConditionSatisfied (required priorCommunicationCompliant : Prop) :
    Prop :=
  required → priorCommunicationCompliant

def hearsayAdmissible (naturalJusticeRespected reasonableReliabilityAssurance : Prop) :
    Prop :=
  naturalJusticeRespected ∧ reasonableReliabilityAssurance

/-- Section 66 does not make the ordinary civil evidence rules binding as such. -/
def ordinaryCivilEvidenceRulesBindingAsSuch : Bool := false

def quebecLawJudicialNoticeRequired (inForceInQuebec : Prop) : Prop := inForceInQuebec

def instrumentPleadingRequired (publishedInGazette otherwiseLegallyPublished : Prop) : Prop :=
  ¬ (publishedInGazette ∨ otherwiseLegallyPublished)

def otherLawJudicialNoticePermitted (otherProvinceTerritoryOrForeignState
    withinTribunalJurisdiction : Prop) : Prop :=
  otherProvinceTerritoryOrForeignState ∧ withinTribunalJurisdiction

def specializedInformationNoticePermitted (generallyRecognized withinSpecialty : Prop) :
    Prop :=
  generallyRecognized ∧ withinSpecialty

def evidenceTransferPermitted (alreadyAdduced tribunalAuthorizes : Prop) : Prop :=
  alreadyAdduced ∧ tribunalAuthorizes

def decisionTransmissionCompliant (sentToParties counselApplicable sentToCounsel
    usesRecordedLastMailingOrEmailAddress : Prop) : Prop :=
  sentToParties ∧ (counselApplicable → sentToCounsel) ∧ usesRecordedLastMailingOrEmailAddress

def absenceDecisionNotificationCompliant (section115_1SecondParagraphDecision
    pleadingEnclosed notifyingPartyActsAtTribunalRequest proofFiledWithoutDelay : Prop) :
    Prop :=
  (section115_1SecondParagraphDecision → pleadingEnclosed ∧
    (notifyingPartyActsAtTribunalRequest → proofFiledWithoutDelay))

def commencementDate : Nat := 20230331

def rulesInForceOn (date : Nat) : Prop := commencementDate ≤ date

def transitionalRulesApply (date : Nat) (pendingAtCommencement : Prop) : Prop :=
  rulesInForceOn date ∧ pendingAtCommencement

def replacedPreviousRulesOn (date : Nat) : Prop := rulesInForceOn date

end QuebecLaw.FinancialSector.TribunalHearingAndEvidence
