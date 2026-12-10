namespace QuebecLaw.NorthernVillages.Provisions145To180

-- Sections 132–144
def councilEnactmentPostingComplies (councilEnactmentOrProceeding postedAsPublicNotice : Prop) :
    Prop :=
  councilEnactmentOrProceeding → postedAsPublicNotice

def resolutionProcedureRequired (withinMunicipalAuthority requiresBylaw : Prop) : Prop :=
  withinMunicipalAuthority ∧ ¬ requiresBylaw

def councilQuestionSubmissionComplies (councilInitiative discretionaryCouncilQuestion
    definedByResolution currentRollElectors adaptedPollProcedure : Prop) : Prop :=
  councilInitiative ∧ discretionaryCouncilQuestion ∧ definedByResolution ∧
    currentRollElectors ∧ adaptedPollProcedure

def bylawNoticeAndSittingComply (noticeDate passageDate : Nat)
    (noticeGivenAtSitting bylawReadAndPassedAtLaterSitting : Prop) : Prop :=
  noticeDate < passageDate ∧ noticeGivenAtSitting ∧ bylawReadAndPassedAtLaterSitting

def bylawOriginalAuthentic (mayorOrPresidingOfficerSigned secretaryTreasurerSigned : Prop) : Prop :=
  mayorOrPresidingOfficerSigned ∧ secretaryTreasurerSigned

def approvalBeforePublicationAndCommencementComplies (approvalRequired priorApproval
    dualSignedDatedApprovalCertificatePartOfOriginal : Prop) : Prop :=
  approvalRequired → priorApproval ∧ dualSignedDatedApprovalCertificatePartOfOriginal

def bylawRegisterComplies (enteredInFull mayorSigned secretaryTreasurerCountersigned
    dateOfPostingIndicated : Prop) : Prop :=
  enteredInFull ∧ mayorSigned ∧ secretaryTreasurerCountersigned ∧ dateOfPostingIndicated

def publicationTriggersDefaultCommencement (published statuteSetsAlternateRule
    bylawSetsAlternateRule : Prop) : Prop :=
  published ∧ ¬ (statuteSetsAlternateRule ∨ bylawSetsAlternateRule)

def bylawFirstPublicationComplies (elapsedDays : Nat)
    (noticeContentsComplete signedAndPosted approvalDatesAndFactsIncludedIfRequired : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ noticeContentsComplete ∧ signedAndPosted ∧ approvalDatesAndFactsIncludedIfRequired

def deferredBylawRepublicationComplies (daysBeforeStatedCommencement : Nat)
    (commencementDeferred postedAgain : Prop) : Prop :=
  commencementDeferred → 15 ≤ daysBeforeStatedCommencement ∧ postedAgain

def bylawRemainsInForce (initiallyInForce replaced repealed annulled expired : Prop) : Prop :=
  initiallyInForce ∧ ¬ (replaced ∨ repealed ∨ annulled ∨ expired)

def bylawChangeProcedureComplies (anotherBylaw priorRequiredApprovals
    approvedInSameManner : Prop) : Prop :=
  anotherBylaw ∧ (priorRequiredApprovals → approvedInSameManner)

def publishedBylawTreatedAsPublicLaw (passedAndPublished councilHasTerritorialJurisdiction : Prop) :
    Prop :=
  passedAndPublished ∧ councilHasTerritorialJurisdiction

def certifiedBylawCopyAdmissible (dulyEnacted signedCertifiedByEligibleOfficial : Prop) : Prop :=
  dulyEnacted ∧ signedCertifiedByEligibleOfficial

-- Sections 145–152
def bylawFineWithinCap (dollars : Nat) (ministerFixedHigherCap : Option Nat) : Prop :=
  dollars ≤ ministerFixedHigherCap.getD 300

def permitSanctionAvailable (convictedForBylawBreach coveredMunicipalPermitLicenceOrCertificate
    constructionOrSubdivisionPermit : Prop) : Prop :=
  convictedForBylawBreach ∧ coveredMunicipalPermitLicenceOrCertificate ∧
    ¬ constructionOrSubdivisionPermit

def municipalityMayProsecute (offenceUnderActOrMunicipalBylaw : Prop) : Prop :=
  offenceUnderActOrMunicipalBylaw

def municipalFinesBelongToMunicipality (municipalityInstitutedProceeding : Prop) : Prop :=
  municipalityInstitutedProceeding

def correctionNoticeEligible (elector repeatedOrContinuousBylawBreach : Prop) : Prop :=
  elector ∧ repeatedOrContinuousBylawBreach

def regionalWrittenSuggestionComplies (daysAfterFiling : Nat)
    (written appropriateRecipientsSentCopy : Prop) : Prop :=
  daysAfterFiling ≤ 60 ∧ written ∧ appropriateRecipientsSentCopy

/-- The common 90-day threshold precedes the court route, while 120 days is
    the outer deadline for service. The facts measure from filing the notice. -/
def afterInterventionServiceComplies (daysAfterFiling : Nat)
    (electorConsidersInterventionUnsuccessful servedAllRequiredRecipients : Prop) : Prop :=
  90 ≤ daysAfterFiling ∧ daysAfterFiling ≤ 120 ∧ electorConsidersInterventionUnsuccessful ∧
    servedAllRequiredRecipients

def councilEnactmentSuffices (councilEnacted actRequiresAdditionalApproval : Prop) : Prop :=
  councilEnacted ∧ ¬ actRequiresAdditionalApproval

-- Sections 153–160
def electoralApprovalPollComplies (electorApprovalNeeded electionProvisionsAppliedWhereCompatible :
    Prop) : Prop :=
  electorApprovalNeeded → electionProvisionsAppliedWhereCompatible

def bylawPollOpeningAndNoticeComply (daysAfterPassage noticeDaysBeforePoll : Nat) : Prop :=
  daysAfterPassage ≤ 90 ∧ 15 ≤ noticeDaysBeforePoll

def onCurrentRollMayVote (electorOnCurrentElectoralList : Prop) : Prop :=
  electorOnCurrentElectoralList

def referendumBallotComplies (bylawNumberAndObjectPresent yesNoSpaces prescribedCrossMark : Prop) :
    Prop :=
  bylawNumberAndObjectPresent ∧ yesNoSpaces ∧ prescribedCrossMark

def defaultElectorApproval (yesVotes noVotes : Nat) (mayorBreaksTieInFavour : Prop) : Prop :=
  noVotes < yesVotes ∨ (yesVotes = noVotes ∧ mayorBreaksTieInFavour)

def otherApprovalReferralComplies (otherApprovalRequired electorsApprovalRequired electorsApproved
    certifiedSupportingDocsSentToProperRecipient : Prop) : Prop :=
  otherApprovalRequired →
    (electorsApprovalRequired → electorsApproved) ∧ certifiedSupportingDocsSentToProperRecipient

def outsideApprovalCanBeGranted (approverSatisfiedRequiredFormalitiesFulfilled : Prop) : Prop :=
  approverSatisfiedRequiredFormalitiesFulfilled

def outsideApprovalMakesEnforceable (approvedScope inForce : Prop) : Prop := approvedScope ∧ inForce

def bylawCopyToRegionalGovernmentComplies (councilPassed promptlyTransmitted : Prop) : Prop :=
  councilPassed → promptlyTransmitted

-- Sections 161–166.1
def electorQuashingNoticeComplies (monthsAfterComingIntoForce : Nat)
    (elector illegalityGround clearReasons bylawCopy filedWithRegionalGovernment : Prop) : Prop :=
  monthsAfterComingIntoForce ≤ 3 ∧ elector ∧ illegalityGround ∧ clearReasons ∧ bylawCopy ∧
    filedWithRegionalGovernment

def regionalQuashingResponseComplies (daysAfterFiling : Nat)
    (metElectorAndMunicipality investigated writtenSuggestion copiesToBoth : Prop) : Prop :=
  metElectorAndMunicipality ∧ investigated ∧
    regionalWrittenSuggestionComplies daysAfterFiling writtenSuggestion copiesToBoth

def superiorCourtQuashingRouteComplies (daysAfterFiling : Nat)
    (electorConsidersInterventionUnsuccessful servedMunicipalityAndRegionalGovernment : Prop) :
    Prop :=
  afterInterventionServiceComplies daysAfterFiling electorConsidersInterventionUnsuccessful
    servedMunicipalityAndRegionalGovernment

def quashedBylawCeases (judgmentQuashes hasReachedJudgmentDate : Prop) : Prop :=
  judgmentQuashes ∧ hasReachedJudgmentDate

def municipalitySolelyResponsible (quashedBylaw damageOrActionArisesFromEnforcement : Prop) : Prop :=
  quashedBylaw ∧ damageOrActionArisesFromEnforcement

def adaptedQuashingDivisionApplies (rollResolutionOtherMunicipalEnactmentOrOfficerAct : Prop) :
    Prop :=
  rollResolutionOtherMunicipalEnactmentOrOfficerAct

def generalMunicipalBylawPower (territorialPublicPurpose consistentWithCanadianQuebecAndSpecialLaw
    consistentWithRegionalOrdinancesInJointMatters : Prop) : Prop :=
  territorialPublicPurpose ∧ consistentWithCanadianQuebecAndSpecialLaw ∧
    consistentWithRegionalOrdinancesInJointMatters

def municipalChargeApportionmentAvailable (taxOrCompensationUnderListedProvision : Prop) : Prop :=
  taxOrCompensationUnderListedProvision

def ownerLiableForFullApportionedChargePeriod (eligibleApportionedCharge expiredFiscalYearPortion
    immovableWasUnoccupied : Prop) : Prop :=
  eligibleApportionedCharge ∧ expiredFiscalYearPortion ∧ immovableWasUnoccupied

end QuebecLaw.NorthernVillages.Provisions145To180
