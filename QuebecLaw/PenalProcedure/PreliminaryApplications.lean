namespace QuebecLaw.PenalProcedure.PreliminaryApplications

/-- Article 168.1. Bar on applications in deemed-uncontested proceedings. -/
def preliminaryApplicationAllowed (deemedUncontestedUnderArticle163SecondParagraph : Prop) : Prop :=
  ¬ deemedUncontestedUnderArticle163SecondParagraph

/-- Article 169. Forum, service and filing. -/
def preliminaryApplicationFormalitiesComply (authorizedBeforeTrialOrAtTrialForum deemedNotGuiltyProsecutorSpecialForum noticeServedOrBothPresent noticeFiled defendantNoticeSentWithPleaToDesignatedPlace : Prop) : Prop :=
  (authorizedBeforeTrialOrAtTrialForum ∨ deemedNotGuiltyProsecutorSpecialForum) ∧ ((noticeServedOrBothPresent ∧ noticeFiled) ∨ defendantNoticeSentWithPleaToDesignatedPlace)

/-- Article 170. Discretion to set a new trial date. -/
def newTrialDateMayBeSet (judgeSeizedOfApplication needForNewDate : Prop) : Prop :=
  judgeSeizedOfApplication ∧ needForNewDate

/-- Article 171. Exceptions to prohibition on decision deferral. -/
def deferralUntilAfterTrialAllowed (article184Paragraph8 applicationMadeDuringTrialUnderArticle184 : Prop) : Prop :=
  article184Paragraph8 ∨ applicationMadeDuringTrialUnderArticle184

/-- Article 172. Discretionary costs for avoidably late applications. -/
def lateApplicationCostsMayBeAwarded (madeAfterTrialDateNoticeOrTrialStart couldHaveAppliedEarlier causedUnnecessaryWitnessAttendance : Prop) : Prop :=
  madeAfterTrialDateNoticeOrTrialStart ∧ couldHaveAppliedEarlier ∧ causedUnnecessaryWitnessAttendance

/-- Article 173. Costs on dismissal. -/
def dismissalCostsMayBeAwarded (applicationDismissed dilatory clearlyUnfounded : Prop) : Prop :=
  applicationDismissed ∧ (dilatory ∨ clearlyUnfounded)

/-- Article 174. Eight listed preliminary applications. -/
def listedPreliminaryApplication (recordTransfer districtChange particulars countAmendment statementAmendment countSeparationOrJoinder defendantSeparateTrial dismissal : Prop) : Prop :=
  recordTransfer ∨ districtChange ∨ particulars ∨ countAmendment ∨ statementAmendment ∨ countSeparationOrJoinder ∨ defendantSeparateTrial ∨ dismissal

/-- Article 175. Mandatory transfer of record. -/
def recordTransferRequired (partyApplied judgeSeizedLacksTrialJurisdiction : Prop) : Prop :=
  partyApplied ∧ judgeSeizedLacksTrialJurisdiction

/-- Article 176. Discretionary district transfer. -/
def otherDistrictTrialMayBeOrdered (partyApplied interestsOfJustice : Prop) : Prop :=
  partyApplied ∧ interestsOfJustice

/-- Article 177. Trial in defendant’s district of residence. -/
def residenceDistrictTransferRequired (defendantApplied forResidenceDistrict competentJudgeInResidenceDistrict servesInterestsOfJustice witnessCostsConsidered priorNoticeServedOnOriginatingClerk : Prop) : Prop :=
  defendantApplied ∧ forResidenceDistrict ∧ competentJudgeInResidenceDistrict ∧ servesInterestsOfJustice ∧ witnessCostsConsidered ∧ priorNoticeServedOnOriginatingClerk

/-- Article 178. Order for further details. -/
def particularsMustBeOrdered (defendantApplied particularsNecessaryForNoticeAndFullDefence : Prop) : Prop :=
  defendantApplied ∧ particularsNecessaryForNoticeAndFullDefence

/-- Article 179. Count amendment and substitution limits. -/
def countAmendmentMustBeAllowed (prosecutorApplied addsDetailOrCorrectsIrregularity noInjustice substitutesDefendant substitutesOffence : Prop) : Prop :=
  prosecutorApplied ∧ addsDetailOrCorrectsIrregularity ∧ noInjustice ∧ ¬ substitutesDefendant ∧ ¬ substitutesOffence

/-- Article 180. Amendment unrelated to the count. -/
def statementAmendmentMustBeAllowed (partyApplied clarifiesDetailOrCorrectsIrregularity unrelatedToCount : Prop) : Prop :=
  partyApplied ∧ clarifiesDetailOrCorrectsIrregularity ∧ unrelatedToCount

/-- Article 180.1. Fine reduction without prior notice. -/
def fineReductionMayBeOrdered (fineRequestedAboveMinimum prosecutorApplied competentJudgeInAuthorizedDistrict : Prop) : Prop :=
  fineRequestedAboveMinimum ∧ prosecutorApplied ∧ competentJudgeInAuthorizedDistrict

/-- Article 181. Separate trials of counts. -/
def separateCountsMayBeTried (defendantApplied multipleCountsInOneStatement interestsOfJustice : Prop) : Prop :=
  defendantApplied ∧ multipleCountsInOneStatement ∧ interestsOfJustice

/-- Article 182. Joint trial of counts. -/
def jointCountsMayBeTried (partyApplied separateStatementsAgainstSameDefendant interestsOfJustice : Prop) : Prop :=
  partyApplied ∧ separateStatementsAgainstSameDefendant ∧ interestsOfJustice

/-- Article 183. Separate trial for joint defendant. -/
def separateDefendantTrialMayBeOrdered (jointlyAccusedDefendantApplied sameOffence noticeToAllParties interestsOfJustice : Prop) : Prop :=
  jointlyAccusedDefendantApplied ∧ sameOffence ∧ noticeToAllParties ∧ interestsOfJustice

/-- Article 184. Dismissal and correction precedence. -/
def countDismissalRequired (defendantApplied statutoryGroundEstablished correctionWithoutInjusticeAndWithoutSubstitutionAvailable : Prop) : Prop :=
  defendantApplied ∧ statutoryGroundEstablished ∧ ¬ correctionWithoutInjusticeAndWithoutSubstitutionAvailable

/-- The numbered grounds listed in the first paragraph of article 184. -/
inductive DismissalGround where
  | priorAcquittalConvictionOrJeopardy
  | prescribed
  | immuneFromProsecution
  | issuerNotAuthorized
  | prosecutorNotAuthorized
  | multipleOffencesOutsideArticle155Exception
  | noOffenceUnderLawAtTimeOfFacts
  | creatingProvisionInapplicableInvalidOrInoperative
  | adaptationProgramCompletedForCount
  | adaptationProgramPartiallyCompletedAndContinuationUnjust
  deriving DecidableEq

/-- Article 184. An available correction without injustice or substitution takes precedence. -/
def correctionRequiredInsteadOfDismissal (qualifyingDefendantApplication establishedGround
    correctionAvailable noInjustice substitutesDefendantOrOffence : Prop) : Prop :=
  qualifyingDefendantApplication ∧ establishedGround ∧ correctionAvailable ∧ noInjustice ∧
    ¬ substitutesDefendantOrOffence

/-- Article 184.1. Guarded future power to record details or amendments in minutes. -/
def minutesRecordingMayBeAllowed (verifiedCommencement qualifyingDetailsOrAmendment : Prop) : Prop :=
  verifiedCommencement ∧ qualifyingDetailsOrAmendment

/-- Article 185. Reinstitution after specified dismissal grounds. -/
def newProceedingsMayBeInstituted (dismissedForIssuerOrProsecutorAuthority eligibleProsecutor sameOffence prescribed : Prop) : Prop :=
  dismissedForIssuerOrProsecutorAuthority ∧ eligibleProsecutor ∧ sameOffence ∧ ¬ prescribed

/-- Article 186. Costs ceiling after immediate guilty plea. -/
def immediatePleaCostCeilingComplies (guiltyPleaImmediatelyAfterDetailsOrAmendment : Prop) (actualCosts timelyPleaCosts : Nat) : Prop :=
  guiltyPleaImmediatelyAfterDetailsOrAmendment → actualCosts ≤ timelyPleaCosts

/-- Article 186.1. Case management appointment. -/
def caseManagementJudgeMayBeDesignated (interestsOfJustice authorizedChiefOrDesignee : Prop) : Prop :=
  interestsOfJustice ∧ authorizedChiefOrDesignee

/-- Article 186.2. Case management judge may try same case. -/
def priorManagementDecisionDoesNotPrecludeTrial (sameCaseManagementJudge priorDecisionInManagementCapacity : Prop) : Prop :=
  sameCaseManagementJudge ∧ priorDecisionInManagementCapacity

/-- Article 186.3. Joint hearing for shared preliminary issues. -/
def jointIssueHearingMayBeOrdered (interestsOfJustice authorizedChiefOrDesignee eligibleIssueRaisedOrAnticipatedInMultipleProceedings : Prop) : Prop :=
  interestsOfJustice ∧ authorizedChiefOrDesignee ∧ eligibleIssueRaisedOrAnticipatedInMultipleProceedings

/-- Article 186.4. Binding effect and interests-of-justice exception. -/
def caseManagementDecisionBinding (decisionUnderDivision contraryToInterestsOfJustice : Prop) : Prop :=
  decisionUnderDivision ∧ ¬ contraryToInterestsOfJustice

end QuebecLaw.PenalProcedure.PreliminaryApplications
