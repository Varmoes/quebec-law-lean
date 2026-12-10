namespace QuebecLaw.LandSurveyors.OutOfProvincePermits

/-- Verify the applicable regulatory edition and case-specific scope. -/
structure Context where
  sectionApplies : Nat → Prop

def recognizedOutOfProvinceAuthorization (c : Context)
    (legalAuthorizationToPractiseLandSurveying canadianProvinceOtherThanQuebecOrTerritory : Prop) :
    Prop :=
  c.sectionApplies 1 ∧ legalAuthorizationToPractiseLandSurveying ∧
    canadianProvinceOtherThanQuebecOrTerritory

def applicationFormalitiesMet (c : Context)
    (recognizedAuthorization writtenRequestToSecretary proofOfAuthorization submittedReviewFee :
      Prop) : Prop :=
  c.sectionApplies 2 ∧ recognizedAuthorization ∧ writtenRequestToSecretary ∧
    proofOfAuthorization ∧ submittedReviewFee

/-- Section 2. Duration is measured in minutes. The subjects and successful result are verified. -/
def orderExamRequirementMet (c : Context)
    (orderRequiredExam examPassed quebecCivilProfessionalAndLandLawSubjectsMet : Prop)
    (durationMinutes : Nat) : Prop :=
  c.sectionApplies 2 ∧ orderRequiredExam ∧ examPassed ∧
    quebecCivilProfessionalAndLandLawSubjectsMet ∧ durationMinutes ≤ 240

def initialCommitteeNoticeTimely (c : Context)
    (committeeFormedUnderCode committeeMembersNotBoardMembers writtenDecisionNotice
     refusal conditionsToObtainPermitProvided : Prop) (daysAfterDecision : Nat) : Prop :=
  c.sectionApplies 3 ∧ committeeFormedUnderCode ∧ committeeMembersNotBoardMembers ∧
    writtenDecisionNotice ∧ (refusal → conditionsToObtainPermitProvided) ∧
    daysAfterDecision ≤ 30

def executiveReviewRequestTimely (c : Context) (writtenRequestToSecretary : Prop)
    (daysAfterReceiptOfInitialDecision : Nat) : Prop :=
  c.sectionApplies 3 ∧ writtenRequestToSecretary ∧ daysAfterReceiptOfInitialDecision ≤ 30

def executiveReviewConductedOnTime (c : Context)
    (opportunityForApplicantObservations writtenSessionDatePlaceAndTimeNotice : Prop)
    (daysAfterReviewRequestReceipt noticeDaysBeforeSession : Nat) : Prop :=
  c.sectionApplies 3 ∧ opportunityForApplicantObservations ∧
    writtenSessionDatePlaceAndTimeNotice ∧ daysAfterReviewRequestReceipt ≤ 60 ∧
    15 ≤ noticeDaysBeforeSession

def applicantAppearanceNoticeTimely (c : Context) (writtenNoticeToSecretary : Prop)
    (daysBeforeSession : Nat) : Prop :=
  c.sectionApplies 3 ∧ writtenNoticeToSecretary ∧ 5 ≤ daysBeforeSession

def writtenObservationsTimely (c : Context) (observationsSentToSecretary beforeSessionDate : Prop) :
    Prop :=
  c.sectionApplies 3 ∧ observationsSentToSecretary ∧ beforeSessionDate

def finalExecutiveDecisionTransmittedOnTime (c : Context) (writtenToApplicant : Prop)
    (daysAfterDecision : Nat) : Prop :=
  c.sectionApplies 3 ∧ writtenToApplicant ∧ daysAfterDecision ≤ 30

end QuebecLaw.LandSurveyors.OutOfProvincePermits
