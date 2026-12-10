namespace QuebecLaw.MunicipalCode.Provisions271To315

/-- C-27.1, s. 204. Head-of-council authorization for payment of up to $25, subject to art. 960.1 bylaw. Resolution, statutory demands and draft particulars remain open. -/
def headOfCouncilPaymentAuthorizationSuffices (otherwiseProvidedByArticle960_1Bylaw headOfCouncilAuthorized municipalSumDue : Prop) (dollars : Nat) : Prop := ¬ otherwiseProvidedByArticle960_1Bylaw ∧ headOfCouncilAuthorized ∧ municipalSumDue ∧ dollars ≤ 25

/-- C-27.1, s. 205. Both prohibited acts. The $20 fine, evidentiary matters and liability procedure remain external. -/
def clerkTreasurerPaymentOrLendingInfraction (dischargeWithoutReceivingFullAmount loanOfMunicipalOrTaxMoney : Prop) : Prop := dischargeWithoutReceivingFullAmount ∨ loanOfMunicipalOrTaxMoney

/-- C-27.1, s. 206. Four accounting purposes. Prescribed format, vouchers and archiving remain open. -/
def clerkTreasurerAccountBooksMeetPurposes (suitedToOperations accurate facilitatesAudit suppliesFinancialReportData : Prop) : Prop := suitedToOperations ∧ accurate ∧ facilitatesAudit ∧ suppliesFinancialReportData

/-- C-27.1, s. 207. Repertory entry rule for covered records. -/
def clerkTreasurerRecordsSummaryRepertory (coveredDocument heldWhileInOffice enteredSummarilyInDateOrder : Prop) : Prop := coveredDocument ∧ heldWhileInOffice ∧ enteredSummarilyInDateOrder

/-- C-27.1, s. 208. Inspection during regular working hours upon request for listed archived materials. External access law remains separate. -/
def municipalArchiveInspectionAvailable (coveredArchiveRecord request regularWorkingHours : Prop) : Prop := coveredArchiveRecord ∧ request ∧ regularWorkingHours

/-- C-27.1, s. 209. Two discretionary refusal branches, including C-65.01 §33 first paragraph subparagraph 3. General access duty, certified copies, special mailings and fees remain open. -/
def municipalArchiveAccessRefusalAuthorized (coveredShareholderPowerAgreementCorporation reasonUnderA2_1Sections21Through27 coveredContractUnderC65_01Section33 reasonUnderA2_1Sections28Through29 : Prop) : Prop := (coveredShareholderPowerAgreementCorporation ∧ reasonUnderA2_1Sections21Through27) ∨ (coveredContractUnderC65_01Section33 ∧ reasonUnderA2_1Sections28Through29)

/-- C-27.1, s. 210. Resource-administration scope and noninterference for statutory duties. Appointment, suspension and council inquiry remain open. -/
def directorGeneralMaySuperviseStatutoryDutiesHolder (withinResourceAdministration hindersDutyPrescribedByLaw : Prop) : Prop := withinResourceAdministration ∧ ¬ hindersDutyPrescribedByLaw

/-- C-27.1, s. 211. Administrative mandate to plan, organize, direct and supervise, subject to council or executive authority. Allocation in individual cases remains open. -/
def directorGeneralMunicipalAdministration (underCouncilOrExecutiveAuthority : Prop) : Prop := underCouncilOrExecutiveAuthority

/-- C-27.1, s. 212. Item 1 statutory exception to requiring officer or employee records. Other administrative functions and protected report content remain open. -/
def clerkTreasurerMayRequireCommunicationRecords (forGovernanceCommunication refusalRequiredByPoliceAct263_5 : Prop) : Prop := forGovernanceCommunication ∧ ¬ refusalRequiredByPoliceAct263_5

/-- C-27.1, s. 212.3. Optional joint assistant director general and assistant clerk-treasurer appointment. Adapted art. 184 remains open. -/
def singleAssistantMayHoldBothOffices (councilConsidersExpedient : Prop) : Prop := councilConsidersExpedient

/-- C-27.1, s. 215. Duties under other list laws and under this Code including valuation and collection rolls. Detailed source duties remain external. -/
def requiredClerkTreasurerListDuty (requiredByJuryOrParliamentaryElectorListLaw requiredByMunicipalCode : Prop) : Prop := requiredByJuryOrParliamentaryElectorListLaw ∨ requiredByMunicipalCode

/-- C-27.1, s. 220. Local designation by resolution, qualifying premises and benefit, and compliance with P-9.1. Qualification and permit issuance remain separate. -/
def corporateLiquorPermitDesignationAllowed (designatedMunicipalOfficerOrEmployee resolution municipalBenefit municipalOwnedOrLeasedRecreationCentreOrPublicPlace liquorPermitActSatisfied : Prop) : Prop := designatedMunicipalOfficerOrEmployee ∧ resolution ∧ municipalBenefit ∧ municipalOwnedOrLeasedRecreationCentreOrPublicPlace ∧ liquorPermitActSatisfied

end QuebecLaw.MunicipalCode.Provisions271To315
