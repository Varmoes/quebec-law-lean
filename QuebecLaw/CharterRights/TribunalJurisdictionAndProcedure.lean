namespace QuebecLaw.CharterRights

inductive CharterTribunalApplicationGround where
  | section80
  | section81
  | section82
  | section88
  | section90
  | section91
  | other
  deriving DecidableEq

/-- Section 111. Operating requirements of the enumerated remedies remain separate. -/
def charterTribunalHasJurisdiction (ground : CharterTribunalApplicationGround) : Bool :=
  ground != .other

def charterTribunalApplicationStanding
    (ground : CharterTribunalApplicationGround)
    (commissionInitiates complainantSubstitutedUnderSection84
      applicantPreviouslyOrderedToImplementProgram : Bool) : Bool :=
  charterTribunalHasJurisdiction ground &&
    (commissionInitiates || complainantSubstitutedUnderSection84 ||
      (ground == .section91 && applicantPreviouslyOrderedToImplementProgram))

inductive EqualAccessTribunalApplicationGround where
  | section6
  | section18
  | section19
  | other
  deriving DecidableEq

/-- Section 111.1, referring to A-2.01. -/
def tribunalHasPublicBodyEqualAccessJurisdiction
    (ground : EqualAccessTribunalApplicationGround) : Bool :=
  ground != .other

def publicBodyEqualAccessApplicationStanding
    (ground : EqualAccessTribunalApplicationGround)
    (commissionOrMemberInitiates disagreementOnNewFactsWarrantingProgramChange : Bool) : Bool :=
  tribunalHasPublicBodyEqualAccessJurisdiction ground &&
    (commissionOrMemberInitiates ||
      (ground == .section19 && disagreementOnNewFactsWarrantingProgramChange))

/-- Section 112. Institutional powers apply in performance of functions. -/
def tribunalHoldsInquiryCommissionerPower (inPerformanceOfFunctions imprisonment : Bool) : Bool :=
  inPerformanceOfFunctions && !imprisonment

def tribunalHasInquiryCommissionerImmunity (inPerformanceOfFunctions : Bool) : Bool :=
  inPerformanceOfFunctions

/-- Section 113. Civil procedure is adapted as required. -/
def tribunalMayUseCivilProcedureToFillRegulatoryGap
    (noApplicableTribunalRegulation measureNeededForFunctions : Bool) : Bool :=
  noApplicableTribunalRegulation && measureNeededForFunctions

def tribunalMayPrescribeActOrFormalityInParticularCase
    (caseSubmitted noApplicableProvision actCouldBePrescribedByRegulation : Bool) : Bool :=
  caseSubmitted && noApplicableProvision && actCouldBePrescribedByRegulation

/-- Section 114. An application during a hearing may bypass writing and notification. -/
def charterTribunalApplicationFormPermitted
    (madeDuringHearing written notifiedUnderCivilProcedureRules : Bool) : Bool :=
  madeDuringHearing || (written && notifiedUnderCivilProcedureRules)

def tribunalMayAuthorizeModeOfNotification (civilProcedureRequiresAuthorization : Bool) : Bool :=
  civilProcedureRequiresAuthorization

def charterTribunalFilingVenue
    (courtOfQuebecOffice relevantPersonHasDomicile domicileMatches
      residenceOrPrincipalBusinessEstablishmentMatches : Bool) : Bool :=
  courtOfQuebecOffice &&
    (if relevantPersonHasDomicile then domicileMatches
      else residenceOrPrincipalBusinessEstablishmentMatches)

def charterTribunalOriginatingApplicationMeetsSection114
    (noticeAccompanies prescribedContentsInBoth servedDefendant servedOtherPartiesAsApplicable :
      Bool) : Bool :=
  noticeAccompanies && prescribedContentsInBoth && servedDefendant && servedOtherPartiesAsApplicable

inductive CharterTribunalResponse where
  | defence (prescribedContents : Bool)
  | otherPartyObservations (written : Bool)

/-- Section 115. The extension must be authorized in the interests of justice. -/
def charterTribunalResponseMeetsSection115
    (response : CharterTribunalResponse) (daysFromService : Nat)
    (notifiedAllPartiesAsApplicable interestsOfJusticeExtensionGrantedAndMet : Bool) : Bool :=
  notifiedAllPartiesAsApplicable &&
    (decide (daysFromService ≤ 45) || interestsOfJusticeExtensionGrantedAndMet) &&
    match response with
    | .defence contents | .otherPartyObservations contents => contents

inductive CharterTribunalPartyByLaw where
  | commission
  | victimOrGroupOfVictims
  | complainant
  | interestedPersonOrOrganizationServed
  | subjectOfActualOrProposedAffirmativeActionProgram

/-- Section 116. -/
def tribunalPartyByLawMayIntervene (_role : CharterTribunalPartyByLaw) (beforeExecution : Bool) :
    Bool :=
  beforeExecution

def otherPersonGroupOrOrganizationMayBecomeTribunalParty
    (beforeExecution tribunalFindsSufficientInterest : Bool) : Bool :=
  beforeExecution && tribunalFindsSufficientInterest

def admittedIntervenorMayTakeRestrictedEvidenceStep
    (tribunalGrantedLeaveForThatStep : Bool) : Bool :=
  tribunalGrantedLeaveForThatStep

/-- Section 117. -/
def charterTribunalApplicationMayBeAmended
    (beforeDecision prescribedSafeguardsMet entirelyNewAndUnrelated partiesConsent : Bool) :
    Bool :=
  beforeDecision && prescribedSafeguardsMet && (!entirelyNewAndUnrelated || partiesConsent)

/-- Section 118. The request goes to the president, who decides or refers it to a judge. -/
def charterTribunalPartyMayRequestRecusation
    (beforeHearing beforeDecision diligenceShown addressedToPresident : Bool) : Bool :=
  addressedToPresident && (beforeHearing || (beforeDecision && diligenceShown))

def tribunalMemberMustFileRecusationDeclaration (knowsValidGroundAppliesToSelf : Bool) : Bool :=
  knowsValidGroundAppliesToSelf

/-- Section 119. Default hearing district is the district of filing. -/
def tribunalHearingInDifferentDistrictAuthorized
    (presidentOrPresidingMemberDecided publicInterestRequires partiesInterestsRequire : Bool) :
    Bool :=
  presidentOrPresidingMemberDecided && publicInterestRequires && partiesInterestsRequire

structure CharterTribunalHearingNotice where
  writtenAndSentToPartyAndCounsel : Bool
  givesPurposeAndHearingDetails : Bool
  explainsCounselAndWrittenOption : Bool
  explainsInCameraOrNondisclosureRequest : Bool
  explainsTribunalPowerDespiteDefault : Bool

/-- Section 120. Evaluate for each party, allowing waiver. -/
def CharterTribunalHearingNotice.meetsSection120 (notice : CharterTribunalHearingNotice)
    (partyWaived section104SecondParagraphApplication : Bool) (daysBeforeHearing : Nat) : Bool :=
  partyWaived ||
    (notice.writtenAndSentToPartyAndCounsel && notice.givesPurposeAndHearingDetails &&
      notice.explainsCounselAndWrittenOption && notice.explainsInCameraOrNondisclosureRequest &&
      notice.explainsTribunalPowerDespiteDefault &&
      decide ((if section104SecondParagraphApplication then 1 else 10) ≤ daysBeforeHearing))

/-- Section 121. The Tribunal may act on its own initiative or on request. -/
def tribunalMayRestrictInformationDisclosure
    (generalInterestOrPublicOrder protectsSourceOrPersonsRightsAndFreedoms : Bool) : Bool :=
  generalInterestOrPublicOrder && protectsSourceOrPersonsRightsAndFreedoms

/-- Section 122. Default includes nonappearance, refusal to be heard or failure
    to present required written observations. -/
def tribunalMayProceedDespiteDefault
    (dulyNotified defaulted validExcuseForAbsenceProvided : Bool) : Bool :=
  dulyNotified && defaulted && !validExcuseForAbsenceProvided

def tribunalMustPostponeForValidExcuse (absentPartyOrCounselProvidedValidExcuse : Bool) : Bool :=
  absentPartyOrCounselProvidedValidExcuse

/-- Section 123. Civil evidence rules bind the Tribunal to the extent specified in this Part. -/
def charterTribunalEvidenceAdmissibilityConditionsMet
    (useful relevant generalPrinciplesOfJusticeRespected applicableSpecialEvidenceRulesMet : Bool) :
    Bool :=
  useful && relevant && generalPrinciplesOfJusticeRespected && applicableSpecialEvidenceRulesMet

/-- Section 124. -/
def tribunalDepositionsMustBeRecorded (partiesExpresslyWaivedRecording : Bool) : Bool :=
  !partiesExpresslyWaivedRecording

/-- Section 125. -/
def tribunalDecisionMeetsWritingAndFilingRequirements
    (written filedWhereApplicationFiled includesOperativePart
      includesApplicableDisclosureRestrictionsAndReasons : Bool) : Bool :=
  written && filedWhereApplicationFiled && includesOperativePart &&
    includesApplicableDisclosureRestrictionsAndReasons

def tribunalDecisionCopyOrExtractAvailable
    (applicantPays applicableDisclosureRestrictionsRespected : Bool) : Bool :=
  applicantPays && applicableDisclosureRestrictionsRespected

/-- Section 126. -/
def tribunalMayAwardOrApportionCosts (finalDecision : Bool) : Bool := finalDecision

/-- Section 127. -/
def tribunalMayInformallyCorrectClericalError
    (clericalWritingOrCalculationError decisionExecuted decisionAppealed : Bool) : Bool :=
  clericalWritingOrCalculationError && !decisionExecuted && !decisionAppealed

inductive CharterTribunalRevisionGround where
  | newlyDiscoveredFact (mightHaveJustifiedDifferentDecision : Bool)
  | interestedPersonUnableToBeHeard (sufficientReasons : Bool)
  | substantiveOrProceduralDefect (likelyInvalidatesDecision sameJudgeHeardApplication : Bool)

/-- Section 128. The same-judge limitation attaches to the defect route. -/
def tribunalMayReviseOrRevokeDecision
    (ground : CharterTribunalRevisionGround) (decisionExecuted decisionAppealed : Bool) : Bool :=
  !decisionExecuted && !decisionAppealed && match ground with
    | .newlyDiscoveredFact material | .interestedPersonUnableToBeHeard material => material
    | .substantiveOrProceduralDefect serious sameJudge => serious && !sameJudge

/-- Section 129. Presence of party or counsel when rendered constitutes notification. -/
def tribunalDecisionDeemedNotifiedWhenRendered (partyOrCounselPresent : Bool) : Bool :=
  partyOrCounselPresent

def clerkMustNotifyTribunalFinalDecisionOnFiling
    (finalDecisionFiled recipientIsPartyOrSection116PartyByLaw : Bool) : Bool :=
  finalDecisionFiled && recipientIsPartyOrSection116PartyByLaw

end QuebecLaw.CharterRights
