namespace QuebecLaw.PublicContracting.ConstructionContractSchedules

/-- Schedule 1, clauses 1, 2 and 5. Gate and capped difference in the same monetary units. -/
def tenderBondAmount (acceptedPrice subsequentAcceptedPrice cap amount : Nat)
    (verifiedHistoricalVersionApplies contractorConsented timelyWrittenAcceptance
      failedToSignConformingContract failedToProvideRequiredGuaranteeOrDocument : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ contractorConsented ∧ timelyWrittenAcceptance ∧
    (failedToSignConformingContract ∨ failedToProvideRequiredGuaranteeOrDocument) ∧
    amount = min cap (subsequentAcceptedPrice - acceptedPrice)

/-- Schedule 2, clauses 3 and 6. Assumption and applicable work obligation following notice. -/
def performanceBondWorkDeadline (noticeDay dueDay : Nat)
    (verifiedHistoricalVersionApplies contractorConsented contractorFailedToPerform
      suretyReceivedWrittenNoticeFromPublicBody workRequired : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ contractorConsented ∧ contractorFailedToPerform ∧
    suretyReceivedWrittenNoticeFromPublicBody ∧ workRequired ∧ dueDay = noticeDay + 15

/-- Schedule 2, clauses 4 and 6. Fault notice must be in writing to the contractor. -/
def performanceBondFaultNoticeQualifies
    (verifiedHistoricalVersionApplies contractorConsented
      publicBodyGaveContractorWrittenNoticeOfFaultBeforeSecondAcceptanceAnniversary : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ contractorConsented ∧
    publicBodyGaveContractorWrittenNoticeOfFaultBeforeSecondAcceptanceAnniversary

/-- Schedule 3, clause 2. Each input includes the qualifiers of its statutory category. -/
def labourMaterialsServicesBondCreditor
    (verifiedHistoricalVersionApplies contractorSubcontractor
      qualifyingExclusiveWorkVendorOrLessor speciallyPreparedMaterialsSupplier
      cnesstContractContribution ccqContractContribution : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧
    (contractorSubcontractor ∨ qualifyingExclusiveWorkVendorOrLessor ∨
      speciallyPreparedMaterialsSupplier ∨ cnesstContractContribution ∨ ccqContractContribution)

/-- Schedule 3, clauses 4 and 8. Ordinary request route, subject to clause 3. -/
def labourMaterialsServicesBondOrdinaryNoticeComplies
    (daysFromCompletionOrLastSupply daysFromLeaseOrDeliveryStart : Nat)
    (verifiedHistoricalVersionApplies contractorConsented qualifyingCreditor
      paymentRequestSentToSuretyAndContractor directlyContractedWithContractor
      gaveContractorWrittenNoticeWithRequiredParticulars : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ contractorConsented ∧ qualifyingCreditor ∧
    daysFromCompletionOrLastSupply ≤ 120 ∧ paymentRequestSentToSuretyAndContractor ∧
    (directlyContractedWithContractor ∨
      (daysFromLeaseOrDeliveryStart ≤ 60 ∧ gaveContractorWrittenNoticeWithRequiredParticulars))

/-- Schedule 3, clauses 4 and 8. Special request timing for subcontractor holdbacks. -/
def labourMaterialsServicesBondHoldbackRequestTimely (daysFromHoldbackPayable : Nat)
    (verifiedHistoricalVersionApplies contractorConsented qualifyingSubcontractorHoldback
      paymentRequestSentToSuretyAndContractor : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ contractorConsented ∧ qualifyingSubcontractorHoldback ∧
    daysFromHoldbackPayable ≤ 120 ∧ paymentRequestSentToSuretyAndContractor

/-- Schedule 3, clause 5. Both waiting periods must have expired. -/
def labourMaterialsServicesBondProceedingsPeriodsElapsed
    (daysAfterRequiredNotice daysAfterWorkOrLastSupply : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ 30 ≤ daysAfterRequiredNotice ∧ 90 ≤ daysAfterWorkOrLastSupply

/-- Schedule 6. Qualifiers for each category remain inputs to the category classification. -/
inductive ConstructionChangeExpenseCategory
  | labourAndBenefits
  | additionalTravelAndAccommodation
  | materialsAndAssociatedCharges
  | applicableTaxesAndDuties
  | additionalEquipmentAndToolCosts
  | additionalQualityControl
  | patentRoyaltiesAndRights
  | additionalInsuranceAndSecurityPremiums
  | energyAndHeating
  | wasteAndDebris
  | additionalProtectionsInstallationsAndSafetyDevices
  | otherRequiredAdditionalLabourMaterialsOrEquipment

/-- Schedule 6. Every supported expense must be proven, actual and attributable to the change. -/
def constructionChangeExpenseRecognized
    (expense : ConstructionChangeExpenseCategory)
    (verifiedHistoricalVersionApplies proved actualContractorOrSubcontractorCost
      attributableToChange meetsCategoryRequirements gstOrQst publicBodyExemptFromTax
      employeeHandTool : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ proved ∧ actualContractorOrSubcontractorCost ∧
    attributableToChange ∧ meetsCategoryRequirements ∧
    (match expense with
     | .applicableTaxesAndDuties => ¬ (gstOrQst ∧ publicBodyExemptFromTax)
     | .additionalEquipmentAndToolCosts => ¬ employeeHandTool
     | _ => True)

end QuebecLaw.PublicContracting.ConstructionContractSchedules
