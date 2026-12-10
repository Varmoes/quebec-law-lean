import Std

namespace QuebecLaw.FinancialSector.TribunalRulesFilingAndIncidents

/-- Original E-6.1, r. 0.3, sections 1–37, effective 2023-03-31 under s. 74. -/
def rulesApply (beforeFinancialMarketsAdministrativeTribunal : Prop) : Prop :=
  beforeFinancialMarketsAdministrativeTribunal

def passesNonPublicOrderDefectThreshold
    (differentRuleProvides : Prop) (remediedWhenPossible : Prop) : Prop :=
  differentRuleProvides ∨ ¬ remediedWhenPossible

def procedureProportionate (toNature toComplexity toPurpose : Prop) : Prop :=
  toNature ∧ toComplexity ∧ toPurpose

/-- Section 4. Dates are consecutive day indices. The caller supplies the statutory
holiday calendar and the first subsequent working day when needed. -/
def periodExpiryDay (firstDay duration nextWorkingDay : Nat) (lastDayHoliday : Bool) : Nat :=
  if lastDayHoliday then nextWorkingDay else firstDay + duration

def writtenCommunicationComplies (sentToOtherParties includesRecordNumber : Prop) : Prop :=
  sentToOtherParties ∧ includesRecordNumber

def contactInformationComplies (addressGiven emailGiven telephoneGiven
    changesReportedPromptlyInWriting : Prop) : Prop :=
  addressGiven ∧ emailGiven ∧ telephoneGiven ∧ changesReportedPromptlyInWriting

def filingMethodEligible (compatibleWithTribunalTechnology : Prop) : Prop :=
  compatibleWithTribunalTechnology

/-- Section 8. `receiptMinute` counts minutes from midnight. -/
def deemedFilingDay (receivedDay nextWorkingDay receiptMinute : Nat) : Nat :=
  if 990 < receiptMinute then nextWorkingDay else receivedDay

def preHearingDisclosureTimely (daysBeforeHearing : Nat) (urgent
    tribunalVariedTimingForProperAdministration : Prop) : Prop :=
  2 ≤ daysBeforeHearing ∨ urgent ∨ tribunalVariedTimingForProperAdministration

def preHearingDisclosureComplies (timely copiesSentToOtherPartiesAndTribunal
    proofOfNoticeToOtherPartiesFiled : Prop) : Prop :=
  timely ∧ copiesSentToOtherPartiesAndTribunal ∧ proofOfNoticeToOtherPartiesFiled

def mayRemoveFiledEvidence (tribunalPermission : Prop) : Prop := tribunalPermission

/-- Section 11. Proof and any mandatory means apply to ordinary notification.
Acknowledging or admitting receipt independently creates deemed notification. -/
def notificationValid (acknowledgedOrAdmittedReceipt suitableMeans proofDeliveredOrSent
    respectsMandatoryMeans technological unrepresented consent tribunalOrdered : Prop) : Prop :=
  acknowledgedOrAdmittedReceipt ∨
    (suitableMeans ∧ proofDeliveredOrSent ∧ respectsMandatoryMeans ∧
      ((technological ∧ unrepresented) → consent ∨ tribunalOrdered))

def proofOfNotificationComplies (filedWithTribunal : Prop) : Prop := filedWithTribunal

def pleadingNotificationComplies (notifiedOtherPartiesOrCounsel exemptFromOtherPartiesNotice
    originating sentToPartiesByBailiffOrRegisteredMail notifiedAuthority : Prop) : Prop :=
  notifiedAuthority ∧ (notifiedOtherPartiesOrCounsel ∨ exemptFromOtherPartiesNotice) ∧
    ((originating ∧ ¬ exemptFromOtherPartiesNotice) → sentToPartiesByBailiffOrRegisteredMail)

def alternateNotificationAuthorized (circumstancesRequire informalRequest
    tribunalAuthorizedMeansOrHours : Prop) : Prop :=
  circumstancesRequire ∧ informalRequest ∧ tribunalAuthorizedMeansOrHours

/-- Section 15. The absence-of-party exception is specific to Practice Chamber routing. -/
def applicationPresentationComplies (daysBeforePresentation : Nat)
    (submittedToPracticeChamber urgent absenceUnderSection115_1 differentProvision
      tribunalExceptionForProperAdministration documentsFiled feesPaid : Prop) : Prop :=
  (submittedToPracticeChamber ∨ urgent ∨ absenceUnderSection115_1 ∨ differentProvision ∨
    tribunalExceptionForProperAdministration) ∧ documentsFiled ∧ feesPaid ∧
    (2 ≤ daysBeforePresentation ∨ urgent ∨ differentProvision ∨
      tribunalExceptionForProperAdministration)

def pleadingFormComplies (inWriting identifiesAuthorBySignature : Prop) : Prop :=
  inWriting ∧ identifiesAuthorBySignature

def oralIncidentalApplicationPermitted
    (incidental tribunalAuthorizedForProperAdministration : Prop) : Prop :=
  incidental ∧ tribunalAuthorizedForProperAdministration

def originatingContentsComply (applicantAndApplicableCounselContacts otherPartiesNamesAddresses
    factsAndReasons evidenceReferences applicableProvisions conclusions exhibitList : Prop) : Prop :=
  applicantAndApplicableCounselContacts ∧ otherPartiesNamesAddresses ∧ factsAndReasons ∧
    evidenceReferences ∧ applicableProvisions ∧ conclusions ∧ exhibitList

def reviewApplicationAttachmentsComply (timely copyOfDecisionAttached : Prop) : Prop :=
  timely ∧ copyOfDecisionAttached

def preferenceRequestComplies (substantiated : Prop) : Prop := substantiated

def selfRegulatoryApplicationComplies (prescribedForm requestForDocumentOrInformationCopy
    subpoenaCopy proofOfSubpoenaNotice applicableMinutesAttached : Prop) : Prop :=
  prescribedForm ∧ applicableMinutesAttached ∧
    (requestForDocumentOrInformationCopy ∨ (subpoenaCopy ∧ proofOfSubpoenaNotice))

def practiceChamberListingRequired (section115_1NoticeReceived fifteenDayPeriodExpired : Prop) :
    Prop := section115_1NoticeReceived ∧ fifteenDayPeriodExpired

def absentPartyApplicationComplies (affidavitSupportsAllegedFacts : Prop) : Prop :=
  affidavitSupportsAllegedFacts

def reviewRecordFiledTimely (daysAfterApplicationReceipt : Nat)
    (copyOfDecisionAndAllRelatedDocumentsFiled : Prop) : Prop :=
  daysAfterApplicationReceipt ≤ 30 ∧ copyOfDecisionAndAllRelatedDocumentsFiled

def readyForHearingDate (recordReady : Prop) : Prop := recordReady

def preHearingConferenceFormComplies (daysBeforeConference : Nat)
    (prescribedFormFiled jointlyCompleted signedByPartiesOrCounsel : Prop) : Prop :=
  2 ≤ daysBeforeConference ∧ prescribedFormFiled ∧ jointlyCompleted ∧ signedByPartiesOrCounsel

def witnessListAndSummaryMayBeRequired (tribunalDirectedParty : Prop) : Prop :=
  tribunalDirectedParty

def postponementRequestComplies (written filedAsSoonAsPossible otherPartiesNotified
    orallyAllowedWhereCircumstancesWarrant : Prop) : Prop :=
  (written ∧ filedAsSoonAsPossible ∧ otherPartiesNotified) ∨
    orallyAllowedWhereCircumstancesWarrant

def requestedPostponementAvailable (seriousGrounds interestsOfJusticeRequire : Prop) : Prop :=
  seriousGrounds ∧ interestsOfJusticeRequire

def partyMayBeRepresentedByLawyer (isParty : Prop) : Prop := isParty

def lawyerRepresentationConfirmed (designationInPleading writtenConfirmation
    recordNumber counselContactDetails : Prop) : Prop :=
  designationInPleading ∨ (writtenConfirmation ∧ recordNumber ∧ counselContactDetails)

def counselRoutingComplies (represented routedToLawyer : Prop) : Prop :=
  represented → routedToLawyer

def revocationNoticeComplies (prompt written sentToTribunalAndOtherParties
    applicableReplacementIdentified : Prop) : Prop :=
  prompt ∧ written ∧ sentToTribunalAndOtherParties ∧ applicableReplacementIdentified

def counselWithdrawalPermitted (hearingDateSet notifiedPartyOtherPartiesAndTribunal
    includedLatestKnownClientEmailAndPhone tribunalAuthorized : Prop) : Prop :=
  (hearingDateSet ∧ tribunalAuthorized) ∨
    (¬ hearingDateSet ∧ notifiedPartyOtherPartiesAndTribunal ∧
      includedLatestKnownClientEmailAndPhone)

inductive PreHearingAmendmentPurpose where
  | reviseAllegationsOrConclusions | invokeNewFacts | assertRightAccruedSinceNotice

def preHearingAmendmentFiledProperly (_purpose : PreHearingAmendmentPurpose)
    (notifiedOtherParties filedWithTribunal : Prop) : Prop :=
  notifiedOtherParties ∧ filedWithTribunal

def amendmentDuringHearingAuthorized (tribunalAuthorized : Prop) : Prop := tribunalAuthorized

inductive CorrectablePleadingError where
  | clerical | form | expression | calculation

def addedPartyOriginalPleadingFilingDay (noticeDay : Option Nat) : Option Nat := noticeDay

def amendmentProhibited (contraryToInterestsOfJustice delaysProceeding
    entirelyNewUnrelatedApplication : Prop) : Prop :=
  contraryToInterestsOfJustice ∨ delaysProceeding ∨ entirelyNewUnrelatedApplication

end QuebecLaw.FinancialSector.TribunalRulesFilingAndIncidents
