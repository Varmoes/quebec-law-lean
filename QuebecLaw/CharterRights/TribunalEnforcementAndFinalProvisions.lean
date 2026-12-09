namespace QuebecLaw.CharterRights

inductive TribunalMoneyDecisionEnforcement where
  | courtOfQuebecFiling (filingDay : Nat)
  | superiorCourtHomologation (homologationDay : Nat)

def section130MoneyDecisionEnforceableFrom
    (competentCourt : Bool) (route : TribunalMoneyDecisionEnforcement) : Option Nat :=
  if competentCourt then
    match route with
    | .courtOfQuebecFiling day | .superiorCourtHomologation day => some day
  else none

def section130SuperiorCourtHomologationRequirements
    (certifiedCopy filedByClerkOfCourtOfQuebecDistrictWhereDecisionFiled
      filedInProperSuperiorCourtDistrict : Bool) : Bool :=
  certifiedCopy && filedByClerkOfCourtOfQuebecDistrictWhereDecisionFiled &&
    filedInProperSuperiorCourtDistrict

inductive HomologationDistrictBasis where
  | domicile
  | residence
  | principalBusinessEstablishment

def section130HomologationDistrictEligible (basis : HomologationDistrictBasis)
    (domicileAvailable chosenDistrictMatchesBasis : Bool) : Bool :=
  chosenDistrictMatchesBasis &&
    match basis with
    | .domicile => domicileAvailable
    | .residence | .principalBusinessEstablishment => !domicileAvailable

inductive TribunalProvisionalExecutionOrder where
  | uponNotification
  | laterDay (day : Nat)

def section130OtherFinalDecisionEnforceableFrom (appealExpiryDay notificationDay : Nat)
    (provisionalOrder : Option TribunalProvisionalExecutionOrder) : Nat :=
  match provisionalOrder with
  | none => appealExpiryDay
  | some .uponNotification => notificationDay
  | some (.laterDay day) => day

def section130OtherDecisionExecutable
    (decisionNotified appellateTribunalOrderedOtherwise : Bool) : Bool :=
  decisionNotified && !appellateTribunalOrderedOtherwise

def section131OrdinaryContemptGround
    (failedToComply dulyNotified requiresSuperiorCourtHomologation : Bool) : Bool :=
  failedToComply && dulyNotified && !requiresSuperiorCourtHomologation

inductive TribunalContemptSanctionBasis where
  | ordinaryNoncompliance
  | section121DisclosurePublicationOrReleaseBreach

def section131FineCapDollars : TribunalContemptSanctionBasis → Nat
  | .ordinaryNoncompliance => 50000
  | .section121DisclosurePublicationOrReleaseBreach => 5000

def section131SanctionWithinCaps (basis : TribunalContemptSanctionBasis)
    (fineDollars : Nat) (imprisonmentNoMoreThanOneYear : Bool) : Bool :=
  decide (fineDollars ≤ section131FineCapDollars basis) && imprisonmentNoMoreThanOneYear

def section131DamagesClaimPreserved (contemptSanctionImposed : Bool) : Bool :=
  contemptSanctionImposed

def section132AppealAvailable (tribunalDecisionFinal leaveByCourtOfAppealJudge : Bool) : Bool :=
  tribunalDecisionFinal && leaveByCourtOfAppealJudge

def section133CivilProcedureAppealRulesApply
    (appealUnderChapter section85ProvidesOtherwise : Bool) : Bool :=
  appealUnderChapter && !section85ProvidesOtherwise

inductive CharterPenalOffence where
  | contraventionSections10Through19Or48FirstParagraph
  | unauthorizedDisclosureByCommissionMemberMandataryOrPersonnel
  | obstructionOrAttemptAgainstProtectedCommissionActorActingInDuties
  | breachOfPartFourOrSection99DisclosurePublicationOrReleaseRestriction
  | reprisalsOrAttemptUnderSection82

def section134OffenceGroundRecognized (_ground : CharterPenalOffence) : Bool := true

inductive LegalPersonParticipantRole where
  | officer
  | director
  | employee
  | representative

inductive OffenceParticipationAction where
  | prescribed
  | authorized
  | consented
  | acquiesced
  | participated

def section135DeemedPartyToOffence (_role : LegalPersonParticipantRole)
    (_action : OffenceParticipationAction) (legalPersonCommittedSection134Offence
      _legalPersonProsecutedOrFoundGuilty : Bool) : Bool :=
  legalPersonCommittedSection134Offence

def section136CommissionMayInstitutePenalProceedings (offenceUnderCharter : Bool) : Bool :=
  offenceUnderCharter

def section136CostsBelongToCommission
    (commissionInstitutedProceedings defendantTransmittedCostsWithPlea : Bool) : Bool :=
  commissionInstitutedProceedings && defendantTransmittedCostsWithPlea

def section138MinisterOfJusticeAdministersCharter : Bool := true

structure CommissionOathCommitments where
  swornAndDeclarantIdentified : Bool
  dutiesPerformedHonestlyImpartiallyAndJustly : Bool
  considerationLimitedToWhatLawAllows : Bool
  noUnauthorizedDisclosureOfInformationOrDocumentsLearnedInOffice : Bool

def scheduleOneOathCommitmentsSatisfied (facts : CommissionOathCommitments) : Bool :=
  facts.swornAndDeclarantIdentified && facts.dutiesPerformedHonestlyImpartiallyAndJustly &&
    facts.considerationLimitedToWhatLawAllows &&
    facts.noUnauthorizedDisclosureOfInformationOrDocumentsLearnedInOffice

structure TribunalOathCommitments where
  swornAndDeclarantIdentified : Bool
  dutiesAndPowersExercisedFaithfullyImpartiallyHonestlyAndIndependently : Bool
  actsToBestOfKnowledgeAndAbilities : Bool
  noUnauthorizedDisclosureOfInformationOrDocumentsLearnedInOffice : Bool

def scheduleTwoOathCommitmentsSatisfied (facts : TribunalOathCommitments) : Bool :=
  facts.swornAndDeclarantIdentified &&
    facts.dutiesAndPowersExercisedFaithfullyImpartiallyHonestlyAndIndependently &&
    facts.actsToBestOfKnowledgeAndAbilities &&
    facts.noUnauthorizedDisclosureOfInformationOrDocumentsLearnedInOffice

/-- Applies to the former 1975 chapter 6 as in force on December 31, 1977.
Exceptions are section numbers in that enactment. -/
def repealScheduleRepealsFormerProvision
    (inFormerChapterAsInForceOnDecember31_1977 revisedChapterC12InForce : Bool)
    (formerSectionNumber : Nat) : Bool :=
  inFormerChapterAsInForceOnDecember31_1977 && revisedChapterC12InForce &&
    !([90, 95, 98, 100].contains formerSectionNumber)

end QuebecLaw.CharterRights
