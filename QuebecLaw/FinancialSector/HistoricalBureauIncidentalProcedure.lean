namespace QuebecLaw.FinancialSector.HistoricalBureauIncidentalProcedure

/-- Every rule below uses the original November 2004 Bureau text only. The caller
verifies that edition governs the proceeding. -/
def historicalApplies (date : Nat) (originalEditionGoverns : Prop) : Prop :=
  20041125 ≤ date ∧ date < 20230331 ∧ originalEditionGoverns

def reviewRecordCompliant (daysAfterReceipt : Nat)
    (toSecretariat toApplicant advocateContactDetails decisionAndObservationsTrueCopies
     allLawfullyDisclosableRecordDocumentsTrueCopies : Prop) : Prop :=
  daysAfterReceipt ≤ 30 ∧ toSecretariat ∧ toApplicant ∧ advocateContactDetails ∧
    decisionAndObservationsTrueCopies ∧ allLawfullyDisclosableRecordDocumentsTrueCopies

def acknowledgmentCompliant (receivedApplication sentToApplicantOrAdvocate : Prop) : Prop :=
  receivedApplication → sentToApplicantOrAdvocate

def writtenCommunicationCompliant (fromPartyToBureauOrTribunal sentToOtherParties :
    Prop) : Prop :=
  fromPartyToBureauOrTribunal → sentToOtherParties

def contactChangeCompliant (addressOrPhoneChanged notifiedSecretariatWithoutDelay : Prop) :
    Prop :=
  addressOrPhoneChanged → notifiedSecretariatWithoutDelay

def hearingDateMayBeSet (fileReady emergency imperativeReason : Prop)
    (clearDaysBeforeHearing : Nat) : Prop :=
  fileReady ∧ (emergency ∨ imperativeReason ∨ 2 ≤ clearDaysBeforeHearing)

def hearingNoticeCompliant (sentToPartiesOrAdvocates dateTimePlace rightToCounsel
    warningOfUnexcusedAbsence : Prop) : Prop :=
  sentToPartiesOrAdvocates ∧ dateTimePlace ∧ rightToCounsel ∧ warningOfUnexcusedAbsence

def rollPublicationCompliant (published postponedByBureauInInterestOfMoralsAndPublicOrder :
    Prop) : Prop :=
  published ∨ postponedByBureauInInterestOfMoralsAndPublicOrder

def rollContentsCompliant (membersAndPresider fileNumber partiesAndAdvocates
    proceedingNature hearingDate : Prop) : Prop :=
  membersAndPresider ∧ fileNumber ∧ partiesAndAdvocates ∧ proceedingNature ∧ hearingDate

def representationByAdvocateAvailable (isParty : Prop) : Prop := isParty

def representationByAdvocateRequired (beforeTribunal legalPersonOrEntityWithoutPersonality :
    Prop) : Prop :=
  beforeTribunal ∧ legalPersonOrEntityWithoutPersonality

def appearanceFilingCompliant (signedWrittenAppearance filedWithSecretariat : Prop) : Prop :=
  signedWrittenAppearance ∧ filedWithSecretariat

def wholeMatterRepresentationNotice (designatedInPartyApplicationOrDocument : Prop) : Prop :=
  designatedInPartyApplicationOrDocument

def secretaryCommunicatesDirectlyWithAdvocate (filedAppearance namedByPartyInDocument :
    Prop) : Prop :=
  filedAppearance ∨ namedByPartyInDocument

def mayServeAdvocate (appearedForParty : Prop) : Prop := appearedForParty

def dischargeOrReplacementNoticeCompliant (writtenWithoutDelay toBureauOrTribunal
    toOtherParties : Prop) : Prop :=
  writtenWithoutDelay ∧ toBureauOrTribunal ∧ toOtherParties

def advocateWithdrawalAuthorized (writtenApplicationServedOnDecisionMakerAndOtherParty
    approvedByBureauOrTribunal imposedConditionsMet : Prop) : Prop :=
  writtenApplicationServedOnDecisionMakerAndOtherParty ∧ approvedByBureauOrTribunal ∧
    imposedConditionsMet

def preHearingAmendmentCompliant (beforeHearing copyServed altersAllegationsOrConclusions
    raisesNewFactsDuringProceedings assertsRelatedRightAccruedSinceFiling : Prop) : Prop :=
  beforeHearing ∧ copyServed ∧
    (altersAllegationsOrConclusions ∨ raisesNewFactsDuringProceedings ∨
      assertsRelatedRightAccruedSinceFiling)

def amendmentDuringHearingPermitted (tribunalAuthorizes : Prop) : Prop := tribunalAuthorizes

def addedPartyFilingDate (beforeHearingNewParty : Bool) (originalApplicationServiceDate :
    Option Nat) : Option Nat :=
  if beforeHearingNewParty then originalApplicationServiceDate else none

def amendmentMustBeRefused (deemedUnnecessary deemedContraryToJustice
    entirelyNewAndUnrelated : Prop) : Prop :=
  deemedUnnecessary ∨ deemedContraryToJustice ∨ entirelyNewAndUnrelated

def discontinuanceCompliant (beforeDecision declarationFiled secretaryAndOtherPartyNotified
    madeAtHearingInOtherPartysPresence : Prop) : Prop :=
  beforeDecision ∧ declarationFiled ∧
    (secretaryAndOtherPartyNotified ∨ madeAtHearingInOtherPartysPresence)

def writtenInterventionCompliant (sufficientInterest writtenFiledBeforeHearing
    servedAllPartiesBeforeHearing : Prop) : Prop :=
  sufficientInterest ∧ writtenFiledBeforeHearing ∧ servedAllPartiesBeforeHearing

def oralInterventionAuthorized (oralDuringHearing enteredInMinutes approvedByTribunal
    protectiveConditionsMet : Prop) : Prop :=
  oralDuringHearing ∧ enteredInMinutes ∧ approvedByTribunal ∧ protectiveConditionsMet

def ownInitiativeImpleadingPermitted (interestsMayBeAffected : Prop) : Prop :=
  interestsMayBeAffected

def recusalDisclosureRequired (memberKnowsValidCause : Prop) : Prop := memberKnowsValidCause

def partyRecusalRequestPermitted (partyActsDiligently memberSeized
    seriousGroundsToBelieveCauseExists : Prop) : Prop :=
  partyActsDiligently ∧ memberSeized ∧ seriousGroundsToBelieveCauseExists

end QuebecLaw.FinancialSector.HistoricalBureauIncidentalProcedure
