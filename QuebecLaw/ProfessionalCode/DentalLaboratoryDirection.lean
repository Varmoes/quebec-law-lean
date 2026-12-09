namespace QuebecLaw.ProfessionalCode.DentalLaboratoryDirection

/-- Section 187.6. Permit holder must direct work in a covered laboratory. -/
def laboratoryOperationGate
    (equippedForCoveredWork chapterExempt activitiesDirectedByManagementPermitHolder : Prop) : Prop :=
  equippedForCoveredWork ∧ ¬ chapterExempt → activitiesDirectedByManagementPermitHolder

/-- Section 187.7. Office must regulate permit issue and holding and laboratory operation. -/
def laboratoryStandardsDuty
    (setsPermitIssueAndHoldingStandards setsLaboratoryOperatingStandards : Prop) : Prop :=
  setsPermitIssueAndHoldingStandards ∧ setsLaboratoryOperatingStandards

/-- Section 187.8. Written application to the member’s own order. -/
def laboratoryApplication
    (memberOfDenturologistsOrDentalTechnologistsOrder appliedInWritingToOwnOrderSecretary : Prop) : Prop :=
  memberOfDenturologistsOrDentalTechnologistsOrder ∧ appliedInWritingToOwnOrderSecretary

/-- Section 187.9. Issuance duty after meeting standards and paying fees. -/
def laboratoryIssuanceDuty
    (meetsOfficeStandards paidBoardFees boardIssuesPermit : Prop) : Prop :=
  meetsOfficeStandards ∧ paidBoardFees → boardIssuesPermit

/-- Section 187.10. Direct-service exceptions for three professions and specified work. -/
def chapterException
    (naturalPersonDirectClient workInPractice dentist : Prop)
    (prosthesisOrApplianceFabricationOrRepair denturologist prosthesisFabricationOrRepair : Prop)
    (mouthGuardFabrication hygienist : Prop) : Prop :=
  naturalPersonDirectClient ∧ workInPractice ∧ ((dentist ∧ (prosthesisOrApplianceFabricationOrRepair)) ∨ (denturologist ∧ (prosthesisFabricationOrRepair ∨ mouthGuardFabrication)) ∨ (hygienist ∧ mouthGuardFabrication))

end QuebecLaw.ProfessionalCode.DentalLaboratoryDirection
