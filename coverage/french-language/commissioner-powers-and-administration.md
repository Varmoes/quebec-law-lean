# French Language Commissioner powers and administration

[French language](README.md) · [Coverage home](../README.md)

All sixteen provisions in sections 204–204.15 have partial, mechanically checked Lean models. The official bilingual XML shows these provisions as operative, with publisher date `20220601` in both languages.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| C-11, s. 204 | `section204ActionPermitted` covers receiving observations, analyses and necessary studies or research for the Commissioner's functions. Checked analyses and unnecessary research. | `20220601` / `20220601` |
| C-11, s. 204.1 | `section204_1InquiryIncidentApplies` applies inquiry commissioners' powers and immunity to investigations by the Commissioner or specifically authorized person, excluding imprisonment. Checked immunity and exclusion. | `20220601` / `20220601` |
| C-11, s. 204.2 | `section204_2CompulsionBarApplies` covers depositions or documents containing information obtained in functions by Commissioner, staff or mandated expert. Checked expert and document. | `20220601` / `20220601` |
| C-11, s. 204.3 | `section204_3ProceedingsBarApplies` covers good-faith acts or omissions in functions by Commissioner and staff. Checked expert exclusion and absence of good faith. | `20220601` / `20220601` |
| C-11, s. 204.4 | `section204_4CivilActionBarApplies` covers publication of Commissioner's report under an Act and good-faith publication of excerpt or summary. Checked both report and excerpt. | `20220601` / `20220601` |
| C-11, s. 204.5 | `section204_5MeasureBarApplies`, `section204_5AppealJudgeMaySummarilyAnnul` cover limits on judicial review, injunctions and provisional measures, jurisdiction exception and summary appellate annulment. Checked jurisdiction and annulment application. | `20220601` / `20220601` |
| C-11, s. 204.6 | `section204_6CommissionerMayInterveneWithoutNoticeOnOwnInitiative` covers proceedings potentially affecting status or use of French in Québec. Checked qualifying impact. | `20220601` / `20220601` |
| C-11, s. 204.7 | `section204_7DeputyQualified`, `section204_7AppointmentCompliant` cover government appointment on recommendation and Barreau or Chambre des notaires membership. Checked appointment and eligibility. | `20220601` / `20220601` |
| C-11, s. 204.8 | `section204_8SalaryCompliant`, `section204_8TermPermitted`, `section204_8ContinuesAfterTerm`, `section204_8EarlyDismissalPermitted` cover government salary and non-reduction, maximum five years, continuation until reappointment or replacement, and dismissal for cause. Checked each condition. | `20220601` / `20220601` |
| C-11, s. 204.9 | `section204_9DeputyDutiesAndPowersCompliant` covers Commissioner determination of deputy's duties and powers. Checked determination. | `20220601` / `20220601` |
| C-11, s. 204.10 | `section204_10DeputyActsAsInterim`, `section204_10InterimSalaryCompliant` cover absence, inability or vacancy and salary equivalence for interim. Checked vacancy and salary. | `20220601` / `20220601` |
| C-11, s. 204.11 | `section204_11StaffAppointmentCompliant` covers appointments under Public Service Act. Checked noncompliance. | `20220601` / `20220601` |
| C-11, s. 204.12 | `section204_12PersonnelPolicyCompliant`, `section204_12StaffingCompliant` cover Commissioner HR policies and staffing subject to appropriations. Checked staffing limit. | `20220601` / `20220601` |
| C-11, s. 204.13 | `section204_13AnnualBudgetProcedureCompliant`, `section204_13SupplementaryBudgetProcedureCompliant`, `section204_13FinancialAdministrationProvisionApplies` cover budget submission and approval with or without modifications, supplementary estimates, and Financial Administration Act exceptions. Checked annual and supplementary procedures and section 31 exclusion. | `20220601` / `20220601` |
| C-11, s. 204.14 | `section204_14PublicAdministrationProvisionExcluded`, `section204_14AnnualReportCompliant`, `section204_14StrategicPlanTablingCompliant` cover detailed Public Administration Act carve-outs, inclusion of statutory report and tabling of strategic plan. Checked paragraph, decimal and range distinctions, report and tabling. | `20220601` / `20220601` |
| C-11, s. 204.15 | `section204_15CommissionerMayRegulate`, `section204_15RegulationEffectiveDate`, `section204_15PublicationCompliant` cover contract regulations, effective date on Assembly Office approval and Gazette publication. Checked each condition. | `20220601` / `20220601` |

## Remaining work

Establish official capacity, authorizations, information provenance, good faith, jurisdiction and applicable remedies on facts. Determine staffing, salary, cause, appropriations, budget approval and regulation status from authoritative records. Apply the underlying Acts and interpret partial exclusions at the right provision address. For s. 204.14, the model treats ss. 74.1–74.3 in the current A-6.01 XML as within the ss. 74–75 range. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-11#se:204)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-11#se:204)
· [Model](../../QuebecLaw/FrenchLanguage/CommissionerPowersAndAdministration.lean)
· [Examples](../../QuebecLaw/FrenchLanguage/CommissionerPowersAndAdministrationExamples.lean)
