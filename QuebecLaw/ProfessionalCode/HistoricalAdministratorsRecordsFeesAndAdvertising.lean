namespace QuebecLaw.ProfessionalCode.HistoricalAdministratorsRecordsFeesAndAdvertising

inductive ArchiveEdition where
  | french
  | english

/-- The archived code was replaced on February 27, 2014 by C-26, r. 14.1.
    The applicable point-in-time historical version is separately verified. -/
def historicalApplicability (verifiedVersion : Prop) (date : Nat) : Prop :=
  verifiedVersion ∧ date < 20140227

def confidentialInformationUseProhibited (confidentialUse detrimentalToClient seeksBenefit :
    Prop) : Prop :=
  confidentialUse ∧ detrimentalToClient ∧ seeksBenefit

def secrecyReleasePermitted (clientAuthorizedInWriting orderedByLaw preventiveException : Prop) :
    Prop :=
  clientAuthorizedInWriting ∨ orderedByLaw ∨ preventiveException

def protectiveDisclosurePermitted (violencePrevention reasonableGroundsImminentSeriousDanger
    permittedRecipient necessaryInformation methodAvoidsPrejudicialDelay : Prop) : Prop :=
  violencePrevention ∧ reasonableGroundsImminentSeriousDanger ∧ permittedRecipient ∧
    necessaryInformation ∧ methodAvoidsPrejudicialDelay

def protectiveDisclosureFollowupCompliant (asSoonAsPossible wasOral writtenConfirmation
    fullRecordEntry syndicNoticeWithDetails : Prop) : Prop :=
  asSoonAsPossible ∧ (wasOral → writtenConfirmation) ∧ fullRecordEntry ∧ syndicNoticeWithDetails

def mayRequireProfessionalDomicileAndHours (requestUnder48Or51Or55 : Prop) : Prop :=
  requestUnder48Or51Or55

/-- §§48, 51. Dates are relative days. -/
def accessOrCorrectionResponseTimely (receipt response : Int) : Prop :=
  receipt ≤ response ∧ response ≤ receipt + 30

def accessFeePermitted (copiesOrTranscriptionOrTransmission reasonable priorApproximateNotice :
    Prop) (charged actualCost : Nat) : Prop :=
  copiesOrTranscriptionOrTransmission ∧ reasonable ∧ priorApproximateNotice ∧ charged ≤ actualCost

def accessDenialDocumented (coveredDenial reasonsSentInWriting : Prop) : Prop :=
  coveredDenial ∧ reasonsSentInWriting

/-- §52 cites §51 in French and §56 in English. The trigger's legal
    interpretation is supplied where the French formulation is not selected. -/
def correctionConfirmationRequired : ArchiveEdition → Prop → Prop → Prop
  | .french, grantedSection51Request, _ => grantedSection51Request
  | .english, _, triggerUnderApplicableInterpretation => triggerUnderApplicableInterpretation

def correctionConfirmationCompliant (copyOrCertificateAsApplicable freeOfCharge : Prop) : Prop :=
  copyOrCertificateAsApplicable ∧ freeOfCharge

def thirdPartyCorrectionNoticeCompliant (clientRequestedInWriting allOriginalSourcesAndRecipients
    copyOrCertificateAsApplicable freeOfCharge : Prop) : Prop :=
  clientRequestedInWriting ∧ allOriginalSourcesAndRecipients ∧ copyOrCertificateAsApplicable ∧
    freeOfCharge

def deniedInformationMustBeRetained (accessOrCorrectionDenied legalRecoursesNotExhausted : Prop) :
    Prop :=
  accessOrCorrectionDenied ∧ legalRecoursesNotExhausted

def entrustedDocumentResponseCompliant (writtenClientRequest promptResponse reasonsRecordedIfAny :
    Prop) : Prop :=
  writtenClientRequest ∧ promptResponse ∧ reasonsRecordedIfAny

def feesCompliant (fairAndReasonable warrantedByCircumstances proportionateToServices
    consideredRelevantFactors : Prop) : Prop :=
  fairAndReasonable ∧ warrantedByCircumstances ∧ proportionateToServices ∧ consideredRelevantFactors

def feeDisclosureCompliant (advanceApproximateCost remunerationAndPaymentTerms scopeDisclosed :
    Prop) : Prop :=
  advanceApproximateCost ∧ remunerationAndPaymentTerms ∧ scopeDisclosed

def feeStatementExplained (understandableStatement justification paymentTermsExplained : Prop) :
    Prop :=
  understandableStatement ∧ justification ∧ paymentTermsExplained

def firmBillingCompliant (withinCoveredFirm feesForAdministratorServicesSeparatelyIndicated :
    Prop) : Prop :=
  withinCoveredFirm → feesForAdministratorServicesSeparatelyIndicated

def corporateFeesBelongToCompany (renderedInAndOnBehalfOfCompany contraryAgreement : Prop) : Prop :=
  renderedInAndOnBehalfOfCompany ∧ ¬contraryAgreement

def interestPermitted (clientNotified reasonableRate : Prop) : Prop :=
  clientNotified ∧ reasonableRate

def recoveryProceedingsPermitted (otherAvailableMeansExhausted : Prop) : Prop :=
  otherAvailableMeansExhausted

def outsourcedFeeCollectionCompliant (thirdPartyCollector actsWithTactAndModeration : Prop) :
    Prop :=
  thirdPartyCollector → actsWithTactAndModeration

def discreditingConductProhibited (discreditsProfessionOrOrder discreditsEditionSpecificParty :
    Prop) : Prop :=
  discreditsProfessionOrOrder ∨ discreditsEditionSpecificParty

def falseProfessionalRepresentationProhibited (falseClaimAboutCompetenceAbilitiesRightsOrPowers :
    Prop) : Prop :=
  falseClaimAboutCompetenceAbilitiesRightsOrPowers

def committeeParticipationRequired (boardRequested coveredCommittee ableToParticipate
    exemptionGranted : Prop) : Prop :=
  boardRequested ∧ coveredCommittee ∧ ableToParticipate ∧ ¬exemptionGranted

def oversightResponseCompliant (coveredRequester answeredPromptly : Prop) : Prop :=
  coveredRequester → answeredPromptly

def collegialMisconductProhibited (breachOfTrust abuseOfGoodFaith unfairMethods
    tookCreditForColleaguesWork : Prop) : Prop :=
  breachOfTrust ∨ abuseOfGoodFaith ∨ unfairMethods ∨ tookCreditForColleaguesWork

def cooperationRequired (qualifyingProfessionalConsultation clientAuthorized : Prop) : Prop :=
  qualifyingProfessionalConsultation ∧ clientAuthorized

def reputationHarmingRemarksProhibited (underminesColleaguesCreditIntegrityOrReputation : Prop) :
    Prop :=
  underminesColleaguesCreditIntegrityOrReputation

def professionalDevelopmentCompliant (contributedWithinAbilities soughtToImproveKnowledge :
    Prop) : Prop :=
  contributedWithinAbilities ∧ soughtToImproveKnowledge

/-- The supplied striking-off qualification preserves the difference between
    the French and English wording of §73(12). -/
def firmDignityBreach (professionalPracticeOrInterestInFirm coveredPersonHasQualifyingSanction
    promptlyCeasedLeadership promptlyCeasedVotingAndAttendanceWhereApplicable
    promptlyDisposedOrTransferredVotingSharesWhereApplicable : Prop) : Prop :=
  professionalPracticeOrInterestInFirm ∧ coveredPersonHasQualifyingSanction ∧
    ¬(promptlyCeasedLeadership ∧ promptlyCeasedVotingAndAttendanceWhereApplicable ∧
      promptlyDisposedOrTransferredVotingSharesWhereApplicable)

def dignityBreach (classifiedSection73Conduct : Prop) : Prop := classifiedSection73Conduct

def misleadingAdvertisingProhibited (usesOrAllowsAdvertising falseDeceptiveOrMisleading : Prop) :
    Prop :=
  usesOrAllowsAdvertising ∧ falseDeceptiveOrMisleading

/-- §74 expressly includes incomplete individual advertising in English and
    incomplete firm advertising in both editions. -/
def incompleteAdvertisingProhibited : ArchiveEdition → Prop → Prop → Prop
  | .french, firmAdvertising, incomplete => firmAdvertising ∧ incomplete
  | .english, _, incomplete => incomplete

def advertisedSkillClaimPermitted (assertsSpecificSkill substantiated : Prop) : Prop :=
  assertsSpecificSkill → substantiated

def colleagueDiscreditingAdvertisementProhibited (liableToDenigrateOrDiscreditColleague : Prop) :
    Prop :=
  liableToDenigrateOrDiscreditColleague

def remunerationAdvertisementCompliant (avoidsUnreasonableCommercialCharacter
    fixedPriceAndServiceScope expensesAndPossibleExtrasDisclosed
    reasonablyInformsChoice : Prop) : Prop :=
  avoidsUnreasonableCommercialCharacter ∧ fixedPriceAndServiceScope ∧
    expensesAndPossibleExtrasDisclosed ∧ reasonablyInformsChoice

def priceAdvertisementDurationCompliant (lastPublished validThrough : Int) : Prop :=
  lastPublished + 90 ≤ validThrough

def advertisementRetentionCompliant (withinFiveYears originalCopyKept authorizedRequest
    copyProduced : Prop) : Prop :=
  (withinFiveYears → originalCopyKept) ∧ (authorizedRequest → copyProduced)

def endorsementPermitted (usesEndorsement qualifyingRecognition : Prop) : Prop :=
  usesEndorsement → qualifyingRecognition

def orderGraphicSymbolConforms (matchesOriginalHeldBySecretary : Prop) : Prop :=
  matchesOriginalHeldBySecretary

def orderSymbolAdvertisingCompliant (usedOrderSymbol conformsToOriginal printOrTelevision
    prescribedNoticeDisplayed : Prop) : Prop :=
  (usedOrderSymbol → conformsToOriginal) ∧
    (usedOrderSymbol ∧ printOrTelevision → prescribedNoticeDisplayed)

def firmNamePermitted (misleadingDeceptiveDishonourableOrNumeric usesReservedTitle
    allServicesProvidedByCharteredAdministrators : Prop) : Prop :=
  ¬misleadingDeceptiveDishonourableOrNumeric ∧
    (usesReservedTitle → allServicesProvidedByCharteredAdministrators)

/-- §86 replaces the former codes in R.R.Q., 1981, c. C-26, r. 10 and r. 17. -/
def predecessorsReplaced (historicalCodeApplies : Prop) : Prop := historicalCodeApplies

end QuebecLaw.ProfessionalCode.HistoricalAdministratorsRecordsFeesAndAdvertising
