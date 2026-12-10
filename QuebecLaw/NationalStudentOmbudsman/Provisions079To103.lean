import Std

namespace QuebecLaw.NationalStudentOmbudsman.Provisions079To103

/-- Commencement of section 23 under O.C. 621-2023, encoded as YYYYMMDD. -/
def section23Commencement : Nat := 20230828

inductive PendingMatter where
  | localOmbudsmanExamination
  | earlierComplaintExamination
  | reconsiderationRequest
  deriving DecidableEq, Repr

inductive TransitionalExaminer where
  | incumbentLocalOmbudsman
  | serviceCentreComplaintsOfficer
  | regionalOmbudsman
  deriving DecidableEq, Repr

/-- Section 98. Classify the matter as it stood at section 23 commencement. -/
def transitionalExaminer (verifiedApplicableEdition pendingAtCommencement : Bool)
    (matter : PendingMatter) : Option TransitionalExaminer :=
  if verifiedApplicableEdition && pendingAtCommencement then
    some (match matter with
      | .localOmbudsmanExamination => .incumbentLocalOmbudsman
      | .earlierComplaintExamination => .serviceCentreComplaintsOfficer
      | .reconsiderationRequest => .regionalOmbudsman)
  else none

/-- Section 98, first paragraph. Count days after commencement, in calendar days. -/
def localOmbudsmanExaminationTimely (calendarDaysAfterCommencement : Nat) : Prop :=
  calendarDaysAfterCommencement ≤ 30

/-- Section 98, second paragraph. Count working days after receipt by the complaints officer. -/
def complaintsOfficerExaminationTimely (workingDaysAfterReceipt : Nat) : Prop :=
  workingDaysAfterReceipt ≤ 30

/-- Section 99. The incumbent remains on the same terms while the saved matters are incomplete. -/
def incumbentContinuesOnSameTerms (verifiedApplicableEdition inOfficeAtCommencement
    completedAllSavedExaminations : Prop) : Prop :=
  verifiedApplicableEdition ∧ inOfficeAtCommencement ∧ ¬ completedAllSavedExaminations

/-- Section 100, first paragraph. The Government’s order and extension are deemed ministerial. -/
def suspensionDeemedMinisterial (verifiedApplicableEdition orderedByGovernmentUnderFormerSection479
    inEffectOnJune2_2022 : Prop) : Prop :=
  verifiedApplicableEdition ∧ orderedByGovernmentUnderFormerSection479 ∧ inEffectOnJune2_2022

/-- Section 100, second paragraph. The appointment and term extension are deemed ministerial. -/
def administratorDeemedMinisterial (verifiedApplicableEdition governmentAppointeeForSuspendedBoardPowers
    powersSuspendedBeforeSection92Commenced termInEffectOnJune2_2022 : Prop) : Prop :=
  verifiedApplicableEdition ∧ governmentAppointeeForSuspendedBoardPowers ∧
    powersSuspendedBeforeSection92Commenced ∧ termInEffectOnJune2_2022

/-- Section 101, five years after the verified commencement date, encoded as YYYYMMDD. -/
def implementationReportDeadline : Nat := 20280828

/-- Section 101. The caller supplies the date of receipt or of resumption, as required. -/
def reportTablingTimely (daysAfterApplicableTrigger : Nat) : Prop :=
  daysAfterApplicableTrigger ≤ 30

/-- Section 102. Administration is assigned to the designated education minister. -/
def administrationAssigned (ministerOfEducationRecreationAndSports : Prop) : Prop :=
  ministerOfEducationRecreationAndSports

end QuebecLaw.NationalStudentOmbudsman.Provisions079To103
