namespace QuebecLaw.EnergyEfficiencyProducts.Provisions001To073

/-- N-1.01 s. 20. Covers new products that consume energy or measurably affect consumption. -/
def energyEfficiencyProductDefinitionMet (newProduct consumesEnergy measurableEffectOnEnergyConsumption
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (newProduct ∧ (consumesEnergy ∨ measurableEffectOnEnergyConsumption))

/-- N-1.01 s. 21. Rulemaking for product classes. -/
def energyProductStandardsRegulationAuthorized (governmentRegulation coveredProductOrCategory
    energyEfficiencyOrConservationStandards : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ coveredProductOrCategory ∧
    energyEfficiencyOrConservationStandards)

/-- N-1.01 s. 22. Authority over labels, special stamps and product packaging. -/
def energyProductLabelRegulationAuthorized (governmentRegulation labelingStampOrPackagingInformation :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ labelingStampOrPackagingInformation)

/-- N-1.01 s. 23. External standards incorporation. -/
def externalEnergyProductStandardCanBeMadeMandatory (incorporatedByRegulation
    certifyingOrStandardsBodySetStandard coveredEfficiencyConservationOrLabeling : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (incorporatedByRegulation ∧ certifyingOrStandardsBodySetStandard ∧
    coveredEfficiencyConservationOrLabeling)

/-- N-1.01 s. 24. Five-year ministerial exception using equivalent or lower consumption. -/
def energyProductInnovativeStandardExceptionAvailable (years : Nat) (manufacturer innovativeTechnology
    demonstratedNoHigherEnergyConsumption ministerialConditionsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (manufacturer ∧ innovativeTechnology ∧
    demonstratedNoHigherEnergyConsumption ∧ ministerialConditionsMet ∧ years ≤ 5)

/-- N-1.01 s. 25. Commercial and manufacture prohibition with exclusive export-market exception. -/
def nonconformingEnergyProductTransactionProhibited (coveredManufactureOrCommercialDisposition
    failsApplicableStandards marketedExclusivelyOutsideQuebec : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredManufactureOrCommercialDisposition ∧ failsApplicableStandards
    ∧ ¬ marketedExclusivelyOutsideQuebec)

/-- N-1.01 s. 26. Recordkeeping regulation. -/
def energyProductRegisterRegulationAuthorized (governmentRegulation
    coveredManufacturerVendorRenterOrLessor prescribedRecordOfActImplementation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ coveredManufacturerVendorRenterOrLessor ∧
    prescribedRecordOfActImplementation)

/-- N-1.01 s. 27. Ministerial inspector authority. -/
def energyProductInspectorAppointmentCore (ministerAuthorized verificationOfActOrRegulations : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerAuthorized ∧ verificationOfActOrRegulations)

/-- N-1.01 s. 28. Inspector and accompanying person's credential duty. -/
def energyProductInspectionIdentificationDutyComplies (credentialRequest
    producedIdentificationAndAppointmentProof : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (credentialRequest → producedIdentificationAndAppointmentProof)

/-- N-1.01 s. 29. Protection from prosecution for official acts. -/
def energyProductInspectionGoodFaithImmunity (inspectorOrAccompanyingPerson officialAct goodFaith
    withinFunctions : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (inspectorOrAccompanyingPerson ∧ officialAct ∧ goodFaith ∧
    withinFunctions)

/-- N-1.01 s. 30. Obstruction prohibition. -/
def energyProductInspectionObstructionProhibited (hinderedInspectorOrAccompanyingPerson
    withinInspectionFunctions : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (hinderedInspectorOrAccompanyingPerson ∧ withinInspectionFunctions)

/-- N-1.01 s. 31. Modelling refusal and false or misleading statements. -/
def energyProductInspectionInformationViolation (refusedRequiredInformationOrDocument
    falseOrMisleadingInspectionStatementMadeConcurredInOrAuthorized : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (refusedRequiredInformationOrDocument ∨
    falseOrMisleadingInspectionStatementMadeConcurredInOrAuthorized)

/-- N-1.01 s. 32. Restriction until confirmation and removal. -/
def energyProductSpecialStampMarketingRestrictionApplies (inspectorAffixedSpecialStamp
    inspectorConfirmedConformity inspectorRemovedStamp : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (inspectorAffixedSpecialStamp ∧ ¬ (inspectorConfirmedConformity ∧
    inspectorRemovedStamp))

/-- N-1.01 s. 33. Base fine for either inspection offence. -/
def energyProductInspectionBaseFineInRange (dollars : Nat) (contravenesSection30Or31 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenesSection30Or31 ∧ 1000 ≤ dollars ∧ dollars ≤ 2000)

/-- N-1.01 s. 36. Base fine with natural-person and legal-person branches. -/
def energyProductNonconformityBaseFineInRange (dollars : Nat) (naturalPerson : Bool)
    (manufacturerViolatesAuthorizedStandardOrPersonContravenes25 : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (manufacturerViolatesAuthorizedStandardOrPersonContravenes25 ∧ (if
    naturalPerson then 500 ≤ dollars ∧ dollars ≤ 10000 else 1000 ≤ dollars ∧ dollars ≤ 20000))

/-- N-1.01 s. 37. Application of section 36 fine. -/
def energyProductRecordkeepingPenaltyApplies (coveredManufacturerVendorRenterOrLessor
    failedPrescribedRegister : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredManufacturerVendorRenterOrLessor ∧ failedPrescribedRegister)

/-- N-1.01 s. 38. Commercial mislabeling offence and base range. -/
def energyProductMislabelingBaseFineInRange (dollars : Nat) (naturalPerson : Bool)
    (coveredCommercialDisposition missingOrNonconformingLabel : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCommercialDisposition ∧ missingOrNonconformingLabel ∧ (if
    naturalPerson then 500 ≤ dollars ∧ dollars ≤ 10000 else 1000 ≤ dollars ∧ dollars ≤ 20000))

/-- N-1.01 s. 39. Offence grounds and base range. -/
def energyProductLabelOrStampInterferenceFineInRange (dollars : Nat) (naturalPerson : Bool)
    (removedOrAlteredRequiredLabel removedInspectorStamp : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ ((removedOrAlteredRequiredLabel ∨ removedInspectorStamp) ∧ (if
    naturalPerson then 1000 ≤ dollars ∧ dollars ≤ 5000 else 1500 ≤ dollars ∧ dollars ≤ 10000))

/-- N-1.01 s. 40. Statutory multiplier. -/
def energyProductRepeatOffenceFineDoubled (ordinaryFine doubledFine : Nat)
    (secondOrSubsequentCoveredOffence : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (secondOrSubsequentCoveredOffence ∧ doubledFine = 2 * ordinaryFine)

/-- N-1.01 s. 71. Public entities bound. -/
def energyProductStandardsActBindsPublicEntity (government department governmentBody : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (government ∨ department ∨ governmentBody)

/-- N-1.01 s. 72. Minister charged under the archived text. -/
def energyProductStandardsMinisterResponsible (ministerOfSustainableDevelopmentEnvironmentAndParks :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOfSustainableDevelopmentEnvironmentAndParks)

end QuebecLaw.EnergyEfficiencyProducts.Provisions001To073
