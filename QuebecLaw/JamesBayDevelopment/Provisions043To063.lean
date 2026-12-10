namespace QuebecLaw.JamesBayDevelopment.Provisions043To063

/-- D-8.0.1, s. 25.2. Government fixes dividends. -/
def dividendFixedByCompetentAuthority (fixedByGovernment : Prop) : Prop :=
  fixedByGovernment

/-- D-8.0.1, s. 26. Three financial support routes for the Société or subsidiaries. -/
def governmentFinancialSupportAvailable (coveredGuarantee coveredFinancingCommitment coveredAdvanceAuthorization : Prop) : Prop :=
  coveredGuarantee ∨ coveredFinancingCommitment ∨ coveredAdvanceAuthorization

/-- D-8.0.1, s. 27. Specific work authorization need not precede exercise for territorial development. -/
def territorialDevelopmentExpropriationTimingAvailable (statutoryExpropriationPower territorialDevelopment : Prop) : Prop :=
  statutoryExpropriationPower ∧ territorialDevelopment

/-- D-8.0.1, s. 28. Government authorization for the classified public-use or otherwise protected property branch. -/
def specialPublicPropertyExpropriationGate (exerciseOfStatutoryPower requiresSpecialAuthorization governmentAuthorized : Prop) : Prop :=
  exerciseOfStatutoryPower ∧ (requiresSpecialAuthorization → governmentAuthorized)

/-- D-8.0.1, s. 29. Prior consultation with Cree Nation Government for Category II and Eeyou Istchee James Bay Regional Government for Category III in the Territory. -/
def territorialExpropriationConsultationComplies (catII catIII creeGovernmentConsulted regionalGovernmentConsulted : Prop) : Prop :=
  (catII → creeGovernmentConsulted) ∧ (catIII → regionalGovernmentConsulted)

/-- D-8.0.1, s. 30. Property transfer gate where State property is needed for Société purposes. -/
def statePropertyTransferWithinAuthority (stateDomainProperty neededForSocietePurpose conditionsComplied : Prop) : Prop :=
  stateDomainProperty ∧ neededForSocietePurpose ∧ conditionsComplied

/-- D-8.0.1, s. 32. Development plan includes subsidiaries and is submitted for approval under applicable terms. -/
def developmentPlanSubmissionComplies (subsidiaryOperationsIncluded meetsGovernmentTerms submittedForApproval : Prop) : Prop :=
  subsidiaryOperationsIncluded ∧ meetsGovernmentTerms ∧ submittedForApproval

/-- D-8.0.1, s. 32.1. Fiscal year closes December 31. -/
def societeFiscalYearLastDay : Nat × Nat :=
  (12, 31)

/-- D-8.0.1, s. 32.2. Annual and specially directed Auditor General audits and accompanying audit report. -/
def annualAndDirectedAuditDutiesComply (annualAuditPerformed auditOrdered orderedAuditPerformed auditorReportAccompaniesStatementsAndOperationsReport : Prop) : Prop :=
  annualAuditPerformed ∧ (auditOrdered → orderedAuditPerformed) ∧ auditorReportAccompaniesStatementsAndOperationsReport

/-- D-8.0.1, s. 33. April 30 deadline from a classified filing date and required documentation. -/
def annualMinisterialFilingComplies (financialStatementsAndOperationsReport ministerRequiredInformation : Prop) (filingMonth filingDay : Nat) : Prop :=
  financialStatementsAndOperationsReport ∧ ministerRequiredInformation ∧ 1 ≤ filingMonth ∧ 1 ≤ filingDay ∧ (filingMonth < 4 ∨ (filingMonth = 4 ∧ filingDay ≤ 30))

/-- D-8.0.1, s. 33.1. 30-day tabling deadline. -/
def nationalAssemblyTablingTimely (daysAfterReceiptOrResumption : Nat) : Prop :=
  daysAfterReceiptOrResumption ≤ 30

/-- D-8.0.1, s. 33.2. Required communication on Société or subsidiary operations. -/
def ministerialInformationDisclosureRequired (ministerRequires concernsSocieteOrSubsidiaryOperations : Prop) : Prop :=
  ministerRequires ∧ concernsSocieteOrSubsidiaryOperations

end QuebecLaw.JamesBayDevelopment.Provisions043To063
