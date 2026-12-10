namespace QuebecLaw.HistoricalApplianceEfficiency.Provisions001To022

/-- E-1.2 s. 1. Definition by newness, use category and energy source. -/
def applianceWithinDefinition (newAppliance householdCommercialIndustrialOrInstitutional
    electricalOrHydrocarbonFueled : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (newAppliance ∧ householdCommercialIndustrialOrInstitutional ∧
    electricalOrHydrocarbonFueled)

/-- E-1.2 s. 2. Government, departments and agencies bound. -/
def governmentEntityBound (government department agency : Prop) (verifiedHistoricalApplicability :
    Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (government ∨ department ∨ agency)

/-- E-1.2 s. 3. Regulatory power for efficiency and economy standards. -/
def efficiencyRegulationAuthorized (governmentRegulation determinesApplianceOrClass
    fixesEfficiencyOrEconomyStandards : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentRegulation ∧ determinesApplianceOrClass ∧
    fixesEfficiencyOrEconomyStandards)

/-- E-1.2 s. 4. Power to regulate labels, special stamps and packaging information. -/
def labelRegulationAuthorized (governmentRegulation applianceLabelsStampsOrPackagingInformation :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentRegulation ∧
    applianceLabelsStampsOrPackagingInformation)

/-- E-1.2 s. 5. Incorporation of external standards. -/
def externalStandardsMayBeMandatory (regulationMakesMandatory certifyingOrStandardsBodyStandard
    coversEfficiencyEconomyOrLabelling : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (regulationMakesMandatory ∧ certifyingOrStandardsBodyStandard ∧
    coversEfficiencyEconomyOrLabelling)

/-- E-1.2 s. 6. Discretionary manufacturer exception and five-year maximum. -/
def innovationExceptionAvailable (years : Nat) (manufacturer appliancesUseNewTechnology
    noHigherEnergyConsumptionDemonstrated ministerialConditionsMet : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (manufacturer ∧ appliancesUseNewTechnology ∧
    noHigherEnergyConsumptionDemonstrated ∧ ministerialConditionsMet ∧ years ≤ 5)

/-- E-1.2 s. 7. Manufacture and commercial transaction prohibition with a verified territorial
    exception. -/
def nonconformingTransactionProhibited (coveredManufactureOrCommercialDisposition nonconformity
    outsideQuebecMarketingExceptionVerified : Prop) (verifiedHistoricalApplicability : Prop) : Prop
    :=
  verifiedHistoricalApplicability ∧ (coveredManufactureOrCommercialDisposition ∧ nonconformity ∧ ¬
    outsideQuebecMarketingExceptionVerified)

/-- E-1.2 s. 8. Register regulation for manufacturers, vendors and lessors. -/
def registerRegulationAuthorized (governmentRegulation manufacturerVendorOrLessor
    prescribedFormAndImplementationInformation : Prop) (verifiedHistoricalApplicability : Prop) :
    Prop :=
  verifiedHistoricalApplicability ∧ (governmentRegulation ∧ manufacturerVendorOrLessor ∧
    prescribedFormAndImplementationInformation)

/-- E-1.2 s. 9. Written designation from agency personnel. -/
def inspectorDesignationAuthorized (ministerDesignationInWriting energyEfficiencyAgencyPersonnel :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerDesignationInWriting ∧
    energyEfficiencyAgencyPersonnel)

/-- E-1.2 s. 10. Inspection access gate. -/
def coveredPlaceAccessAuthorized (inspector actPurposes reasonableTime coveredAppliancePlace :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspector ∧ actPurposes ∧ reasonableTime ∧
    coveredAppliancePlace)

/-- E-1.2 s. 11. Continued marketing bar until acknowledgment and removal. -/
def stampedApplianceMarketingBar (inspectorAffixedStamp inspectorRecognizedConformity
    inspectorRemovedStamp : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorAffixedStamp ∧ ¬ (inspectorRecognizedConformity ∧
    inspectorRemovedStamp))

/-- E-1.2 s. 11.1. Duty of owners, persons in charge and persons present at a covered place. -/
def inspectionAssistanceRequired (coveredPlace ownerPersonInChargeOrPresent
    inspectorConductingInspection : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPlace ∧ ownerPersonInChargeOrPresent ∧
    inspectorConductingInspection)

/-- E-1.2 s. 11.2. Interference branches during an inspection. -/
def inspectionInterferenceProhibited (inspectorConductingInspection hinderedInspector
    misledByConcealmentOrFalseDeclaration refusedInformation : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorConductingInspection ∧ (hinderedInspector ∨
    misledByConcealmentOrFalseDeclaration ∨ refusedInformation))

/-- E-1.2 s. 12. Identification and signed certificate on request. -/
def inspectorCredentialDutyComplies (requested identifiedSelf providedMinisterSignedCertificate :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requested → identifiedSelf ∧
    providedMinisterSignedCertificate)

/-- E-1.2 s. 13. First-offence fine ranges for confirmed natural or legal persons. -/
def standardsOffenceBaseFine (dollars : Nat) (naturalPerson : Bool)
    (manufacturerContravenedAuthorizedStandard orContravenedSection7 : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((manufacturerContravenedAuthorizedStandard ∨
    orContravenedSection7) ∧ (if naturalPerson then 200 ≤ dollars ∧ dollars ≤ 10000 else 400 ≤
    dollars ∧ dollars ≤ 20000))

/-- E-1.2 s. 14. Register failure attracts the section 13 fine. -/
def registerOffencePenaltyApplies (manufacturerVendorOrLessor failedToKeepPrescribedRegister :
    Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (manufacturerVendorOrLessor ∧ failedToKeepPrescribedRegister)

/-- E-1.2 s. 15. Commercial labelling offence and fine ranges for confirmed natural or legal
    persons. -/
def labelOffenceBaseFine (dollars : Nat) (naturalPerson : Bool) (coveredCommercialTransaction
    missingOrNonconformingLabel : Prop) (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredCommercialTransaction ∧ missingOrNonconformingLabel ∧
    (if naturalPerson then 200 ≤ dollars ∧ dollars ≤ 10000 else 400 ≤ dollars ∧ dollars ≤ 20000))

/-- E-1.2 s. 16. Interference with label or stamp and fine ranges for confirmed natural or legal
    persons. -/
def labelOrStampOffenceBaseFine (dollars : Nat) (naturalPerson : Bool)
    (removedOrAlteredRequiredLabel removedInspectorStamp : Prop) (verifiedHistoricalApplicability :
    Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((removedOrAlteredRequiredLabel ∨ removedInspectorStamp) ∧ (if
    naturalPerson then 400 ≤ dollars ∧ dollars ≤ 5000 else 800 ≤ dollars ∧ dollars ≤ 10000))

/-- E-1.2 s. 17. Obstruction fine ranges for confirmed natural or legal persons. -/
def inspectionObstructionBaseFine (dollars : Nat) (naturalPerson : Bool)
    (obstructedInspectionUnderSections10Through11_2 : Prop) (verifiedHistoricalApplicability :
    Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (obstructedInspectionUnderSections10Through11_2 ∧ (if
    naturalPerson then 200 ≤ dollars ∧ dollars ≤ 1000 else 400 ≤ dollars ∧ dollars ≤ 2000))

/-- E-1.2 s. 18. Multiplier on first-offence fine under sections 13–17. -/
def subsequentOffenceFineDoubles (baseFine repeatFine : Nat)
    (subsequentOffenceUnderSections13Through17 : Prop) (verifiedHistoricalApplicability : Prop) :
    Prop :=
  verifiedHistoricalApplicability ∧ (subsequentOffenceUnderSections13Through17 ∧ repeatFine = 2 *
    baseFine)

/-- E-1.2 s. 19. Historical designation of administering minister. -/
def statutoryMinisterNamed (ministerOfNaturalResourcesAndWildlife : Prop)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfNaturalResourcesAndWildlife)

end QuebecLaw.HistoricalApplianceEfficiency.Provisions001To022
