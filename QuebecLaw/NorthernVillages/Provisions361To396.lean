namespace QuebecLaw.NorthernVillages.Provisions361To396

-- Sections 303–314
def directorGeneralDemandWithinScope (requiredOfficerInformation policeHeadConsidersItDisclosesInvestigationRecord :
    Prop) : Prop :=
  requiredOfficerInformation ∧ ¬ policeHeadConsidersItDisclosesInvestigationRecord

def executiveOfficerCommunicationsComply (communicationBetweenCommitteeAndOfficers
    routedThroughDirectorGeneral : Prop) : Prop :=
  communicationBetweenCommitteeAndOfficers → routedThroughDirectorGeneral

def secretaryRecordsCustody (regionalGovernmentProperty depositedFiledAndPreserved : Prop) : Prop :=
  regionalGovernmentProperty ∨ depositedFiledAndPreserved

def secretaryMinutesComply (attendedMeetings recordedInProperRegisters amendmentOrRepeal
    datedMarginalNote : Prop) : Prop :=
  attendedMeetings ∧ recordedInProperRegisters ∧ (amendmentOrRepeal → datedMarginalNote)

def regionalMinutesEvidence (minutesApproved properPresidingOfficerSigned secretarySigned : Prop) :
    Prop :=
  minutesApproved ∧ properPresidingOfficerSigned ∧ secretarySigned

def certifiedRegionalRecordEvidence (emanatesFromRegionalGovernment inItsRecords
    secretaryOrAccessOfficerCertified : Prop) : Prop :=
  emanatesFromRegionalGovernment ∧ inItsRecords ∧ secretaryOrAccessOfficerCertified

def contractsAndGovernmentAgreementsSigned (secretarySigned executiveChairSigned : Prop) : Prop :=
  secretarySigned ∧ executiveChairSigned

def archiveCopyOrExtractDue (requested archivalDocument : Prop) : Prop := requested ∧ archivalDocument

def treasuryDirectionComplies (treasurerDirectsDepartment : Prop) : Prop := treasurerDirectsDepartment

def treasurerSecurityMayBeRequired (regionalGovernmentEmploysAsTreasurer deemsNecessary : Prop) :
    Prop :=
  regionalGovernmentEmploysAsTreasurer ∧ deemsNecessary

def treasuryCollectionDepositComplies (receiptsCollected legallyConstitutedDepositoryDesignated
    otherLegalRulesMet retainedUntilLawfulUseOrCouncilDisposition : Prop) : Prop :=
  receiptsCollected ∧ legallyConstitutedDepositoryDesignated ∧ otherLegalRulesMet ∧
    retainedUntilLawfulUseOrCouncilDisposition

/-- The fallback condition is supplied separately because the French and
    English archived editions use different connectives. -/
def regionalFinancialInstrumentSignaturesComply (fallbackApplicable treasurerSigned chairSigned
    secretarySigned : Prop) : Prop :=
  treasurerSigned ∧ (fallbackApplicable → secretarySigned) ∧ (¬ fallbackApplicable → chairSigned)

def regionalTreasurerPaymentGate (amountDue councilOrExecutiveResolution : Prop) : Prop :=
  amountDue ∧ councilOrExecutiveResolution

def regionalAccountingComplies (dateOrderedReceiptsAndExpenditures identifyCounterparties
    vouchersRetainedProducedAndArchived authorizedAccountingFormOrSystem : Prop) : Prop :=
  dateOrderedReceiptsAndExpenditures ∧ identifyCounterparties ∧ vouchersRetainedProducedAndArchived ∧
    authorizedAccountingFormOrSystem

def fiscalYearReturnComplies (daysAfterYearEnd : Nat)
    (sentToMinister requiredContents : Prop) : Prop :=
  daysAfterYearEnd ≤ 30 ∧ sentToMinister ∧ requiredContents

def ministerRequestedReturnDue (ministerRequested : Prop) : Prop := ministerRequested

-- Sections 315–320
def regionalNoticeFormComplies (isPublic written : Prop) : Prop := isPublic → written

def regionalNoticeDeliveryComplies (publicNotice writtenSpecialNotice deliveredByGiver
    postedAtRegionalAndAllMunicipalOffices : Prop) : Prop :=
  (publicNotice → postedAtRegionalAndAllMunicipalOffices) ∧
    (writtenSpecialNotice → deliveredByGiver ∨ postedAtRegionalAndAllMunicipalOffices)

def regionalWrittenNoticeContentsComply (attested givenByOfficerOrCouncillor namesGovernment
    senderDetails addressees placeAndTime objectOfNotice appearanceDetails : Prop) : Prop :=
  attested ∧ (givenByOfficerOrCouncillor → namesGovernment) ∧ senderDetails ∧ addressees ∧
    placeAndTime ∧ objectOfNotice ∧ appearanceDetails

def regionalWrittenNoticeArchived (originalAndCertificate filedByGiverAtRegionalOffice : Prop) :
    Prop :=
  originalAndCertificate ∧ filedByGiverAtRegionalOffice

def regionalPostingCertificateComplies (giverIdentificationAndSignature deliveryOrPostingMethod
    placeDayHour onOriginalOrAnnex : Prop) : Prop :=
  giverIdentificationAndSignature ∧ deliveryOrPostingMethod ∧ placeDayHour ∧ onOriginalOrAnnex

def contestedOralNoticeProofComplies (specialVerbal contested giverAffirmsAndStatesObject : Prop) :
    Prop :=
  specialVerbal → contested → giverAffirmsAndStatesObject

def regionalDecisionPostingComplies (coveredDecision postedAsPublicNotice : Prop) : Prop :=
  coveredDecision → postedAsPublicNotice

-- Sections 321–330
def regionalResolutionRequired (lawfulAdministrativePower mustUseOrdinanceOrBylaw : Prop) : Prop :=
  lawfulAdministrativePower ∧ ¬ mustUseOrdinanceOrBylaw

def draftOrdinanceMeetingNoticeComplies (executiveProposed ordinanceCopySentWithConvocation :
    Prop) : Prop :=
  executiveProposed → ordinanceCopySentWithConvocation

def regionalOrdinanceOriginalAuthentic (speakerSigned secretarySigned : Prop) : Prop :=
  speakerSigned ∧ secretarySigned

def ordinancePublicationApprovalComplies (approvalRequired prerequisiteApprovalsObtained
    signedDatedCertificatePartOfOriginal : Prop) : Prop :=
  approvalRequired → prerequisiteApprovalsObtained ∧ signedDatedCertificatePartOfOriginal

def ordinanceRegisterComplies (enteredInFull postingDateIndicatedBySecretary : Prop) : Prop :=
  enteredInFull ∧ postingDateIndicatedBySecretary

def ordinancePublicationTriggersCommencement (published overrideByLawOrOrdinance : Prop) : Prop :=
  published ∧ ¬ overrideByLawOrOrdinance

def ordinancePublicationComplies (elapsedDays : Nat)
    (authorizedAdditionalPeriodMet requiredNoticeContents signedAndPosted : Prop) : Prop :=
  (elapsedDays ≤ 30 ∨ authorizedAdditionalPeriodMet) ∧ requiredNoticeContents ∧ signedAndPosted

def deferredOrdinanceRepublicationComplies (daysBeforeCommencement : Nat)
    (deferred postedAgain : Prop) : Prop :=
  deferred → 15 ≤ daysBeforeCommencement ∧ postedAgain

def ordinanceRemainsExecutory (inForce replaced repealed annulled expired : Prop) : Prop :=
  inForce ∧ ¬ (replaced ∨ repealed ∨ annulled ∨ expired)

def ordinanceChangeProcedureComplies (anotherOrdinance originallySubmittedForApprovals
    approvedInSameManner : Prop) : Prop :=
  anotherOrdinance ∧ (originallySubmittedForApprovals → approvedInSameManner)

def regionalFineWithinCap (dollars : Nat) (ministerFixedHigherCap : Option Nat) : Prop :=
  dollars ≤ ministerFixedHigherCap.getD 500

def regionalPermitSanctionAvailable (convictedForOrdinanceBreach permitLicenceOrCertificateUnderOrdinance
    isConstructionOrSubdivisionPermit : Prop) : Prop :=
  convictedForOrdinanceBreach ∧ permitLicenceOrCertificateUnderOrdinance ∧
    ¬ isConstructionOrSubdivisionPermit

-- Sections 334–337
def regionalGovernmentMayProsecute (offenceUnderActOrRegionalOrder : Prop) : Prop :=
  offenceUnderActOrRegionalOrder

def finesBelongToRegionalGovernment (regionalGovernmentInstitutedProceeding : Prop) : Prop :=
  regionalGovernmentInstitutedProceeding

def repeatedOrdinanceBreachCourtApplicationComplies (voterOrMunicipalityWithinTerritory
    repeatedBreach regionalGovernmentServed allegedBreacherApplicable allegedBreacherServed : Prop) :
    Prop :=
  voterOrMunicipalityWithinTerritory ∧ repeatedBreach ∧ regionalGovernmentServed ∧
    (allegedBreacherApplicable → allegedBreacherServed)

def councilOrdinancePassageSuffices (councilPassed exceptionProvided : Prop) : Prop :=
  councilPassed ∧ ¬ exceptionProvided

end QuebecLaw.NorthernVillages.Provisions361To396
