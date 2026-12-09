namespace QuebecLaw.CourtOfAppealReferences.ReferencesAndOpinions

/-- Section 1. The Government submits a question and the Attorney General
initiates the reference at Québec. -/
def hearingDutyArises (governmentReferredQuestion attorneyGeneralInitiatedAtQuebec : Prop) :
    Prop :=
  governmentReferredQuestion ∧ attorneyGeneralInitiatedAtQuebec

/-- Section 2. A majority of the judges may make necessary rules. -/
def ruleMayBeMade (judgesInFavour totalJudges : Nat) (necessaryToCarryOutAct : Prop) : Prop :=
  necessaryToCarryOutAct ∧ judgesInFavour ≤ totalJudges ∧ totalJudges < 2 * judgesInFavour

/-- Section 3. Another judge may fix the hearing date in the Chief
Justice's absence or illness. -/
def maySetHearingDate (chiefJusticeActing otherAppealJudgeActing
    chiefJusticeAbsent chiefJusticeIll : Prop) : Prop :=
  chiefJusticeActing ∨ (otherAppealJudgeActing ∧ (chiefJusticeAbsent ∨ chiefJusticeIll))

/-- Section 4. A covered notice order gives the recipient the right to be heard. -/
def entitledToBeHeard (courtOrderedNotice interestedPersonOrClassRepresentative : Prop) : Prop :=
  courtOrderedNotice ∧ interestedPersonOrClassRepresentative

/-- Section 5. The Court provides its certified opinion and reasons to the
Government. A dissenting judge likewise certifies and gives reasons. -/
def referenceOpinionConforms (majorityOpinionCertified sentToGovernment majorityReasonsGiven
    dissentExists dissentCertifiedWithReasons : Prop) : Prop :=
  majorityOpinionCertified ∧ sentToGovernment ∧ majorityReasonsGiven ∧
    (dissentExists → dissentCertifiedWithReasons)

/-- Section 5.1. A certified reference opinion is deemed a judgment and
the statutory appeal route to the Supreme Court is as from a judgment in an action. -/
def deemedJudgment (certifiedOpinionOnReferredQuestion : Prop) : Prop :=
  certifiedOpinionOnReferredQuestion

def statutoryAppealRouteAvailable (certifiedOpinionOnReferredQuestion : Prop) : Prop :=
  deemedJudgment certifiedOpinionOnReferredQuestion

/-- The Repeal Schedule identifies the prior statute at a specified date. -/
def historicalRepealApplies (partOf1964RevisedStatutesChapter10AtEndOf1977
    revisedChapterR23InForce : Prop) : Prop :=
  partOf1964RevisedStatutesChapter10AtEndOf1977 ∧ revisedChapterR23InForce

end QuebecLaw.CourtOfAppealReferences.ReferencesAndOpinions
