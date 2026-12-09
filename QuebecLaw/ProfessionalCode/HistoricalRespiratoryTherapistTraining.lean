/-! Partial historical models of C-26, r. 172. -/

namespace QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistTraining

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20261102 ∧ c.archivedVersionApplies

/-- Section 4 activity categories. The board may depart from the default duration
under section 5. Amounts are represented in minutes. -/
inductive Activity where
  | orderCourse | academicCourse | qualifyingResuscitationTraining | colloquiumOrCongress
  | presentation | publication | trainingSession | research
  | selfStudy | superviseTrainee | discussionGroupOrCommittee | longSelfAssessment
  deriving DecidableEq

/-- The input is minutes except for publication, where it is the number of words.
Inputs for capped categories are totals for the reference period. The publication rule
uses the whole-minute portion of prorated credit. -/
def Activity.defaultLimit (a : Activity) (units : Nat) : Nat :=
  match a with
  | .presentation => 3 * units
  | .publication => min 600 ((60 * units) / 1000)
  | .selfStudy => min 300 units
  | .superviseTrainee | .discussionGroupOrCommittee => min 150 units
  | .longSelfAssessment => min 120 units
  | _ => units

/-- Section 1. Maintain and develop professional knowledge and skills. -/
def maintainsCompetence (c : HistoricalContext)
    (knowledgeAndSkillsMaintainedAndDeveloped : Prop) : Prop :=
  c.applies ∧ (knowledgeAndSkillsMaintainedAndDeveloped)

/-- Section 2. Thirty hours of eligible training per two-year period starting April 1 in an even year. -/
def referenceTrainingRequirement (c : HistoricalContext)
    (year eligibleMinutes : Nat) (beginsAprilFirst lastsTwoYears : Prop) : Prop :=
  c.applies ∧ (20160609 ≤ c.date ∧ year % 2 = 0 ∧ beginsAprilFirst ∧ lastsTwoYears ∧ 1800 ≤ eligibleMinutes)

/-- Section 3. Exemption for a full inactive year or registration or re-registration after April 1 of an odd year. -/
def automaticExemption (c : HistoricalContext)
    (nonActiveOneWholeYearInPeriod registeredOrReregisteredAfterOddYearAprilFirst : Prop) : Prop :=
  c.applies ∧ (20160609 ≤ c.date ∧ (nonActiveOneWholeYearInPeriod ∨ registeredOrReregisteredAfterOddYearAprilFirst))

/-- Section 3.1. Impossibility exemption excludes professional sanction alone. -/
def impossibilityGroundEstablished (c : HistoricalContext)
    (impossibilityProved sanctionAloneIsGround : Prop) : Prop :=
  c.applies ∧ (impossibilityProved ∧ ¬ sanctionAloneIsGround)

/-- Section 3.2. Written request with reasons and evidence to secretary. -/
def impossibilityApplicationCompliant (c : HistoricalContext)
    (writtenToSecretary reasonsIncluded supportingEvidenceSupplied : Prop) : Prop :=
  c.applies ∧ (writtenToSecretary ∧ reasonsIncluded ∧ supportingEvidenceSupplied)

/-- Section 3.3. Board decides at first following meeting and limits grant to current period. -/
def exemptionDecisionCompliant (c : HistoricalContext)
    (decidedAtFirstFollowingMeeting granted limitedToCurrentPeriod : Prop) : Prop :=
  c.applies ∧ (decidedAtFirstFollowingMeeting ∧ (granted → limitedToCurrentPeriod))

/-- Section 4. Twelve activity categories and special default credit rules. -/
def recognizedActivityEligible (c : HistoricalContext)
    (activity : Activity) (professionallyRelated recognized : Prop) (creditedMinutes units : Nat) : Prop :=
  c.applies ∧ (20160609 ≤ c.date ∧ professionallyRelated ∧ recognized ∧ creditedMinutes ≤ activity.defaultLimit units)

/-- Section 5. Board weighs enumerated recognition and duration factors and may establish alternative credit duration. -/
def boardActivityAssessmentCompliant (c : HistoricalContext)
    (relevance trainerQualifications content setting materialsIfProvided attendanceAttestationConsidered : Prop) : Prop :=
  c.applies ∧ (relevance ∧ trainerQualifications ∧ content ∧ setting ∧ materialsIfProvided ∧ attendanceAttestationConsidered)

/-- Section 6. Refusal requires unmet criteria and written observation opportunity. Prior recognition protects against refusal. -/
def unlistedActivityRefusalPermitted (c : HistoricalContext)
    (boardFindsCriteriaUnmet invitedWrittenObservations priorSecretaryRecognition : Prop) : Prop :=
  c.applies ∧ (boardFindsCriteriaUnmet ∧ invitedWrittenObservations ∧ ¬ priorSecretaryRecognition)

/-- Section 6.1. Particular training justified by change or gap, with terms and qualifying providers. -/
def specialTrainingMayBeRequired (c : HistoricalContext)
    (changeOrGapJustifies termsAndEligibleProvidersSpecified : Prop) : Prop :=
  c.applies ∧ (20160609 ≤ c.date ∧ changeOrGapJustifies ∧ termsAndEligibleProvidersSpecified)

/-- Section 7. Annual renewal declaration and four-year evidence retention. -/
def declarationAndRetentionCompliant (c : HistoricalContext)
    (declaredHoursOrExemptionAtAnnualRenewal evidenceKeptFourYearsAfterDeclaration : Prop) : Prop :=
  c.applies ∧ (declaredHoursOrExemptionAtAnnualRenewal ∧ evidenceKeptFourYearsAfterDeclaration)

/-- Section 8. Sixty days from notification to cure identified default. -/
def remedialResponseTimely (c : HistoricalContext)
    (daysFromNotification : Nat) (noticeSpecifiedDefaultAndSanction : Prop) : Prop :=
  c.applies ∧ (20241219 ≤ c.date ∧ daysFromNotification ≤ 60 ∧ noticeSpecifiedDefaultAndSanction)

/-- Section 10. Uncured default and observations process, suspension effective on service under Code. -/
def suspensionEffective (c : HistoricalContext)
    (defaultNotRemedied writtenObservationsOpportunity suspensionServedUnderCode : Prop) : Prop :=
  c.applies ∧ (20160101 ≤ c.date ∧ defaultNotRemedied ∧ writtenObservationsOpportunity ∧ suspensionServedUnderCode)

/-- Section 11. Suspension continues until proof of cure is provided to secretary. -/
def suspensionContinues (c : HistoricalContext)
    (proofOfCureSuppliedToSecretary : Prop) : Prop :=
  c.applies ∧ (¬ proofOfCureSuppliedToSecretary)

end QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistTraining
