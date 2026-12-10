namespace QuebecLaw.AccessAndPrivacy.FinalProvisionsAndImplementation

/-- Section 170. Preservation of Schedule A provisions. -/
def scheduleAProvisionContinues (listedLegislativeProvision : Prop) : Prop :=
  listedLegislativeProvision

/-- Section 171. Preserved rights, protections and mandatory disclosure notwithstanding ss. 168 and 169. -/
def existingRightNotLimited (documentAccessUnderOtherActOrPreOctober1982Practice interferesWithPersonalInformationProtection personalInformationProtectionOrOwnAccessUnderOtherActOrPreOctober1982Practice taxRecordProtectionUnderNamedDivision authorizedCompulsoryDisclosure : Prop) : Prop :=
  (documentAccessUnderOtherActOrPreOctober1982Practice ∧ ¬ interferesWithPersonalInformationProtection) ∨ personalInformationProtectionOrOwnAccessUnderOtherActOrPreOctober1982Practice ∨ taxRecordProtectionUnderNamedDivision ∨ authorizedCompulsoryDisclosure

/-- Section 172. Commission-approved assumption of obligations. -/
def publicBodyMayAssumeObligations (bodyAssumingIsPublic agreementCoversObligations commissionApprovedAgreement : Prop) : Prop :=
  bodyAssumingIsPublic ∧ agreementCoversObligations ∧ commissionApprovedAgreement

/-- Section 173. Mandatory transfer and referral by operation of law. -/
def complaintTransferRequired (receivedByPublicProtectorOrHumanRightsCommission matterWithinAccessCommissionCompetence : Prop) : Prop :=
  receivedByPublicProtectorOrHumanRightsCommission ∧ matterWithinAccessCommissionCompetence

/-- Section 174. Ministerial administration, advice and support. -/
def ministerAdministrationDutiesComply (designatedByGovernment advisedGovernmentOnInformationAndPrivacy supportsPublicBodies : Prop) : Prop :=
  designatedByGovernment ∧ advisedGovernmentOnInformationAndPrivacy ∧ supportsPublicBodies

/-- Section 176. Temporary refusal route for older records. -/
def historicalDocumentRefusalAvailable (verifiedHistoricalApplication withinTwoYearsAfterAccessProvisionsCommence documentDatedMoreThanTwoYearsBeforeCommencement : Prop) : Prop :=
  verifiedHistoricalApplication ∧ withinTwoYearsAfterAccessProvisionsCommence ∧ documentDatedMoreThanTwoYearsBeforeCommencement

/-- Section 177. Temporary period for establishing a file. -/
def historicalFilePreparationPeriodApplies (verifiedHistoricalApplication heldPersonalInformationWhenDivisionBecameEffective withinTwelveMonthsOfThatDate : Prop) : Prop :=
  verifiedHistoricalApplication ∧ heldPersonalInformationWhenDivisionBecameEffective ∧ withinTwelveMonthsOfThatDate

/-- Section 178. Historical review and recommendation on section 169 instruments. -/
def historicalReviewDutyComplies (verifiedHistoricalApplication examinedSection169ProvisionsBeforeOctober1985 heardRepresentations madeRecommendationsToGovernment : Prop) : Prop :=
  verifiedHistoricalApplication → examinedSection169ProvisionsBeforeOctober1985 ∧ heardRepresentations ∧ madeRecommendationsToGovernment

/-- Section 179. Five-year implementation report and fifteen-day tabling. -/
def implementationReportComplies (requiredReportCycleMet coversNamedActsAndReferredSubjects includesDesignatedAuditorFindings assemblySittingAtReceipt : Prop) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  requiredReportCycleMet ∧ coversNamedActsAndReferredSubjects ∧ includesDesignatedAuditorFindings ∧ (assemblySittingAtReceipt → daysFromReceipt ≤ 15) ∧ (¬ assemblySittingAtReceipt → daysFromResumption ≤ 15)

/-- Section 179.1. Committee appointment and examination within one year. -/
def implementationReviewCommitteeComplies (designatedAsSoonAsPossible examinedAmendmentAdvisability heardPersonsAndBodies withinOneYearOfTabling : Prop) : Prop :=
  designatedAsSoonAsPossible ∧ examinedAmendmentAdvisability ∧ heardPersonsAndBodies ∧ withinOneYearOfTabling

/-- Section 180. Initial and subsequent funding sources. -/
def fundingSourceComplies (fiscalYear1982To1983 consolidatedRevenueFund annualParliamentaryGrant : Prop) : Prop :=
  (fiscalYear1982To1983 → consolidatedRevenueFund) ∧ (¬ fiscalYear1982To1983 → annualParliamentaryGrant)

/-- Section 181. Historical commencement timetable. -/
def historicalTimetableDutyComplies (verifiedHistoricalApplication adoptedWithinTwelveMonthsOfOctober1982 assemblySitting tabledAtAssembly filedWithAssemblyPresident : Prop) (daysFromAdoption : Nat) : Prop :=
  verifiedHistoricalApplication → adoptedWithinTwelveMonthsOfOctober1982 ∧ daysFromAdoption ≤ 15 ∧ (assemblySitting → tabledAtAssembly) ∧ (¬ assemblySitting → filedWithAssemblyPresident)


/-- Section 179. Report-cycle years, starting with the 14 June 2026 deadline. -/
def implementationReportDeadlineYear (cyclesAfterFirst : Nat) : Nat :=
  2026 + 5 * cyclesAfterFirst

end QuebecLaw.AccessAndPrivacy.FinalProvisionsAndImplementation
