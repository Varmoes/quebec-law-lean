/-! Partial archived Montréal Superior Court rules, C-25.01, r. 11. -/
namespace QuebecLaw.CivilProcedure.HistoricalMontrealSuperiorCourtRules

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop
  montrealDistrict : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20160616 ∧ c.archivedVersionApplies ∧ c.montrealDistrict

/-- Section 1. The instrument modifies prior procedural rules in the Montréal district. -/
def modifiesPriorMontrealRules (c : HistoricalContext) : Prop := c.applies

/-- Section 2. Assignment to available judges and preparation of the hearing roll. -/
def hearingRollCompliant (c : HistoricalContext)
    (chiefJusticeAuthority availableJudges natureAndDurationConsidered detailsComplete : Prop) :
    Prop :=
  c.applies ∧ chiefJusticeAuthority ∧ availableJudges ∧ natureAndDurationConsidered ∧
    detailsComplete

/-- Section 3. At least two months before term, post the roll and dispatch extracts. -/
def hearingRollNoticeCompliant (c : HistoricalContext) (monthsBeforeTerm : Nat)
    (postedAtCourthouse sentToCounselOrUnrepresentedParties qualifyingDispatchMethod : Prop) :
    Prop :=
  c.applies ∧ 2 ≤ monthsBeforeTerm ∧ postedAtCourthouse ∧
    sentToCounselOrUnrepresentedParties ∧ qualifyingDispatchMethod

/-- Section 5. Refer to an available judge if the assigned courtroom cannot be used. -/
def sameDayReferralRequired (c : HistoricalContext)
    (assignedCourtroomUnavailable judgeAvailableEitherSitting : Prop) : Prop :=
  c.applies ∧ assignedCourtroomUnavailable ∧ judgeAvailableEitherSitting

/-- Section 5. Reset promptly if no judge is available for either sitting. -/
def subsequentRollRequiredAfterRoomFailure (c : HistoricalContext)
    (assignedCourtroomUnavailable noJudgeAvailableEitherSitting : Prop) : Prop :=
  c.applies ∧ assignedCourtroomUnavailable ∧ noJudgeAvailableEitherSitting

/-- Section 6. If a part-heard case cannot finish in the session, reset it promptly. -/
def continuationOnSubsequentRollRequired (c : HistoricalContext)
    (caseStarted cannotCompleteThisSession : Prop) : Prop :=
  c.applies ∧ caseStarted ∧ cannotCompleteThisSession

/-- Section 8. Written motion in chambers within thirty days of roll publication. -/
def ordinaryPostponementMotionConsiderable (c : HistoricalContext) (daysFromPublication : Nat)
    (writtenMotionPresentedInChambers : Prop) : Prop :=
  c.applies ∧ daysFromPublication ≤ 30 ∧ writtenMotionPresentedInChambers

/-- Section 9. Exceptional late written motion, subject to former Code art. 288. -/
def exceptionalPostponementMotionConsiderable (c : HistoricalContext)
    (formerArticle288PermitsApplyingRule exceptionalCircumstancesAlleged
      writtenMotionPresentableToChiefJustice : Prop) : Prop :=
  c.applies ∧ formerArticle288PermitsApplyingRule ∧ exceptionalCircumstancesAlleged ∧
    writtenMotionPresentableToChiefJustice

/-- Section 10. Serious inability permits a message to the Chief Justice or presiding judge. -/
def postponementMessagePermitted (c : HistoricalContext)
    (seriousReasonUnableToApplyInWritingBeforeCall sentToChiefJusticeOrPresidingJudge : Prop) :
    Prop :=
  c.applies ∧ seriousReasonUnableToApplyInWritingBeforeCall ∧ sentToChiefJusticeOrPresidingJudge

/-- Section 14. Default Monday or Tuesday hours, or another slot fixed by the Chief Justice. -/
def summaryRollApplicationTiming (c : HistoricalContext)
    (mondayOrTuesday chiefJusticeAlternateTime : Prop) (minutesFromMidnight : Nat) : Prop :=
  c.applies ∧
    ((mondayOrTuesday ∧ 14 * 60 ≤ minutesFromMidnight ∧ minutesFromMidnight ≤ 16 * 60) ∨
      chiefJusticeAlternateTime)

/-- Section 15. Chief Justice determines number of sections and directs distribution. -/
def practiceDivisionArrangementCompliant (c : HistoricalContext)
    (numberDeterminedByChiefJustice distributedAccordingToInstructions : Prop) : Prop :=
  c.applies ∧ numberDeterminedByChiefJustice ∧ distributedAccordingToInstructions

/-- Section 16. Default notice for 09:15 in the designated room. -/
def presentationNoticeCompliant (c : HistoricalContext)
    (at915 properDesignatedRoom compliesWithAlternativeChiefJusticeDirection : Prop) : Prop :=
  c.applies ∧ (compliesWithAlternativeChiefJusticeDirection ∨ (at915 ∧ properDesignatedRoom))

/-- Section 18. Strike when no interested lawyer appears before end of session. -/
def proceedingStruckForNonappearance (c : HistoricalContext)
    (finalDailyAdjournmentReached interestedCounselAppearedBeforeAdjournment : Prop) : Prop :=
  c.applies ∧ finalDailyAdjournmentReached ∧ ¬ interestedCounselAppearedBeforeAdjournment

/-- Section 19. Strike after two prior adjournments if parties remain unready. -/
def proceedingStruckForRepeatedAdjournments (c : HistoricalContext)
    (adjournments : Nat) (partiesUnready : Prop) : Prop :=
  c.applies ∧ 2 ≤ adjournments ∧ partiesUnready

/-- Section 20. A judge designated by the Chief Justice may dispose of applications. -/
def designatedJudgeMayHearApplication (c : HistoricalContext)
    (chiefJusticeDesignatedJudge applicationUnderRules : Prop) : Prop :=
  c.applies ∧ chiefJusticeDesignatedJudge ∧ applicationUnderRules

end QuebecLaw.CivilProcedure.HistoricalMontrealSuperiorCourtRules
