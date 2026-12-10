namespace QuebecLaw.PenalProcedure.SuperiorCourtAppeal

/-- Section 266. Defined classes of first-instance judgments in this chapter. -/
def firstInstanceJudgment
    (acquittalOrConvictionWithRelatedSentenceOrOrder countDismissed judicialStay : Prop)
    (retractionApplicationDisposition unfitnessDetermination listedSeizedPropertyDisposition : Prop) : Prop :=
  acquittalOrConvictionWithRelatedSentenceOrOrder ∨ countDismissed ∨ judicialStay ∨ retractionApplicationDisposition ∨ unfitnessDetermination ∨ listedSeizedPropertyDisposition

/-- Section 267. Single notice for combined grounds. -/
def combinedAppealNotice
    (includesSentenceOrOrder includesConvictionOrAcquittal sameNotice : Prop) : Prop :=
  includesSentenceOrOrder ∧ includesConvictionOrAcquittal → sameNotice

/-- Section 268. Eligible first-instance appellants. -/
def firstAppealStanding
    (defendant prosecutor attorneyGeneral : Prop)
    (directorOfCriminalAndPenalProsecutions : Prop) : Prop :=
  defendant ∨ prosecutor ∨ attorneyGeneral ∨ directorOfCriminalAndPenalProsecutions

/-- Section 269. Payment or compliance alone does not waive first appeal. -/
def complianceAloneIsNotWaiver
    (paidFineOrComplied soleAssertedGround : Prop) : Prop :=
  paidFineOrComplied ∧ soleAssertedGround

/-- Section 270. Ordinary and alternative Superior Court district. -/
def superiorCourtAppealVenue
    (districtOfJudgment coveredTransferDistrictCase districtOfInstitution : Prop) : Prop :=
  districtOfJudgment ∨ (coveredTransferDistrictCase ∧ districtOfInstitution)

/-- Section 271. Ordinary deadline and judge-set alternative. -/
def firstAppealTiming
    (daysSinceJudgment : Nat)
    (writtenApplication eligibleSuperiorCourtJudgeFixedTime withinTimeFixed : Prop) : Prop :=
  daysSinceJudgment ≤ 30 ∨ (writtenApplication ∧ eligibleSuperiorCourtJudgeFixedTime ∧ withinTimeFixed)

/-- Section 272. Filing, notice contents and proof of service. -/
def firstAppealNotice
    (filedAtSuperiorCourt statesGroundsAndRelief meetsCourtRules : Prop)
    (proofOfRespondentServiceAttached : Prop) : Prop :=
  filedAtSuperiorCourt ∧ statesGroundsAndRelief ∧ meetsCourtRules ∧ proofOfRespondentServiceAttached

/-- Section 273. Clerks’ transmission duties. -/
def appealRecordTransfer
    (superiorClerkSendsNoticeToTrialRegistryAndJudge trialClerkPromptlySendsRecordUnderRules : Prop) : Prop :=
  superiorClerkSendsNoticeToTrialRegistryAndJudge ∧ trialClerkPromptlySendsRecordUnderRules

/-- Section 274. Appearance deadline and late permission. -/
def respondentAppearance
    (daysSinceAppealFiled clearDaysNotice : Nat)
    (judgeAuthorizedLateAppearance servedAppellant : Prop) : Prop :=
  daysSinceAppealFiled ≤ 10 ∨ (judgeAuthorizedLateAppearance ∧ 1 ≤ clearDaysNotice ∧ servedAppellant)

/-- Section 275. Clerk lists ready appeal. -/
def appealRollDuty
    (readyForHearing clerkEntersOnRoll : Prop) : Prop :=
  readyForHearing → clerkEntersOnRoll

/-- Section 276. Stay from filing and imprisonment exception. -/
def automaticStay
    (appealNoticeFiled judgmentUnderWhichDefendantIsImprisoned : Prop) : Prop :=
  appealNoticeFiled ∧ ¬ judgmentUnderWhichDefendantIsImprisoned

/-- Section 277. Application, notice and release conditions during appeal. -/
def appealReleaseGate
    (clearDaysNotice : Nat)
    (defendantAppealsJudgmentUnderWhichImprisoned appliedForRelease properSuperiorCourtJudge : Prop)
    (servedProsecutor judgeAnticipatesAbscondingOrBreachOfPeace : Prop) : Prop :=
  defendantAppealsJudgmentUnderWhichImprisoned ∧ appliedForRelease ∧ properSuperiorCourtJudge ∧ 1 ≤ clearDaysNotice ∧ servedProsecutor ∧ ¬ judgeAnticipatesAbscondingOrBreachOfPeace

/-- Section 278. Conditions for a discretionary appeal security order. -/
def securityForAppeal
    (respondentAppliedInWriting appellantIsAttorneyGeneralOrDirector : Prop) : Prop :=
  respondentAppliedInWriting ∧ ¬ appellantIsAttorneyGeneralOrDirector

/-- Section 279. Dismissal gate for frivolous or clearly unfounded appeal. -/
def summaryDismissal
    (respondentAppliedInWriting judgeFindsFrivolousOrClearlyUnfounded : Prop) : Prop :=
  respondentAppliedInWriting ∧ judgeFindsFrivolousOrClearlyUnfounded

/-- Section 280. Abandonment filing and service. -/
def appealAbandonment
    (noticeFiledInAppealRegistry noticeServedOnRespondent : Prop) : Prop :=
  noticeFiledInAppealRegistry ∧ noticeServedOnRespondent

/-- Section 281. New hearing exception to record-based appeal. -/
def newHearingGate
    (partyApplied judgeConsidersNewHearingPreferableInInterestsOfJustice : Prop) : Prop :=
  partyApplied ∧ judgeConsidersNewHearingPreferableInInterestsOfJustice

/-- Section 282. Ten-day written request deadline. -/
def newHearingApplicationTiming
    (daysSinceRespondentAppearance : Nat)
    (writtenApplication : Prop) : Prop :=
  writtenApplication ∧ daysSinceRespondentAppearance ≤ 10

/-- Section 283. Eligibility for discretionary use of earlier recorded testimony. -/
def useOfPriorTestimony
    (testimonyRecordedInPermittedForm judgeSatisfiedPartyWouldSufferPrejudice : Prop) : Prop :=
  testimonyRecordedInPermittedForm ∧ ¬ judgeSatisfiedPartyWouldSufferPrejudice

/-- Section 284. Oral presentation and optional regulated written submissions. -/
def recordAppealSubmissions
    (partiesPresentOrally writtenArgumentsSubmitted meetsPrescribedTimeAndForm : Prop) : Prop :=
  partiesPresentOrally ∧ (writtenArgumentsSubmitted → meetsPrescribedTimeAndForm)

/-- Section 285. Ordinary trial powers and listed appellate powers. -/
def recordAppealPowers
    (powerConferredOnFirstInstanceJudge listedAdditionalPower : Prop) : Prop :=
  powerConferredOnFirstInstanceJudge ∨ listedAdditionalPower

/-- Section 286. General grounds for record appeal. -/
def recordAppealGeneralGrounds
    (judgmentUnreasonableOnEvidence errorOfLaw justiceNotDone : Prop) : Prop :=
  judgmentUnreasonableOnEvidence ∨ errorOfLaw ∨ justiceNotDone

/-- Section 287. Remedial routes after successful record appeal. -/
def recordAppealRemedy
    (rendersJudgmentThatShouldHaveBeenRendered ordersNewTrialBeforeDifferentJudge : Prop) : Prop :=
  rendersJudgmentThatShouldHaveBeenRendered ∨ ordersNewTrialBeforeDifferentJudge

/-- Section 288. Common release considerations pending new trial. -/
def releasePendingNewTrialGate
    (clearDaysNotice : Nat)
    (newTrialOrdered defendantImprisonedUnderFirstJudgment appliedForRelease : Prop)
    (servedProsecutor judgeAnticipatesAbscondingOrBreachOfPeace : Prop) : Prop :=
  newTrialOrdered ∧ defendantImprisonedUnderFirstJudgment ∧ appliedForRelease ∧ 1 ≤ clearDaysNotice ∧ servedProsecutor ∧ ¬ judgeAnticipatesAbscondingOrBreachOfPeace

/-- Section 289. Discretionary appellant costs following dismissal. -/
def recordAppealCostsGate
    (recordAppealDismissed conformsToArticle223 : Prop) : Prop :=
  recordAppealDismissed ∧ conformsToArticle223

/-- Section 290. Return of appeal judgment and record. -/
def returnAppealMaterials
    (duplicateJudgmentAndOriginalRecordSentToFirstInstanceOffice : Prop) : Prop :=
  duplicateJudgmentAndOriginalRecordSentToFirstInstanceOffice

/-- Section 291. Court of Appeal leave requirements and standing. -/
def courtOfAppealLeaveGate
    (eligiblePartyOrPublicProsecutingAuthority sufficientInterest questionOfLawOnly : Prop)
    (coveredJudgment courtOfAppealJudgeGrantsLeave : Prop) : Prop :=
  eligiblePartyOrPublicProsecutingAuthority ∧ sufficientInterest ∧ questionOfLawOnly ∧ coveredJudgment ∧ courtOfAppealJudgeGrantsLeave

/-- Section 292. Immediate appeal as of right on listed adverse rulings. -/
def interlocutoryAppealAsOfRight
    (coveredEvidenceObjectionOrConfidentialityRuling objectionRejected informationDeclaredNonConfidential : Prop) : Prop :=
  coveredEvidenceObjectionOrConfidentialityRuling ∧ (objectionRejected ∨ informationDeclaredNonConfidential)

/-- Section 293. Payment or compliance alone does not waive appeal. -/
def courtOfAppealComplianceAloneIsNotWaiver
    (paidFineOrComplied soleAssertedGround : Prop) : Prop :=
  paidFineOrComplied ∧ soleAssertedGround

/-- Section 294. Montréal or Québec sitting location. -/
def courtOfAppealSittingPlace
    (civilAppealSittingPlace coveredTransferDistrictCase civilAppealSittingPlaceForInstitutionDistrict : Prop) : Prop :=
  civilAppealSittingPlace ∨ (coveredTransferDistrictCase ∧ civilAppealSittingPlaceForInstitutionDistrict)

/-- Section 295. Default and enlarged panel size. -/
def courtOfAppealPanel
    (judgesSitting : Nat)
    (chiefJusticeIncreasedPanel : Prop) : Prop :=
  judgesSitting = 3 ∨ (3 < judgesSitting ∧ chiefJusticeIncreasedPanel)

end QuebecLaw.PenalProcedure.SuperiorCourtAppeal
