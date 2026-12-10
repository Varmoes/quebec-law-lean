namespace QuebecLaw.EducationMinistry.Provisions028To055

/-- M-15, s. 6.15. -/
def educationInformationResourceUseRequirementAvailable
    (verifiedEditionApplicability : Prop) (coveredBody designatedInformationResourceService notSystemAlreadyDesignatedUnder61 educationManagementOrServicePurpose conditionsProvideAlgorithmicImpactAnalysis : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredBody ∧
    designatedInformationResourceService ∧ notSystemAlreadyDesignatedUnder61 ∧ educationManagementOrServicePurpose ∧ conditionsProvideAlgorithmicImpactAnalysis)

/-- M-15, s. 6.16. -/
def educationInformationPowerConsiderationDutySatisfied
    (verifiedEditionApplicability : Prop) (exercisesSpecifiedEducationInformationPower applicableG103InstrumentsTakenIntoAccount : Prop) : Prop :=
  verifiedEditionApplicability ∧ (exercisesSpecifiedEducationInformationPower → applicableG103InstrumentsTakenIntoAccount)

/-- M-15, s. 6.17. -/
def educationHumanResourcesDisclosureGate
    (verifiedEditionApplicability : Prop) (coveredBody ministerRequiredHumanResourcesInformation necessaryForEducationResourceManagementOrPlanning conformsToFormAndTiming studentIdentifiable otherCoveredIndividualIdentifiable managerWrittenRequestAndAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredBody ∧
    ministerRequiredHumanResourcesInformation ∧ necessaryForEducationResourceManagementOrPlanning ∧ conformsToFormAndTiming ∧ ¬ studentIdentifiable ∧ (otherCoveredIndividualIdentifiable → managerWrittenRequestAndAuthorization))

/-- M-15, s. 6.18. -/
def accessCommissionEducationInformationOversightApplies
    (verifiedEditionApplicability : Prop) (matterConcernsFilingAndCommunicationSystemOrPersonalInformationUseOrDisclosure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (matterConcernsFilingAndCommunicationSystemOrPersonalInformationUseOrDisclosure)

/-- M-15, s. 7. -/
def educationDeputyMinisterAppointmentCompliant (verifiedEditionApplicability : Prop) (governmentAppointedDeputyMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentAppointedDeputyMinister)

/-- M-15, s. 8. -/
def educationDeputyOfficialSignatureConfersAuthority
    (verifiedEditionApplicability : Prop) (signedOfficiallyByDeputy documentWithinDepartmentJurisdiction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (signedOfficiallyByDeputy ∧ documentWithinDepartmentJurisdiction)

/-- M-15, s. 8.1. -/
def educationDeputyWrittenDelegationAvailable
    (verifiedEditionApplicability : Prop) (deputyDelegatedInWriting publicServantOrPositionHolder delegatedDutyWithinSpecifiedExtent : Prop) : Prop :=
  verifiedEditionApplicability ∧ (deputyDelegatedInWriting ∧ publicServantOrPositionHolder ∧ delegatedDutyWithinSpecifiedExtent)

/-- M-15, s. 8.1. The delegation instrument must authorize the particular
subdelegation and identify the eligible recipient. -/
def educationDeputySubdelegationAvailable
    (verifiedEditionApplicability delegationInstrumentAuthorizesSubdelegationOfDuty
      instrumentIdentifiesPublicServantOrPositionHolder : Prop) : Prop :=
  verifiedEditionApplicability ∧ delegationInstrumentAuthorizesSubdelegationOfDuty ∧
    instrumentIdentifiesPublicServantOrPositionHolder

/-- M-15, s. 9. -/
def educationDepartmentOtherPersonnelAppointmentCompliant
    (verifiedEditionApplicability : Prop) (requiredForProperDepartmentAdministration governmentAppointedUnderPublicServiceAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredForProperDepartmentAdministration ∧ governmentAppointedUnderPublicServiceAct)

/-- M-15, s. 10. -/
def educationMinisterResidualStaffDutyDeterminationAvailable
    (verifiedEditionApplicability : Prop) (departmentOfficerOrEmployee dutiesNotExpresslyRegulatedByLawOrGovernment : Prop) : Prop :=
  verifiedEditionApplicability ∧ (departmentOfficerOrEmployee ∧ dutiesNotExpresslyRegulatedByLawOrGovernment)

/-- M-15, s. 11. -/
def educationDepartmentOrdinarySignatureRequirementSatisfied
    (verifiedEditionApplicability : Prop) (signedByMinisterDeputyOrAssistant signedByOtherOfficer budgetApprovalOrLoan ministerWrittenAuthorization validPublishedRegulatoryAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (signedByMinisterDeputyOrAssistant ∨ (signedByOtherOfficer ∧
    ((budgetApprovalOrLoan ∧ validPublishedRegulatoryAuthorization) ∨ (¬ budgetApprovalOrLoan ∧ ministerWrittenAuthorization))))

/-- M-15, s. 11. A Government-permitted facsimile on a prescribed document has signature
validity if countersigned by a person authorized by the Minister. -/
def educationDepartmentFacsimileSignatureValid
    (verifiedEditionApplicability governmentPermittedFacsimileOnThisDocument
      countersignedByMinisterAuthorizedPerson : Prop) : Prop :=
  verifiedEditionApplicability ∧ governmentPermittedFacsimileOnThisDocument ∧
    countersignedByMinisterAuthorizedPerson

/-- M-15, s. 12. -/
def educationArchiveCertifiedCopyAuthentic
    (verifiedEditionApplicability : Prop) (departmentArchiveDocument trueCopyCertifiedByAuthorizedSection11Signer : Prop) : Prop :=
  verifiedEditionApplicability ∧ (departmentArchiveDocument ∧ trueCopyCertifiedByAuthorizedSection11Signer)

/-- M-15, s. 12.1. -/
def educationGovernmentRegulatoryAuthorizationAvailable
    (verifiedEditionApplicability : Prop) (eligibleDeputyAssistantOrOfficer powerOrDutyUnderMinisterResponsibleAct withinApplicableRegulatoryScope : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eligibleDeputyAssistantOrOfficer ∧
    powerOrDutyUnderMinisterResponsibleAct ∧ withinApplicableRegulatoryScope)

/-- M-15, s. 12.1. The regulation takes effect upon Gazette publication
or on a later date stated in it. -/
def educationDelegationRegulationInForce
    (verifiedEditionApplicability publishedInOfficialGazette applicableLaterDateReachedIfAny : Prop) : Prop :=
  verifiedEditionApplicability ∧ publishedInOfficialGazette ∧ applicableLaterDateReachedIfAny

/-- M-15, s. 13. -/
def educationInternationalAgreementAvailable
    (verifiedEditionApplicability : Prop) (qualifiedExternalGovernmentDepartmentOrInternationalOrganizationOrAgency withinMinisterialDuties applicableLegalRequirementsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifiedExternalGovernmentDepartmentOrInternationalOrganizationOrAgency ∧
    withinMinisterialDuties ∧ applicableLegalRequirementsSatisfied)

end QuebecLaw.EducationMinistry.Provisions028To055
