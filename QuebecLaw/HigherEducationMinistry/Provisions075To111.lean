/-! Partial models for M-15.1.0.1 archive positions 75–111. -/

namespace QuebecLaw.HigherEducationMinistry.Provisions075To111

/-- Section 78. Statutory name of the established financial accessibility advisory committee. -/
def advisoryCommitteeName : String :=
  "Comité consultatif sur l’accessibilité financière aux études"

/-- Section 79. Six membership class counts and appointment consultation. -/
def committeeCompositionCompliant (applies : Prop) (governmentAppoints chairIncluded stakeholderConsultation ministerRecommendation educationMinisterConsulted : Prop) (vocationalStudents collegeStudents universityStudents teachers administrators socioeconomicRepresentatives : Nat) : Prop :=
  applies ∧ (governmentAppoints ∧ chairIncluded ∧ stakeholderConsultation ∧ ministerRecommendation ∧ educationMinisterConsulted ∧ vocationalStudents = 1 ∧ collegeStudents = 2 ∧ universityStudents = 4 ∧ teachers = 1 ∧ administrators = 5 ∧ socioeconomicRepresentatives = 3)

/-- Section 80. Associate membership without voting rights for the two deputy ministers. -/
def isNonVotingAssociateMember (applies : Prop) (relevantDeputyMinister : Prop) : Prop :=
  applies ∧ (relevantDeputyMinister)

/-- Section 81. Term limit, one renewal and holdover pending reappointment or replacement. -/
def termAndRenewalsCompliant (applies : Prop) (termYears renewals : Nat) : Prop :=
  applies ∧ (termYears ≤ 4 ∧ renewals ≤ 1)

/-- Section 81. Term limit, one renewal and holdover pending reappointment or replacement. -/
def memberContinuesAfterExpiry (applies : Prop) (termExpired reappointedOrReplaced : Prop) : Prop :=
  applies ∧ (termExpired ∧ ¬ reappointedOrReplaced)

/-- Section 82. Loss of status or qualifying unexplained absence causes vacancy. -/
def committeeVacancyArises (applies : Prop) (requiredStatusLost unexplainedConsecutiveAbsenceUnderBylaws : Prop) : Prop :=
  applies ∧ (requiredStatusLost ∨ unexplainedConsecutiveAbsenceUnderBylaws)

/-- Section 83. Expense reimbursement under government conditions. -/
def reimbursementEntitlement (applies : Prop) (committeeMember dutyRelatedExpense governmentConditionsAndExtentMet : Prop) : Prop :=
  applies ∧ (committeeMember ∧ dutyRelatedExpense ∧ governmentConditionsAndExtentMet)

/-- Section 84. Advisory committee adopts its by-laws. -/
def committeeAdoptsBylaws (applies : Prop) (actorIsAdvisoryCommittee : Prop) : Prop :=
  applies ∧ (actorIsAdvisoryCommittee)

/-- Section 85. Québec City secretariat and meetings anywhere in Québec. -/
def committeeLocationCompliant (applies : Prop) (secretariatWithinQuebecCity meetingWithinQuebec : Prop) : Prop :=
  applies ∧ (secretariatWithinQuebecCity ∧ meetingWithinQuebec)

/-- Section 86. Strict majority for meeting quorum. -/
def committeeQuorumMet (applies : Prop) (membersPresent members : Nat) : Prop :=
  applies ∧ (members < 2 * membersPresent)

/-- Section 87. Appointment of secretary and staff under the Public Service Act. -/
def committeeStaffAppointmentCompliant (applies : Prop) (committeeSecretaryOrOtherStaff appointedInAccordanceWithPublicServiceAct : Prop) : Prop :=
  applies ∧ (committeeSecretaryOrOtherStaff ∧ appointedInAccordanceWithPublicServiceAct)

/-- Section 88. Advice on matters submitted by either minister within the three specified categories. -/
def committeeAdviceRequired (applies : Prop) (submittedByEitherMinister statutoryAidProgram educationFees accessibilityMeasureOrPolicy : Prop) : Prop :=
  applies ∧ (submittedByEitherMinister ∧ (statutoryAidProgram ∨ educationFees ∨ accessibilityMeasureOrPolicy))

/-- Section 89. Referral to the competent minister. -/
def committeeMayReferQuestion (applies : Prop) (matterWithinCommitteeJurisdiction recipientMinisterHasJurisdiction : Prop) : Prop :=
  applies ∧ (matterWithinCommitteeJurisdiction ∧ recipientMinisterHasJurisdiction)

/-- Section 90. Draft financial-aid consultation branch and elapsed minimum reply period for deeming. -/
def financialAidDraftMayBeReferredForAdvice (applies : Prop) (financialAidDraft otherMinisterHasJurisdiction priorConsultationCompleted : Prop) : Prop :=
  applies ∧ (financialAidDraft ∧ (otherMinisterHasJurisdiction → priorConsultationCompleted))

/-- Section 90. Draft financial-aid consultation branch and elapsed minimum reply period for deeming. -/
def adviceDeadlineMaySupportDeeming (applies : Prop) (ministerInformedCommittee failedToRespondWithinSpecifiedTime : Prop) (allowedDays : Nat) : Prop :=
  applies ∧ (ministerInformedCommittee ∧ failedToRespondWithinSpecifiedTime ∧ 30 ≤ allowedDays)

/-- Section 91. June 30 submission and 30-day tabling from receipt or resumption. -/
def annualReportSubmittedTimely (applies : Prop) (priorFiscalYearActivityReport submittedToBothMinisters byJune30 : Prop) : Prop :=
  applies ∧ (priorFiscalYearActivityReport ∧ submittedToBothMinisters ∧ byJune30)

/-- Section 91. June 30 submission and 30-day tabling from receipt or resumption. -/
def annualReportTabledTimely (applies : Prop) (tabledByEducationMinister assemblySitting : Prop) (daysAfterReceipt daysAfterResumption : Nat) : Prop :=
  applies ∧ (tabledByEducationMinister ∧ ((assemblySitting ∧ daysAfterReceipt ≤ 30) ∨ (¬ assemblySitting ∧ daysAfterResumption ≤ 30)))

end QuebecLaw.HigherEducationMinistry.Provisions075To111
