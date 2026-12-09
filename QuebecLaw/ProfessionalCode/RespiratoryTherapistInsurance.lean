namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistInsurance

/-- Section 1. Group coverage for full-time, part-time and occasional practice. -/
def mustJoin (member fullTime partTime occasional exclusivelyOutsideQuebec : Prop) : Prop :=
  member ∧ (fullTime ∨ partTime ∨ occasional) ∧ ¬ exclusivelyOutsideQuebec

/-- Section 2. Exemption filings and return to covered practice. -/
def outsidePracticeDuties (exclusivelyOutsideQuebec exemptionFormOnTime endedExclusiveOutsidePractice immediateWrittenNotice joined : Prop) : Prop :=
  (exclusivelyOutsideQuebec → exemptionFormOnTime) ∧ (endedExclusiveOutsidePractice → immediateWrittenNotice ∧ joined)

/-- Section 3. Six minimum policy conditions. -/
def minimumPolicyTerms (perOccurrence aggregate : Nat) (claimIndemnity defence fiveYearTail information : Prop) (advanceNoticeDays : Nat) : Prop :=
  1000000 ≤ perOccurrence ∧ 1000000 ≤ aggregate ∧ claimIndemnity ∧ defence ∧ fiveYearTail ∧ 120 ≤ advanceNoticeDays ∧ information

/-- Section 4. Temporary deemed compliance for qualifying existing coverage. -/
def transition (qualifyingPolicyHeldAtCommencement stillUnexpired : Prop) : Prop :=
  qualifyingPolicyHeldAtCommencement ∧ stillUnexpired

/-- Section 5. Replacement clause for r. 165. -/
def replacedInstrument (chapter : String) : Prop :=
  chapter = "C-26, r. 165"

end QuebecLaw.ProfessionalCode.RespiratoryTherapistInsurance
