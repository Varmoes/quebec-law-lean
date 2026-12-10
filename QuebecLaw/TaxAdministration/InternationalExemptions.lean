import Std.Internal.Rat

namespace QuebecLaw.TaxAdministration.InternationalExemptions

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Captures section 1 employee conditions with externally verified Schedule A and prior-residence route. -/
def scheduleAEmployeeCoverage (c : Context) (employeeOfListedScheduleAEntity registeredWithInternationalRelations canadianCitizen dutiesRequireCanadaResidence qualifyingPriorResidenceOrFunctions operatesBusinessInCanada holdsOtherOfficeOrEmploymentInCanada : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (employeeOfListedScheduleAEntity ∧ registeredWithInternationalRelations ∧ ¬ canadianCitizen ∧ dutiesRequireCanadaResidence ∧ qualifyingPriorResidenceOrFunctions ∧ ¬ operatesBusinessInCanada ∧ ¬ holdsOtherOfficeOrEmploymentInCanada)

/-- Section 3. Captures Taxation Act duty exemption for covered organization or individual. -/
def scheduleAIncomeTaxExemption (c : Context) (coveredUnderSection1 : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (coveredUnderSection1)

/-- Section 4. Captures prescribed rebate or refund application by eligible organization for listed duties. -/
def scheduleAOrganizationRebate (c : Context) (section1Organization prescribedApplication listedDuty verifiedSpecialConditions : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (section1Organization ∧ prescribedApplication ∧ listedDuty ∧ verifiedSpecialConditions)

/-- Section 4.1. Captures prescribed rebate or refund application by eligible individual for listed duties. -/
def scheduleAIndividualRebate (c : Context) (section1Individual prescribedApplication listedDuty verifiedSpecialConditions : Prop) : Prop :=
  c.sectionApplies "4.1" ∧
    (section1Individual ∧ prescribedApplication ∧ listedDuty ∧ verifiedSpecialConditions)

/-- Section 4.2. Captures Québec event route for organization headquartered outside Québec. -/
def externalHeadquartersEventRebate (c : Context) (internationalGovernmentalOrganization headquarteredOutsideQuebec quebecEvent coveredFederalOrder paidListedEventDuties prescribedApplication : Prop) : Prop :=
  c.sectionApplies "4.2" ∧
    (internationalGovernmentalOrganization ∧ headquarteredOutsideQuebec ∧ quebecEvent ∧ coveredFederalOrder ∧ paidListedEventDuties ∧ prescribedApplication)

/-- Section 7. Captures spouse conditions for extension of sections 3 and 4.1. -/
def scheduleASpouseExtension (c : Context) (spouseOfSection1Individual registeredWithInternationalRelations canadianCitizen operatesBusinessInCanada holdsOfficeOrEmploymentInCanada : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (spouseOfSection1Individual ∧ registeredWithInternationalRelations ∧ ¬ canadianCitizen ∧ ¬ operatesBusinessInCanada ∧ ¬ holdsOfficeOrEmploymentInCanada)

/-- Section 8. Captures exemption for qualifying co-resident non-spouse family member. -/
def scheduleANonSpouseFamilyExemption (c : Context) (coResidentFamilyOfSection1Individual spouse admittedForPermanentResidence canadianCitizen operatesBusinessInCanada holdsOfficeOrEmploymentInCanada : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (coResidentFamilyOfSection1Individual ∧ ¬ spouse ∧ ¬ admittedForPermanentResidence ∧ ¬ canadianCitizen ∧ ¬ operatesBusinessInCanada ∧ ¬ holdsOfficeOrEmploymentInCanada)

/-- Section 8.1. Captures permanent resident meaning in Chapter I. -/
def permanentResidentChapterI (c : Context) (lawfullyAdmittedForPermanentResidenceInCanada : Prop) : Prop :=
  c.sectionApplies "8.1" ∧
    (lawfullyAdmittedForPermanentResidenceInCanada)

/-- Section 8.2. Captures schedule-based organization and active individual coverage branches. -/
def scheduledOrganizationalOrIndividualCoverage (c : Context) (scheduleBOrganization scheduleCOrEThroughKParagraph1Function recognizedScheduleDOrEThroughKParagraph2Function meetsSection83Paragraphs2And3 : Prop) : Prop :=
  c.sectionApplies "8.2" ∧
    (scheduleBOrganization ∨ (scheduleCOrEThroughKParagraph1Function ∨ recognizedScheduleDOrEThroughKParagraph2Function) ∧ meetsSection83Paragraphs2And3)

/-- Section 8.3. Captures remaining individual section 8.2 filters. -/
def individualCitizenshipAndResidencyCriteria (c : Context) (canadianCitizen permanentResident : Prop) : Prop :=
  c.sectionApplies "8.3" ∧
    (¬ canadianCitizen ∧ ¬ permanentResident)

/-- Section 8.4. Captures Schedule B organization exemption from Taxation Act duties. -/
def scheduleBOrganizationIncomeTaxExemption (c : Context) (organizationListedInScheduleB : Prop) : Prop :=
  c.sectionApplies "8.4" ∧
    (organizationListedInScheduleB)

/-- Section 8.4.1. Captures office or employment income exemption under paragraph 1. -/
def scheduleCategory3EmploymentIncomeExemption (c : Context) (qualifiesUnderSection82Subparagraph3 employmentIncomeFromOrganizationOrQualifyingRepresentation : Prop) : Prop :=
  c.sectionApplies "8.4.1" ∧
    (qualifiesUnderSection82Subparagraph3 ∧ employmentIncomeFromOrganizationOrQualifyingRepresentation)

/-- Section 8.4.2. Captures organization employment income exemption under paragraph 1. -/
def scheduleCategory4EmploymentIncomeExemption (c : Context) (qualifiesUnderSection82Subparagraph4 employmentIncomeFromOrganizationWhereFunctionsPerformed : Prop) : Prop :=
  c.sectionApplies "8.4.2" ∧
    (qualifiesUnderSection82Subparagraph4 ∧ employmentIncomeFromOrganizationWhereFunctionsPerformed)

/-- Section 8.4.3. Captures exemption from workforce skills development contributions. -/
def scheduleBOrganizationSkillsContributionExemption (c : Context) (organizationListedInScheduleB : Prop) : Prop :=
  c.sectionApplies "8.4.3" ∧
    (organizationListedInScheduleB)

/-- Section 8.5. Captures general application and duties gates for qualifying organization rebate or refund. -/
def scheduleBOrganizationRebate (c : Context) (organizationListedInScheduleB prescribedApplication listedDuty verifiedSpecialConditions : Prop) : Prop :=
  c.sectionApplies "8.5" ∧
    (organizationListedInScheduleB ∧ prescribedApplication ∧ listedDuty ∧ verifiedSpecialConditions)

/-- Section 8.6. Captures main rebate or refund route with purchase restrictions externally checked. -/
def scheduleCategory3IndividualRebate (c : Context) (qualifiesUnderSection82Subparagraph3 prescribedApplication listedDuty verifiedApplicableAcquisition : Prop) : Prop :=
  c.sectionApplies "8.6" ∧
    (qualifiesUnderSection82Subparagraph3 ∧ prescribedApplication ∧ listedDuty ∧ verifiedApplicableAcquisition)

/-- Section 8.6.2. Captures extension of rebate, refund and exemptions with separate activity acquisition restriction. -/
def scheduleCategory4CrossReferencedRebate (c : Context) (qualifiesUnderSection82Subparagraph4 meetsSection842ConditionsAAndD meetsApplicableSection86Conditions excludedCanadianActivityAcquisition : Prop) : Prop :=
  c.sectionApplies "8.6.2" ∧
    (qualifiesUnderSection82Subparagraph4 ∧ meetsSection842ConditionsAAndD ∧ meetsApplicableSection86Conditions ∧ ¬ excludedCanadianActivityAcquisition)

/-- Section 8.7.1. Captures family extension of income exemptions for eligible principal and member. -/
def familyIncomeExemption (c : Context) (qualifyingFamilyRelationship coResident canadianCitizen permanentResident canadianOfficeEmploymentOrBusiness : Prop) : Prop :=
  c.sectionApplies "8.7.1" ∧
    (qualifyingFamilyRelationship ∧ coResident ∧ ¬ canadianCitizen ∧ ¬ permanentResident ∧ ¬ canadianOfficeEmploymentOrBusiness)

/-- Section 8.7.2. Captures family extension with acquisition exclusion and relevant section 8.6 qualifications. -/
def familyRebateAndExemption (c : Context) (qualifyingFamilyRelationship coResident canadianCitizen permanentResident excludedCanadianActivityAcquisition meetsApplicableSection86Conditions : Prop) : Prop :=
  c.sectionApplies "8.7.2" ∧
    (qualifyingFamilyRelationship ∧ coResident ∧ ¬ canadianCitizen ∧ ¬ permanentResident ∧ ¬ excludedCanadianActivityAcquisition ∧ meetsApplicableSection86Conditions)

/-- Section 8.8. Captures service staffing definition for Chapter II. -/
def serviceStaffDefinition (c : Context) (memberOfPermanentRepresentationToICAO domesticServiceOfRepresentation employedByMemberState : Prop) : Prop :=
  c.sectionApplies "8.8" ∧
    (memberOfPermanentRepresentationToICAO ∧ domesticServiceOfRepresentation ∧ employedByMemberState)

/-- Section 8.9. Captures remission as actual minus recomputed tax, interest and penalties for qualifying individual. -/
def domesticServiceIncomeRemission (c : Context) (canadianCitizen permanentResident verifiedCoveredServiceIncome : Prop) (actualTaxInterestAndPenalties counterfactualTaxInterestAndPenalties remission : Rat) : Prop :=
  c.sectionApplies "8.9" ∧
    (¬ canadianCitizen ∧ ¬ permanentResident ∧ verifiedCoveredServiceIncome ∧ counterfactualTaxInterestAndPenalties ≤ actualTaxInterestAndPenalties ∧ remission = actualTaxInterestAndPenalties - counterfactualTaxInterestAndPenalties)

/-- Section 9. Captures day-ratio proration for partial-year loss of exemption. -/
def partialYearTaxProration (c : Context) (fullYearTax taxableTax : Rat) (nonExemptDays daysInTaxationYear : Nat) : Prop :=
  c.sectionApplies "9" ∧
    (0 < daysInTaxationYear ∧ nonExemptDays ≤ daysInTaxationYear ∧ taxableTax * Std.Internal.mkRat daysInTaxationYear 1 = fullYearTax * Std.Internal.mkRat nonExemptDays 1)

/-- Section 10. Captures trigger for Taxation Act section 999.1. -/
def corporationCeasesExemption (c : Context) (organizationIsCorporation ceasesIncomeTaxExemption : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (organizationIsCorporation ∧ ceasesIncomeTaxExemption)

/-- Section 10.1. Captures later-of filing benchmark. -/
def laterFilingDeadline (c : Context) (rebateOrRefundUnderListedSection : Prop) (qstSection401Time verifiedAgreementDerivedTime derivedDeadline : Nat) : Prop :=
  c.sectionApplies "10.1" ∧
    (rebateOrRefundUnderListedSection ∧ derivedDeadline = max qstSection401Time verifiedAgreementDerivedTime)

/-- Section 11. Captures June 13, 1988 regulatory effect and taxation year 1988 start for specified exemptions. -/
def energyInstituteRetroactiveScope (c : Context) (qualifyingEnergyInstituteOrganizationEmployeeOrFamilyCategory incomeTaxExemptionUnderSections3_7_8 : Prop) (eventDate taxationYear : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (qualifyingEnergyInstituteOrganizationEmployeeOrFamilyCategory ∧ (incomeTaxExemptionUnderSections3_7_8 → 1988 ≤ taxationYear) ∧ (¬ incomeTaxExemptionUnderSections3_7_8 → 19880613 ≤ eventDate))

/-- Section 12. Captures September 18, 1989 regulatory effect and taxation year 1989 start for specified exemptions. -/
def unescoRetroactiveScope (c : Context) (qualifyingUNESCOOrganizationEmployeeOrFamilyCategory incomeTaxExemptionUnderSections3_7_8 : Prop) (eventDate taxationYear : Nat) : Prop :=
  c.sectionApplies "12" ∧
    (qualifyingUNESCOOrganizationEmployeeOrFamilyCategory ∧ (incomeTaxExemptionUnderSections3_7_8 → 1989 ≤ taxationYear) ∧ (¬ incomeTaxExemptionUnderSections3_7_8 → 19890918 ≤ eventDate))

end QuebecLaw.TaxAdministration.InternationalExemptions
