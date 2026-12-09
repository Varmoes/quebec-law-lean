namespace QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInsurance

/-- Section 1. Group enrolment, accessible contract and certificate. -/
def enrolment (verifiedHistoricalVersion member joined contractAccessible certificateIssued : Prop) : Prop :=
  verifiedHistoricalVersion ∧ member → joined ∧ contractAccessible ∧ certificateIssued

/-- Section 2. Ten minimum policy conditions. -/
def minimumPolicyTerms (verifiedHistoricalVersion : Prop) (perOccurrence annualCoverage deductible : Nat) (indemnity defence automaticExtension thirdPartyProtection fiveYearTail paymentNotice denialNotice policyChangeNotice information : Prop) : Prop :=
  verifiedHistoricalVersion ∧ 1000000 ≤ perOccurrence ∧ 1000000 ≤ annualCoverage ∧ deductible * 100 ≤ perOccurrence ∧ indemnity ∧ defence ∧ automaticExtension ∧ thirdPartyProtection ∧ fiveYearTail ∧ paymentNotice ∧ denialNotice ∧ policyChangeNotice ∧ information

/-- Section 3. Temporary deemed compliance under a qualifying existing policy. -/
def transition (verifiedHistoricalVersion qualifyingPolicyHeldJanuary2009 unexpired : Prop) : Prop :=
  verifiedHistoricalVersion ∧ qualifyingPolicyHeldJanuary2009 ∧ unexpired

/-- Section 4. Replacement of the 19 December 2001 decision. -/
def replacedInstrument (verifiedHistoricalVersion : Prop) (decisionDate : Nat) : Prop :=
  verifiedHistoricalVersion ∧ decisionDate = 20011219

end QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInsurance
