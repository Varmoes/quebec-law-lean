/-! Partial models for M-23.01 archive positions 1–47. -/

namespace QuebecLaw.HistoricalGovernmentCommunications.Provisions001To047

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19940617 ∨ verifiedSaving)


/-- Section 1. Department headed by Minister appointed under Executive Power Act. -/
def ministryUnderMinister (applies : Prop) (ministerOfSupplyAndServices appointedUnderExecutivePowerAct : Prop) : Prop :=
  applies ∧ (ministerOfSupplyAndServices ∧ appointedUnderExecutivePowerAct)

/-- Section 2. Government appointment of deputy minister. -/
def deputyAppointmentCompliant (applies : Prop) (appointedByGovernment publicServiceActCompliedWith : Prop) : Prop :=
  applies ∧ (appointedByGovernment ∧ publicServiceActCompliedWith)

/-- Section 3. Deputy administers department under ministerial direction. -/
def deputyAdministrationDuty (applies : Prop) (deputyMinister departmentAdministrationUnderMinisterDirection : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ departmentAdministrationUnderMinisterDirection)

/-- Section 4. Ministerial authority in performance of deputy's duties. -/
def deputyHasMinisterialAuthority (applies : Prop) (deputyMinister performingDeputyDuties : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ performingDeputyDuties)

/-- Section 5. Written delegation within statutory scope to eligible person. -/
def deputyDelegationPermitted (applies : Prop) (written eligiblePublicServantOrPositionHolder statutoryDuty withinIndicatedScope : Prop) : Prop :=
  applies ∧ (written ∧ eligiblePublicServantOrPositionHolder ∧ statutoryDuty ∧ withinIndicatedScope)

/-- Section 6. Staff appointed and paid under Public Service Act. -/
def ministryStaffingCompliant (applies : Prop) (staffRequired forMinisterDuties appointedAndRemuneratedUnderPublicServiceAct : Prop) : Prop :=
  applies ∧ (staffRequired ∧ forMinisterDuties ∧ appointedAndRemuneratedUnderPublicServiceAct)

/-- Section 7. Policy domain. -/
def procurementPolicyWithinMinisterMandate (applies : Prop) (propertyAcquisitionOrConstruction leaseOrSupply forGovernmentDepartmentOrPublicBody : Prop) : Prop :=
  applies ∧ ((propertyAcquisitionOrConstruction ∨ leaseOrSupply) ∧ forGovernmentDepartmentOrPublicBody)

/-- Section 7.1. Regulatory authority for section 7 subject matter. -/
def governmentMayRegulate (applies : Prop) (section7Matter department publicBody : Prop) : Prop :=
  applies ∧ (section7Matter ∧ (department ∨ publicBody))

/-- Section 7.2. Special by-law approval and exemption gate for covered activities. -/
def exemptionBylawEffective (applies : Prop) (coveredPublicBody exemptionScopeWithinPower bylawsWithSpecialRules governmentApproved treasuryRecommendation ministerAdvised : Prop) : Prop :=
  applies ∧ (coveredPublicBody ∧ exemptionScopeWithinPower ∧ bylawsWithSpecialRules ∧ governmentApproved ∧ treasuryRecommendation ∧ ministerAdvised)

/-- Section 7.3. Different government and Treasury Board authorization routes. -/
def differentRulesAuthorized (applies : Prop) (eligibleBody governmentApprovalRequired governmentAuthorized treasuryRecommended treasuryAuthorized ministerAdvised : Prop) : Prop :=
  applies ∧ (eligibleBody ∧ ministerAdvised ∧ ((governmentApprovalRequired ∧ governmentAuthorized ∧ treasuryRecommended) ∨ (¬ governmentApprovalRequired ∧ treasuryAuthorized)))

/-- Section 7.4. Assignment of sections 7.2 and 7.3 powers to Office of National Assembly. -/
def assemblyOfficeExercisesPowers (applies : Prop) (assemblyDesignatedForAssemblyDuty representationCommission : Prop) : Prop :=
  applies ∧ (assemblyDesignatedForAssemblyDuty ∨ representationCommission)

/-- Section 7.5. Government exemption for paragraph 1 body. -/
def firstCategoryExemptionAuthorized (applies : Prop) (auditorGeneralAct5Paragraph1 governmentExempts conditionsMet : Prop) : Prop :=
  applies ∧ (auditorGeneralAct5Paragraph1 ∧ governmentExempts ∧ conditionsMet)

/-- Section 7.6. Government exemption for paragraph 2 body following Treasury Board recommendation. -/
def secondCategoryExemptionAuthorized (applies : Prop) (auditorGeneralAct5Paragraph2 governmentExempts treasuryRecommends conditionsMet : Prop) : Prop :=
  applies ∧ (auditorGeneralAct5Paragraph2 ∧ governmentExempts ∧ treasuryRecommends ∧ conditionsMet)

/-- Section 7.7. Power to adopt special rules for purposes of sections 7.2 and 7.4. -/
def bodyMayAdoptSpecialRules (applies : Prop) (sections72And74Apply rulesForThoseSections : Prop) : Prop :=
  applies ∧ (sections72And74Apply ∧ rulesForThoseSections)

/-- Section 7.8. Priority with protected former A-6 sections and express later override. -/
def procurementRulesPrevail (applies : Prop) (withinSections71To77 inconsistentStatute protectedFinancialAdministrationSections laterStatuteExpresslyOverrides : Prop) : Prop :=
  applies ∧ (withinSections71To77 ∧ inconsistentStatute ∧ ¬ protectedFinancialAdministrationSections ∧ ¬ laterStatuteExpresslyOverrides)

/-- Section 8. Fee-based services authority. -/
def servicesMayBeSuppliedForConsideration (applies : Prop) (withinStatutoryServiceMandate forConsideration : Prop) : Prop :=
  applies ∧ (withinStatutoryServiceMandate ∧ forConsideration)

/-- Section 8.1. Registration tables submitted for approval and published. -/
def supplierTablesCompliant (applies : Prop) (prescribedCategoriesAndSpecialties submittedForGovernmentApproval publishedInGazette : Prop) : Prop :=
  applies ∧ (prescribedCategoriesAndSpecialties ∧ submittedForGovernmentApproval ∧ publishedInGazette)

/-- Section 9. Five public-body classes, with external statutory findings supplied. -/
def publicBodyClassification (applies : Prop) (treasuryBoard auditedGovernmentEntity statutoryGovernmentDesigneeWithPublicServiceStaff assemblyDesignatedActor qualifyingAssemblyAppointedBodyOtherThanOffice : Prop) : Prop :=
  applies ∧ (treasuryBoard ∨ auditedGovernmentEntity ∨ statutoryGovernmentDesigneeWithPublicServiceStaff ∨ assemblyDesignatedActor ∨ qualifyingAssemblyAppointedBodyOtherThanOffice)

/-- Section 10. Agreement power for competent external governments, international organizations and their designated bodies. -/
def agreementPermitted (applies : Prop) (ministerialPurpose legallyConcluded eligibleCounterparty : Prop) : Prop :=
  applies ∧ (ministerialPurpose ∧ legallyConcluded ∧ eligibleCounterparty)

/-- Section 11. Six-month tabling deadline or 30 days after next opening or resumption. -/
def annualReportTimely (applies : Prop) (tabledInAssembly sitting : Prop) (monthsFromFiscalEnd daysFromNextSessionOrResumption : Nat) : Prop :=
  applies ∧ (tabledInAssembly ∧ ((sitting ∧ monthsFromFiscalEnd ≤ 6) ∨ (¬ sitting ∧ daysFromNextSessionOrResumption ≤ 30)))

/-- Section 12. Effect of Minister or Deputy signature. -/
def departmentDocumentEffectiveBySignature (applies : Prop) (emanatesFromDepartment signedByMinister signedByDeputy : Prop) : Prop :=
  applies ∧ (emanatesFromDepartment ∧ (signedByMinister ∨ signedByDeputy))

/-- Section 13. Qualifying signatories for ministerial attribution. -/
def instrumentHasQualifyingSignature (applies : Prop) (signedByMinister signedByDeputy signedByStaffWithinAuthorization : Prop) : Prop :=
  applies ∧ (signedByMinister ∨ signedByDeputy ∨ signedByStaffWithinAuthorization)

/-- Section 14. Government regulation, conditions and countersignature for facsimile. -/
def facsimileAllowed (applies : Prop) (publishedGovernmentRegulation designatedDocument conditionsMet authorizedCountersignature : Prop) : Prop :=
  applies ∧ (publishedGovernmentRegulation ∧ designatedDocument ∧ conditionsMet ∧ authorizedCountersignature)

/-- Section 15. Authenticity of qualifying departmental records and copies. -/
def departmentalCopyAuthentic (applies : Prop) (emanatesFromDepartmentOrRecords signedOrCertifiedBySection13Person : Prop) : Prop :=
  applies ∧ (emanatesFromDepartmentOrRecords ∧ signedOrCertifiedBySection13Person)

/-- Section 15.1. Financing of corresponding goods and services by statutory funds. -/
def fundFinancingPurposeCovered (applies : Prop) (fundEstablishedUnderSection correspondingGoodsOrServices : Prop) : Prop :=
  applies ∧ (fundEstablishedUnderSection ∧ correspondingGoodsOrServices)

/-- Section 15.2. Government determines fund parameters. -/
def governmentDeterminationComplete (applies : Prop) (assetsAndLiabilities operationDate goodsAndServices chargeableCosts : Prop) : Prop :=
  applies ∧ (assetsAndLiabilities ∧ operationDate ∧ goodsAndServices ∧ chargeableCosts)

/-- Section 15.3. Constituent receipts excluding interest. -/
def fundReceiptQualifies (applies : Prop) (isInterest relevantSalesRevenue eligibleFinanceAdvance appropriatedMinisterialPayment : Prop) : Prop :=
  applies ∧ (¬ isInterest ∧ (relevantSalesRevenue ∨ eligibleFinanceAdvance ∨ appropriatedMinisterialPayment))

/-- Section 15.4. Certification of commitments and payments. -/
def fundCommitmentCertificationMet (applies : Prop) (certifiedBySupplyAndServicesMinister availableBalancesSatisfied : Prop) : Prop :=
  applies ∧ (certifiedBySupplyAndServicesMinister ∧ availableBalancesSatisfied)

/-- Section 15.5. Bidirectional advance authority. -/
def advanceToFundPermitted (applies : Prop) (fromConsolidatedRevenue financeMinister governmentAuthorized conditionsMet : Prop) : Prop :=
  applies ∧ (fromConsolidatedRevenue ∧ financeMinister ∧ governmentAuthorized ∧ conditionsMet)

/-- Section 15.5. Bidirectional advance authority. -/
def advanceBackPermitted (applies : Prop) (financeMinister shortTerm surplusToOperations conditionsMet : Prop) : Prop :=
  applies ∧ (financeMinister ∧ shortTerm ∧ surplusToOperations ∧ conditionsMet)

/-- Section 15.6. Fund pays assigned staff employment costs. -/
def staffCostChargeableToFund (applies : Prop) (assignedUnderPublicServiceAct fundActivity remunerationOrEmploymentCost : Prop) : Prop :=
  applies ∧ (assignedUnderPublicServiceAct ∧ fundActivity ∧ remunerationOrEmploymentCost)

/-- Section 15.7. Surplus transfer at government-determined dates and extent. -/
def fundSurplusTransferRequired (applies : Prop) (fundSurplus governmentDate governmentExtent : Prop) : Prop :=
  applies ∧ (fundSurplus ∧ governmentDate ∧ governmentExtent)

/-- Section 15.8. Listed former Financial Administration Act provisions apply with necessary adaptations. -/
def financialAdministrationRulesApply (applies : Prop) (listedFormerA6Provision statutoryFund : Prop) : Prop :=
  applies ∧ (listedFormerA6Provision ∧ statutoryFund)

/-- Section 15.9. Fiscal year ends March 31. -/
def fundFiscalYearEnds (applies : Prop) (month day : Nat) : Prop :=
  applies ∧ (month = 3 ∧ day = 31)

/-- Section 15.10. Finance Minister pays final judgment sums out of statutory funds when consolidated revenue fund deficient. -/
def judgmentPaymentRequired (applies : Prop) (revenueFundDeficiency finalJudgmentAgainstState executionSumsRequired : Prop) : Prop :=
  applies ∧ (revenueFundDeficiency ∧ finalJudgmentAgainstState ∧ executionSumsRequired)

/-- Section 26. Transfers covered staff, including consent for designated property-corporation employees. -/
def employeeTransfersToMinistry (applies : Prop) (purchasingServiceStaff propertyCorporationStaff governmentDesignated agreesToTransfer : Prop) : Prop :=
  applies ∧ (purchasingServiceStaff ∨ (propertyCorporationStaff ∧ governmentDesignated ∧ agreesToTransfer))

/-- Section 27. Transfer of qualifying appropriations. -/
def appropriationTransferred (applies : Prop) (eligibleOriginalRecipient relatesToDevolvedMatters governmentDetermination : Prop) : Prop :=
  applies ∧ (eligibleOriginalRecipient ∧ relatesToDevolvedMatters ∧ governmentDetermination)

end QuebecLaw.HistoricalGovernmentCommunications.Provisions001To047
