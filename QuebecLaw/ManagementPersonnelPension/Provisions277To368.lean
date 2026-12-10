import Std

namespace QuebecLaw.ManagementPersonnelPension.Provisions277To368

/-- R-12.1, s. 195.2. -/
def sureteOutboundAccruedValueCap (verifiedApplicableVersion : Prop)
    (accruedValue equivalentValue transferBeforeInterest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (transferBeforeInterest = min accruedValue equivalentValue)

/-- R-12.1, s. 196. -/
def managementPlanRegulationConsultation (verifiedApplicableVersion : Prop)
    (coveredGovernmentRegulation committeeConsultedByRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredGovernmentRegulation → committeeConsultedByRetraiteQuebec)

/-- R-12.1, s. 196.1. -/
def regulationUnderR10Consultation (verifiedApplicableVersion : Prop)
    (specifiedR10PowerUsedForManagementPlan applicableCommitteeConsultedUnder196 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedR10PowerUsedForManagementPlan → applicableCommitteeConsultedUnder196)

/-- R-12.1, s. 196.2. -/
def managementPensionCommitteeExists (verifiedApplicableVersion : Prop)
    (committeeForManagementPensionPlanEstablished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeForManagementPensionPlanEstablished)

/-- R-12.1, s. 196.3. -/
def managementPensionCommitteeHeadcount (verifiedApplicableVersion : Prop)
    (governmentAppointed chairAppointed : Prop) (otherMembers termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppointed ∧ chairAppointed ∧ otherMembers = 16 ∧ termYears ≤ 2)

/-- R-12.1, s. 196.4. -/
def excludeRetraiteQuebecOfficerFromCommittee (verifiedApplicableVersion : Prop)
    (chiefExecutiveVicePresidentOrEmployee sittingOnCommittee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefExecutiveVicePresidentOrEmployee → ¬ sittingOnCommittee)

/-- R-12.1, s. 196.5. -/
def committeeFinancialStatementApproval (verifiedApplicableVersion : Prop)
    (auditCommitteeRecommendation financialStatementsApproved : Prop) (daysAfterRecommendation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (auditCommitteeRecommendation → financialStatementsApproved ∧ daysAfterRecommendation ≤ 30)

/-- R-12.1, s. 196.6. -/
def committeeAdditionalServicesCostShare (verifiedApplicableVersion : Prop)
    (requestedAdditionalServices : Prop) (governmentPortion totalCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requestedAdditionalServices → 2 * governmentPortion ≤ totalCost)

/-- R-12.1, s. 196.7. -/
def committeeApplicationRecommendations (verifiedApplicableVersion : Prop)
    (concernsApplicationOfPlan toStatutoryRecipient : Prop) : Prop :=
  verifiedApplicableVersion ∧ (concernsApplicationOfPlan ∧ toStatutoryRecipient)

/-- R-12.1, s. 196.8. -/
def committeeTermHoldover (verifiedApplicableVersion : Prop)
    (termExpired reappointed replaced : Prop) : Prop :=
  verifiedApplicableVersion ∧ (termExpired ∧ ¬ reappointed ∧ ¬ replaced)

/-- R-12.1, s. 196.9. -/
def managementCommitteeTemporaryChair (verifiedApplicableVersion : Prop)
    (chairAbsentOrUnable replacedByR10CommitteeChair : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chairAbsentOrUnable → replacedByR10CommitteeChair)

/-- R-12.1, s. 196.10. -/
def managementCommitteeRemuneration (verifiedApplicableVersion : Prop)
    (isChair remunerated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ isChair → ¬ remunerated)

/-- R-12.1, s. 196.11. -/
def pensionCommitteeQuorum (verifiedApplicableVersion : Prop)
    (chairPresent : Prop) (present employeesAndBeneficiaries government : Nat) : Prop :=
  verifiedApplicableVersion ∧ (chairPresent ∧ 11 ≤ present ∧ 5 ≤ employeesAndBeneficiaries ∧ 5 ≤ government)

/-- R-12.1, s. 196.12. -/
def pensionChairMayVote (verifiedApplicableVersion : Prop)
    (tie barredResolution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (tie ∧ ¬ barredResolution)

/-- R-12.1, s. 196.13. -/
def pensionCommitteeSecretary (verifiedApplicableVersion : Prop)
    (retraiteQuebecEmployee isRetraiteQuebecSecretary designated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retraiteQuebecEmployee ∧ ¬ isRetraiteQuebecSecretary ∧ designated)

/-- R-12.1, s. 196.14. -/
def pensionCommitteeBylawEffective (verifiedApplicableVersion : Prop)
    (bylawApprovedByGovernment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bylawApprovedByGovernment)

/-- R-12.1, s. 196.15. -/
def certifiedCommitteeMinutes (verifiedApplicableVersion : Prop)
    (minutesApproved certifiedByAuthorizedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (minutesApproved ∧ certifiedByAuthorizedPerson)

/-- R-12.1, s. 196.16. -/
def committeeDelegationToSubcommittee (verifiedApplicableVersion : Prop)
    (delegationToSubcommittee : Prop) (subparagraph : Nat) : Prop :=
  verifiedApplicableVersion ∧ (delegationToSubcommittee ∧ (subparagraph = 1 ∨ subparagraph = 3))

/-- R-12.1, s. 196.17. -/
def committeeGoodFaithProtection (verifiedApplicableVersion : Prop)
    (committeeSubcommitteeOrMember actOrOmissionInFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeSubcommitteeOrMember ∧ actOrOmissionInFunctions ∧ goodFaith)

/-- R-12.1, s. 196.18. -/
def ordinaryPensionReexaminationRequest (verifiedApplicableVersion : Prop)
    (eligibleEmployeeOrBeneficiary coveredDecision filedWithRetraiteQuebecWithinOneYearOfSending : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleEmployeeOrBeneficiary ∧ coveredDecision ∧ filedWithRetraiteQuebecWithinOneYearOfSending)

/-- R-12.1, s. 196.19. -/
def pensionReexaminationTie (verifiedApplicableVersion : Prop)
    (opinionsEquallyDivided originalDecisionMaintained referredToArbitrator : Prop) : Prop :=
  verifiedApplicableVersion ∧ (opinionsEquallyDivided → originalDecisionMaintained ∧ referredToArbitrator)

/-- R-12.1, s. 196.20. -/
def applyForPensionArbitration (verifiedApplicableVersion : Prop)
    (employeeOrBeneficiary applied : Prop) (daysAfterCommitteeDecisionSent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employeeOrBeneficiary ∧ applied ∧ daysAfterCommitteeDecisionSent ≤ 90)

/-- R-12.1, s. 196.21. -/
def associationPensionRepresentation (verifiedApplicableVersion : Prop)
    (employeeOrBeneficiary representedByOwnAssociation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeOrBeneficiary ∧ representedByOwnAssociation)

/-- R-12.1, s. 196.22. -/
def appointPensionArbitrators (verifiedApplicableVersion : Prop)
    (consultedPensionCommittee substituteAppointed : Prop) (arbitrators years : Nat) : Prop :=
  verifiedApplicableVersion ∧ (consultedPensionCommittee ∧ substituteAppointed ∧ arbitrators = 2 ∧ years ≤ 2)

/-- R-12.1, s. 196.23. -/
def pensionArbitrationDecisionDeadline (verifiedApplicableVersion : Prop)
    (promptHearing writtenReasonedDecision agreedExtension : Prop) (daysAfterHearing : Nat) : Prop :=
  verifiedApplicableVersion ∧ (promptHearing ∧ writtenReasonedDecision ∧ (agreedExtension ∨ daysAfterHearing ≤ 90))

/-- R-12.1, s. 196.23.1. -/
def pensionArbitrationIncorporatedProvisions (verifiedApplicableVersion : Prop)
    (labourCodeSections1006To1008 appliedCivilProcedure282And283ToWitnesses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (labourCodeSections1006To1008 ∧ appliedCivilProcedure282And283ToWitnesses)

/-- R-12.1, s. 196.24. -/
def pensionArbitrationCostAllocation (verifiedApplicableVersion : Prop)
    (ordinaryCostsAndArbitratorFeesPaidByRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryCostsAndArbitratorFeesPaidByRetraiteQuebec)

/-- R-12.1, s. 196.25. -/
def pensionArbitratorImmunity (verifiedApplicableVersion : Prop)
    (officialAct doneInFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officialAct ∧ doneInFunctions ∧ goodFaith)

/-- R-12.1, s. 196.26. -/
def pensionArbitratorDecisionFinality (verifiedApplicableVersion : Prop)
    (binding appealAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (binding ∧ ¬ appealAvailable)

/-- R-12.1, s. 196.27. -/
def historicalAnnualCompensationTiming (verifiedApplicableVersion : Prop)
    (compensationEstablished : Prop) (coveredYear establishmentYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2018 ≤ coveredYear ∧ coveredYear ≤ 2022 ∧ compensationEstablished ∧ establishmentYear ≤ coveredYear + 1)

/-- R-12.1, s. 196.28. -/
def compensationNotPaidAfterSurplus (verifiedApplicableVersion : Prop)
    (coveredYear surplus actuarialBenefits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2018 ≤ coveredYear ∧ coveredYear ≤ 2022 ∧ actuarialBenefits ≤ 4 * surplus)

/-- R-12.1, s. 196.29. -/
def employerCompensationMatch (verifiedApplicableVersion : Prop)
    (listedInScheduleIV : Prop) (contributoryAmount compensatoryAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ listedInScheduleIV → contributoryAmount = compensatoryAmount)

/-- R-12.1, s. 196.30. -/
def governmentAnnualContributoryAmount (verifiedApplicableVersion : Prop)
    (salaryBase percentageBasisPoints contributoryAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (10000 * contributoryAmount = salaryBase * percentageBasisPoints)

/-- R-12.1, s. 196.31. -/
def deficiencyTransferCap (verifiedApplicableVersion : Prop)
    (year deficiency transfer : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2017 ≤ year ∧ year ≤ 2022 ∧ 0 < deficiency ∧ transfer ≤ deficiency)

/-- R-12.1, s. 196.32. -/
def annualDeficiencySurplusValuationUpdate (verifiedApplicableVersion : Prop)
    (actualValuationPreparedThisYear requestedUpdate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ actualValuationPreparedThisYear → requestedUpdate)

/-- R-12.1, s. 196.33. -/
def qualifyingEmployerPremiums (verifiedApplicableVersion : Prop)
    (paidUnderListedSections qualifiesUnderIncomeTaxAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidUnderListedSections → qualifiesUnderIncomeTaxAct)

/-- R-12.1, s. 197. -/
def managementPensionPlanAdministrator (verifiedApplicableVersion : Prop)
    (retraiteQuebecResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retraiteQuebecResponsible)

/-- R-12.1, s. 198. -/
def automaticPaymentAge71 (verifiedApplicableVersion : Prop)
    (payableEntitlement stillInPensionableEmploymentAtYearEnd paidByAge71YearEnd paidOnOrAfterRetirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (payableEntitlement → ((stillInPensionableEmploymentAtYearEnd → paidOnOrAfterRetirement) ∧ (¬ stillInPensionableEmploymentAtYearEnd → paidByAge71YearEnd)))

/-- R-12.1, s. 199. -/
def managementRedemptionOfferAcceptance (verifiedApplicableVersion : Prop)
    (acceptedBeforeSixtyDayOfferExpiry cashRequired paidCashBeforeExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptedBeforeSixtyDayOfferExpiry ∧ (cashRequired → paidCashBeforeExpiry))

/-- R-12.1, s. 200. -/
def redemptionReviewSuspendsAcceptance (verifiedApplicableVersion : Prop)
    (appliedForReviewDuringOffer finalDecisionMade requiredToAcceptOrPay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliedForReviewDuringOffer → ¬ finalDecisionMade → ¬ requiredToAcceptOrPay)

/-- R-12.1, s. 201. -/
def managementPre1990RedemptionBenefitCap (verifiedApplicableVersion : Prop)
    (redeemedPre1990Service : Prop) (benefit federalDefinedBenefitLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (redeemedPre1990Service → benefit ≤ federalDefinedBenefitLimit)

/-- R-12.1, s. 202. -/
def managementAbsenceServiceLimits (verifiedApplicableVersion : Prop)
    (creditedAbsence compliesWithPrescribedAnnualTypeAndAggregateLimits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditedAbsence → compliesWithPrescribedAnnualTypeAndAggregateLimits)

/-- R-12.1, s. 203. -/
def managementTransferAgreementAuthorization (verifiedApplicableVersion : Prop)
    (qualifyingPensionBody pensionCommitteeRecommended governmentAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPensionBody ∧ pensionCommitteeRecommended ∧ governmentAuthorized)

/-- R-12.1, s. 204. -/
def ordinaryManagementInterestDefinition (verifiedApplicableVersion : Prop)
    (interestUsedWithoutQualification annualCompounding scheduleVIIApplicableRates : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestUsedWithoutQualification → annualCompounding ∧ scheduleVIIApplicableRates)

/-- R-12.1, s. 205. -/
def historicalContributionInterestScaling (verifiedApplicableVersion : Prop)
    (throughDecember31_1990 : Prop) (scheduledRate actualRate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (throughDecember31_1990 → 10 * actualRate = 9 * scheduledRate)

/-- R-12.1, s. 206. -/
def interestStartForRedeemedService (verifiedApplicableVersion : Prop)
    (redemptionPaymentDate interestStartDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (redemptionPaymentDate = interestStartDate)

/-- R-12.1, s. 207. -/
def scheduleChangeOrderRetroactivity (verifiedApplicableVersion : Prop)
    (authorizedScheduleAmendment : Prop) (monthsBackdated : Nat) : Prop :=
  verifiedApplicableVersion ∧ (authorizedScheduleAmendment ∧ monthsBackdated ≤ 12)

/-- R-12.1, s. 208. -/
def supplementaryBenefitPlanCreation (verifiedApplicableVersion : Prop)
    (designatedEmployeeClasses benefitsPayableFromRetirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedEmployeeClasses ∧ benefitsPayableFromRetirement)

/-- R-12.1, s. 209. -/
def supplementaryPlanValuationFrequency (verifiedApplicableVersion : Prop)
    (actuariesDesignatedByRetraiteQuebec valuationPrepared : Prop) (yearsSincePriorValuation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actuariesDesignatedByRetraiteQuebec ∧ valuationPrepared ∧ yearsSincePriorValuation ≤ 3)

/-- R-12.1, s. 210. -/
def generalManagementBenefitsProtection (verifiedApplicableVersion : Prop)
    (coveredAmounts planPermitsStatutoryException alienatedOrSeized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAmounts → ¬ planPermitsStatutoryException → ¬ alienatedOrSeized)

/-- R-12.1, s. 211. -/
def managementPensionDeclarationSectionScope (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sectionNumber = 139 ∨ sectionNumber = 148)

/-- R-12.1, s. 211.1. -/
def savedPreJuly2002RedemptionProposal (verifiedApplicableVersion : Prop)
    (acceptedBeforeJuly1_2002 section199FormerThirdParagraphApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptedBeforeJuly1_2002 ∧ section199FormerThirdParagraphApplies)

/-- R-12.1, s. 211.2. -/
def presidingJusticeSavedService (verifiedApplicableVersion : Prop)
    (creditedWhileHoldingPresidingJusticeOffice excludedEarlierJusticeService : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditedWhileHoldingPresidingJusticeOffice ∧ ¬ excludedEarlierJusticeService)

/-- R-12.1, s. 211.2.1. -/
def transferredJusticeServiceExcludedFromCredit (verifiedApplicableVersion : Prop)
    (transferredUnderT16Section22430 countsForEligibilityOrCreditAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferredUnderT16Section22430 → ¬ countsForEligibilityOrCreditAmount)

/-- R-12.1, s. 211.3. -/
def sixYearNonindexationValuation (verifiedApplicableVersion : Prop)
    (qualifyingValuationAndTransitionDates reflectsSixYearsWithoutIndexation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingValuationAndTransitionDates → reflectsSixYearsWithoutIndexation)

/-- R-12.1, s. 211.4. -/
def partitionValuationSelectedTransitionRules (verifiedApplicableVersion : Prop)
    (requestAfterJune30_2019 valuationBeforeJuly1_2019 alreadyPensionerOnValuationDate subjectToSpecialSection23Rules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestAfterJune30_2019 ∧ valuationBeforeJuly1_2019 ∧ ¬ alreadyPensionerOnValuationDate ∧ ¬ subjectToSpecialSection23Rules)

/-- R-12.1, s. 211.5. -/
def interimTransferActuarialAssumptions (verifiedApplicableVersion : Prop)
    (valuationForSection203 laterIndependentValuationReportReceived usesAmendedValuationAssumptions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (valuationForSection203 → ¬ laterIndependentValuationReportReceived → usesAmendedValuationAssumptions)

/-- R-12.1, s. 212. -/
def designateMinisterForManagementPensions (verifiedApplicableVersion : Prop)
    (governmentDesignatedMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentDesignatedMinister)

end QuebecLaw.ManagementPersonnelPension.Provisions277To368
