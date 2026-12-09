namespace QuebecLaw.ProfessionalCode.OccupationalTherapistInsurance

/-- Section 1. Group enrolment subject to the section 2 exception. -/
def mustJoin (member exclusivelyOutsideQuebec : Prop) : Prop :=
  member ∧ ¬ exclusivelyOutsideQuebec

/-- Section 2. Outside-Quebec exemption formalities and evidence. -/
def outsidePracticeDuties (exclusivelyOutsideQuebec requestedProof formOnTime proofAndUsefulInformation : Prop) : Prop :=
  exclusivelyOutsideQuebec → formOnTime ∧ (requestedProof → proofAndUsefulInformation)

/-- Section 3. Nine minimum policy conditions. -/
def minimumPolicyTerms (perClaim aggregate : Nat) (claimIndemnity nonDisciplinaryDefence fiveYearTail priorServices supervisedStaff paymentNotice information : Prop) (advanceNoticeDays : Nat) : Prop :=
  1000000 ≤ perClaim ∧ 3000000 ≤ aggregate ∧ claimIndemnity ∧ nonDisciplinaryDefence ∧ fiveYearTail ∧ priorServices ∧ supervisedStaff ∧ 90 ≤ advanceNoticeDays ∧ paymentNotice ∧ information

/-- Section 4. Generally accepted exclusions and third-party protection. -/
def intoxicationExclusionOpposable (generallyAccepted intoxicationActs thirdParty : Prop) : Prop :=
  generallyAccepted ∧ ¬ (intoxicationActs ∧ thirdParty)

/-- Section 5. Replacement clause for r. 109. -/
def replacedInstrument (chapter : String) : Prop :=
  chapter = "C-26, r. 109"

/-- Section 2. Notice and enrolment when exclusive external practice ends. -/
def resumedQuebecPracticeDuties (endedExclusiveOutsidePractice immediateWrittenNotice joined : Prop) : Prop :=
  endedExclusiveOutsidePractice → immediateWrittenNotice ∧ joined

end QuebecLaw.ProfessionalCode.OccupationalTherapistInsurance
