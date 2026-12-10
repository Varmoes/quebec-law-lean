namespace QuebecLaw.MunicipalTaxation.Provisions401To440


/-- Section 243.11. Qualifying objective must be the main and immediate cause; direct relation to beneficiaries is unnecessary. -/
def userActivityObjectiveGate
    (qualifyingObjectiveMainAndImmediateCause : Prop) : Prop :=
  qualifyingObjectiveMainAndImmediateCause

/-- Section 243.12. Ordinary January 1 floor and exception for timely application arising from a qualifying alteration. -/
def recognitionStartDateGate
    (start ordinaryJanuary1 alterationEffective monthsAfterNotice : Nat) (triggeringAlterationMayMakeApplicantTaxDebtor : Prop) : Prop :=
  ordinaryJanuary1 ≤ start ∨ (triggeringAlterationMayMakeApplicantTaxDebtor ∧ monthsAfterNotice ≤ 12 ∧ alterationEffective ≤ start)

/-- Section 243.13. Three means by which recognition ceases under the referenced subdivisions. -/
def recognitionCeases
    (lapseByLaw revoked declaredLapsedOnReview : Prop) : Prop :=
  lapseByLaw ∨ revoked ∨ declaredLapsedOnReview

/-- Section 243.14. Deeming rule for qualifying section 204 references concerning the recognized immovable. -/
def recognitionDeemingGate
    (recognitionInForce sameImmovable coveredSection204Reference expresslyExcluded : Prop) : Prop :=
  recognitionInForce ∧ sameImmovable ∧ coveredSection204Reference ∧ ¬ expresslyExcluded

/-- Section 243.15. Roll change and association assessment cessation pathways. -/
def recognitionLapsesByLaw
    (rollAltered lostImmovableOrRollEntry lostOwnerLesseeOrOccupantRole lostRecognitionConnection exemptionFromAssociationAssessment assessmentCeases : Prop) : Prop :=
  (rollAltered ∧ (lostImmovableOrRollEntry ∨ lostOwnerLesseeOrOccupantRole ∨ lostRecognitionConnection)) ∨ (exemptionFromAssociationAssessment ∧ assessmentCeases)

/-- Section 243.16. Distinct effective-date rules for roll alteration and assessment cessation. -/
def recognitionLapseDate
    (associationAssessmentRoute : Bool) (alterationDate fiscalYearJanuary1 lapseDate : Nat) : Prop :=
  lapseDate = if associationAssessmentRoute then fiscalYearJanuary1 else alterationDate

/-- Section 243.17. Commission may revoke on own initiative or request of municipality where property is situated if a condition fails. -/
def recognitionRevocationGate
    (conditionNoLongerMet ownInitiative qualifyingMunicipalRequest : Prop) : Prop :=
  conditionNoLongerMet ∧ (ownInitiative ∨ qualifyingMunicipalRequest)

/-- Section 243.18. Commission fixes date at or after January 1 of the relevant request or decision year. -/
def recognitionRevocationDateGate
    (effectiveDate requestYearJanuary1 decisionYearJanuary1 : Nat) (actsOnRequest : Bool) : Prop :=
  (if actsOnRequest then requestYearJanuary1 else decisionYearJanuary1) ≤ effectiveDate

/-- Section 243.19. Recognized person with recognition in force must periodically establish continued conditions. -/
def periodicComplianceDemonstrationRequired
    (recognitionInForce : Prop) : Prop :=
  recognitionInForce

/-- Section 243.20. Written review notice after five years for the section 243.4 route or nine otherwise. -/
def reviewNoticeDue
    (recognitionInForce : Prop) (shortCycle : Bool) (elapsedYears : Nat) : Prop :=
  recognitionInForce ∧ (if shortCycle then 5 else 9) ≤ elapsedYears

/-- Section 243.21. Hearing required where necessary or timely requested by the municipality within the statutory post-deadline period. -/
def periodicReviewHearingRequired
    (commissionConsidersNecessary municipalityRequests : Prop) (requestByDayTen : Prop) : Prop :=
  commissionConsidersNecessary ∨ (municipalityRequests ∧ requestByDayTen)

/-- Section 243.22. Confirmation if conditions continue to Commission’s satisfaction; otherwise declaration of lapse. -/
def confirmRecognitionOnReview
    (commissionSatisfiedConditionsContinue : Prop) : Prop :=
  commissionSatisfiedConditionsContinue

/-- Section 243.23. Consultation paths for grant, specified revocation, and specified confirmation. -/
def municipalConsultationRequired
    (beforeGrant revocationNotRequestedByMunicipality confirmationWithAllRequestedDocuments : Prop) : Prop :=
  beforeGrant ∨ revocationNotRequestedByMunicipality ∨ confirmationWithAllRequestedDocuments

/-- Section 243.24. Ordinary period to transmit municipal opinion. -/
def municipalOpinionWithinPeriod
    (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 90

/-- Section 243.25. Financial statements on request for covered applicant or other user. -/
def financialStatementFilingRequired
    (coveredApplicantOrUser commissionRequests municipalityRequests : Prop) : Prop :=
  coveredApplicantOrUser ∧ (commissionRequests ∨ municipalityRequests)

/-- Section 244.1. By-law must fall within in-force regulation and permitted financing objects. -/
def municipalTariffAuthorityGate
    (validBylaw regulationInForce coveredFinancing : Prop) : Prop :=
  validBylaw ∧ regulationInForce ∧ coveredFinancing

/-- Section 244.2. Local independent source, value-based tax exclusion, benefit compatibility and RCM fixed amount limit. -/
def tariffRevenueSourceGate
    (localIndependent valueBasedTax incompatibleWithBenefitRule restrictedRCM punctualOrSubscriptionFixedAmount : Prop) : Prop :=
  localIndependent ∧ ¬ valueBasedTax ∧ ¬ incompatibleWithBenefitRule ∧ (¬ restrictedRCM ∨ punctualOrSubscriptionFixedAmount)

/-- Section 244.3. Actual use or benefit, availability or future benefit subject to punctual fixed amount exception, and application-processing deemed benefit. -/
def debtorBenefitGate
    (actualUseOrBenefit availableOrPotentialBenefit punctualFixedAmount deemedApplicationBenefit : Prop) : Prop :=
  actualUseOrBenefit ∨ (availableOrPotentialBenefit ∧ ¬ punctualFixedAmount) ∨ deemedApplicationBenefit

/-- Section 244.4. Excess revenue may retain benefit connection under sound management or qualifying higher-than-expected use. -/
def tariffExcessCompatible
    (exceedsExpenses justifiedBySoundManagement punctualFixedUseAmount justifiedByHigherThanExpectedUse : Prop) : Prop :=
  ¬ exceedsExpenses ∨ justifiedBySoundManagement ∨ (punctualFixedUseAmount ∧ justifiedByHigherThanExpectedUse)

/-- Section 244.5. By-law may prescribe distinct financing rules by class or combination. -/
def bylawMayVaryByClass
    (establishedClassOrCombination differentiationWithinStatutoryScope : Prop) : Prop :=
  establishedClassOrCombination ∧ differentiationWithinStatutoryScope

/-- Section 244.6. By-law may require metering to compute payable amount. -/
def meteringBylawGate
    (measuringInstrumentEnablesAmountComputation : Prop) : Prop :=
  measuringInstrumentEnablesAmountComputation

/-- Section 244.7. Owner compensation is deemed property tax when owner is named on roll for relevant unit. -/
def compensationDeemedPropertyTax
    (compensationRequiredAsOwner ownerNamedOnUnitRoll : Prop) : Prop :=
  compensationRequiredAsOwner ∧ ownerNamedOnUnitRoll

/-- Section 244.7.1. By-law agricultural basis disclosure and separate part for mixed-unit liability both in by-law and payment request. -/
def agriculturalTariffDisclosureGate
    (isPropertyTaxOrCompensation clearBylawIndication mixedUnitLiability bylawShowsAgriculturalPart requestShowsPartSeparately : Prop) : Prop :=
  (isPropertyTaxOrCompensation → clearBylawIndication) ∧ (mixedUnitLiability → bylawShowsAgriculturalPart ∧ requestShowsPartSeparately)

/-- Section 244.8. General collection rules apply to tax or compensation absent by-law terms. -/
def defaultCollectionRulesApply
    (bylawCollectionTerms taxOrCompensationTariff : Prop) : Prop :=
  ¬ bylawCollectionTerms ∧ taxOrCompensationTariff

/-- Section 244.9. Loan instrument specifies tariff mode, tax base and class of debtors. -/
def loanTariffInstrumentGate
    (specifiesMode taxBase debtorClass : Prop) : Prop :=
  specifiesMode ∧ taxBase ∧ debtorClass

/-- Section 244.10. Sections 244.1–244.9 prevail over inconsistent general or special law. -/
def tariffOverrideApplies
    (withinSections244_1Through244_9 conflictingGeneralLawOrSpecialAct : Prop) : Prop :=
  withinSections244_1Through244_9 ∧ conflictingGeneralLawOrSpecialAct


end QuebecLaw.MunicipalTaxation.Provisions401To440
