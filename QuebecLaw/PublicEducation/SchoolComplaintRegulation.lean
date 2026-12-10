namespace QuebecLaw.PublicEducation.SchoolComplaintRegulation

/-- The 2022-12-31 consolidation must govern the historical facts. The
classification must resolve applicable savings and English-board stay effects. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- Required features of the §220.2 procedure in archived §1. -/
structure Procedure where
  oralAndWrittenFiling : Prop
  complaintProcessing : Prop
  chosenCompanionAtAnyStage : Prop
  interestedPartyObservations : Prop
  outcomeMethodDeadlineAndCorrectiveFollowUp : Prop
  noticeOfOmbudsmanRecourseAndAccessInformation : Prop
  boardFollowUpForRecommendations : Prop
  noRestrictionOnComplaintsByStudentsOrParents : Prop

def procedureComplies (law : Applicability) (p : Procedure) : Prop :=
  law.verifiedHistoricalApplicability ∧ p.oralAndWrittenFiling ∧ p.complaintProcessing ∧
    p.chosenCompanionAtAnyStage ∧ p.interestedPartyObservations ∧
    p.outcomeMethodDeadlineAndCorrectiveFollowUp ∧
    p.noticeOfOmbudsmanRecourseAndAccessInformation ∧ p.boardFollowUpForRecommendations ∧
    p.noRestrictionOnComplaintsByStudentsOrParents

/-- §2. Beginning-of-year notice and online publication. -/
def publicationComplies (law : Applicability)
    (annualNoticeToStudentsAndParents procedureOnWebsite contactOnWebsite : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ annualNoticeToStudentsAndParents ∧
    procedureOnWebsite ∧ contactOnWebsite

/-- §3. Assistance with filing or with any related step if requested. -/
def assistanceRequired (law : Applicability)
    (complainantRequestsFilingOrRelatedAssistance : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ complainantRequestsFilingOrRelatedAssistance

/-- §4. Necessary measures for confidentiality and against retaliation. -/
def safeguardsComply (law : Applicability)
    (confidentialityMeasures retaliationPreventionMeasures : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ confidentialityMeasures ∧ retaliationPreventionMeasures

/-- §5. Annual report covers implementation of the examination procedure. -/
def annualReportComplies (law : Applicability) (accountsForApplication : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ accountsForApplication

/-- §6. Board appointment, minimum term, and board responsibility. -/
def appointmentComplies (law : Applicability) (termYears : Nat)
    (designatedByBoard underBoardResponsibility : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ designatedByBoard ∧
    3 ≤ termYears ∧ underBoardResponsibility

/-- §6. Vote threshold uses members entitled to vote, not votes cast. -/
def revocationVoteQualifies (law : Applicability) (eligible affirmative : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ 0 < eligible ∧ affirmative ≤ eligible ∧
    2 * eligible ≤ 3 * affirmative

/-- §6. The incumbent remains until reappointment or replacement. -/
def incumbentContinues (law : Applicability) (reappointed replaced : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ¬ reappointed ∧ ¬ replaced

/-- §7. Continuing preservation of independence. -/
def independenceDutySatisfied (law : Applicability) (appropriateOngoingMeasures : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ appropriateOngoingMeasures

/-- §7. Centre defends against third-party proceedings for conduct in office
unless the ombudsman committed gross fault. The French text clarifies the
English archive's typographical error in “issued by a third person.” -/
def centreDefenceRequired (law : Applicability)
    (suedByThirdParty actOrOmissionInDuties grossFault : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ suedByThirdParty ∧ actOrOmissionInDuties ∧ ¬ grossFault

/-- §8. Exhaustion or an ombudsman finding that intervention is necessary
to prevent harm to the complainant. -/
def ombudsmanMayIntervene (law : Applicability)
    (otherProceduralRemediesExhausted ombudsmanConsidersNeededToPreventHarm : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧
    (otherProceduralRemediesExhausted ∨ ombudsmanConsidersNeededToPreventHarm)

/-- §9. The ombudsman may require the cooperation of necessary centre staff. -/
def staffCooperationMayBeRequired (law : Applicability)
    (centreStaff ombudsmanConsidersExpertiseNecessary : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ centreStaff ∧ ombudsmanConsidersExpertiseNecessary

/-- §9. An external expert requires authorization by the board. -/
def outsideExpertPermitted (law : Applicability) (boardAuthorization : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ boardAuthorization

/-- §10. Summary dismissal for the ombudsman's finding of a named ground. -/
def summaryDismissalPermitted (law : Applicability)
    (summaryExamination findsFrivolity findsVexation findsBadFaith : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ summaryExamination ∧
    (findsFrivolity ∨ findsVexation ∨ findsBadFaith)

/-- §10. Distinct grounds to refuse or cease examination. -/
def examinationRefusalOrCessationPermitted (law : Applicability)
    (reasonableCauseInterventionClearlyPurposeless delayMakesExaminationImpossible : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧
    (reasonableCauseInterventionClearlyPurposeless ∨ delayMakesExaminationImpossible)

end QuebecLaw.PublicEducation.SchoolComplaintRegulation
