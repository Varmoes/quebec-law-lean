namespace QuebecLaw.CybersecurityAndDigitalMinistry.Provisions001To019

/-- M-17.1.1, s. 1. -/
def ministryActPublicBodyClassified (verifiedEditionApplicability : Prop) (bodyReferredToBySection2OfG103 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (bodyReferredToBySection2OfG103)

/-- M-17.1.1, s. 2. -/
def ministerDigitalPolicyCoreDutiesSatisfied
    (verifiedEditionApplicability : Prop) (objectivesSet policyStrategiesAndProgramsDeveloped applicationDirectedCoordinatedAndOverseen : Prop) : Prop :=
  verifiedEditionApplicability ∧ (objectivesSet ∧ policyStrategiesAndProgramsDeveloped ∧ applicationDirectedCoordinatedAndOverseen)

/-- M-17.1.1, s. 3. -/
def publicBodyInformationSecurityRequirementOrderAvailable
    (verifiedEditionApplicability : Prop) (coveredPublicBody ministerEstablishedApplicableRequirement implementationRequiredForStatutoryProtection : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPublicBody ∧
    ministerEstablishedApplicableRequirement ∧ implementationRequiredForStatutoryProtection)

/-- M-17.1.1, s. 4. -/
def informationResourcesServiceListPublicationSatisfied
    (verifiedEditionApplicability : Prop) (ministerDeterminedServicesInWriting listAndAmendmentsPublishedOnDepartmentWebsite publishedWithinReasonableTime : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerDeterminedServicesInWriting ∧
    listAndAmendmentsPublishedOnDepartmentWebsite ∧ publishedWithinReasonableTime)

/-- M-17.1.1, s. 5. -/
def ministerInformationSafeguardsDutySatisfied
    (verifiedEditionApplicability : Prop) (ministerHoldsPublicBodyInformation confidentialityIntegrityAvailabilityStandardsMaintained : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerHoldsPublicBodyInformation → confidentialityIntegrityAvailabilityStandardsMaintained)

/-- M-17.1.1, s. 5.1. -/
def certificationAndSignatureServiceOrderCompliant
    (verifiedEditionApplicability : Prop) (coveredServicesAndProvisionTermsSpecified compulsoryUseCasesAndConditionsSpecified concernsCertificationAndDirectory c11Section52PolicyStatementIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredServicesAndProvisionTermsSpecified ∧
    compulsoryUseCasesAndConditionsSpecified ∧ (concernsCertificationAndDirectory → c11Section52PolicyStatementIncluded))

/-- M-17.1.1, s. 5.2. -/
def telecomNetworkProjectClassifiedAsInformationResourceProject
    (verifiedEditionApplicability : Prop) (publicBodyProject developsOrImprovesTelecomNetwork : Prop) : Prop :=
  verifiedEditionApplicability ∧ (publicBodyProject ∧ developsOrImprovesTelecomNetwork)

/-- M-17.1.1, s. 5.2(4). Both archive editions mark this paragraph as awaiting commencement. -/
def archivedPublicBodyTelecommunicationsServiceUseRequired
    (verifiedEditionApplicability independentlyVerifiedParagraphCommencement publicBody
      serviceDeterminedInMinisterialOfferingUnderSection4ParagraphThree : Prop) : Prop :=
  verifiedEditionApplicability ∧ independentlyVerifiedParagraphCommencement ∧ publicBody ∧
    serviceDeterminedInMinisterialOfferingUnderSection4ParagraphThree

/-- M-17.1.1, s. 5.3. -/
def designatedConnectivityPropertyAccessGate
    (verifiedEditionApplicability : Prop) (ministerDesignatedPerson reasonableTime authorizedPreparatoryPurpose statutoryAuthorizationsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerDesignatedPerson ∧
    reasonableTime ∧ authorizedPreparatoryPurpose ∧ statutoryAuthorizationsSatisfied)

/-- M-17.1.1, s. 6. -/
def ministerBrokerCatalogueDutySatisfied
    (verifiedEditionApplicability : Prop) (catalogueOfCloudAndSpecializedTechnologyOfferings needsOfPublicBodiesAddressed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (catalogueOfCloudAndSpecializedTechnologyOfferings ∧ needsOfPublicBodiesAddressed)

/-- M-17.1.1, s. 7. -/
def ministerServiceExtensionAvailable
    (verifiedEditionApplicability : Prop) (otherPersonOrEntityDesignated productCoveredByListedSections : Prop) : Prop :=
  verifiedEditionApplicability ∧ (otherPersonOrEntityDesignated ∧ productCoveredByListedSections)

/-- M-17.1.1, s. 8. -/
def ministerExternalAgreementAuthority
    (verifiedEditionApplicability : Prop) (withinMinisterFunctions qualifyingExternalGovernmentOrInternationalParty applicableLegislativeConditionsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinMinisterFunctions ∧
    qualifyingExternalGovernmentOrInternationalParty ∧ applicableLegislativeConditionsSatisfied)

/-- M-17.1.1, s. 9. -/
def expertCommitteeCompensationPermitted
    (verifiedEditionApplicability : Prop) (memberOfExpertCommittee governmentExceptionAndConditionsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (memberOfExpertCommittee ∧ governmentExceptionAndConditionsSatisfied)

/-- M-17.1.1, s. 10. -/
def ministerServiceRemunerationRequirementsSatisfied
    (verifiedEditionApplicability : Prop) (treasuryBoardApproved tariffAndAmendmentsPublishedReasonablyPromptlyOnDepartmentSite : Prop) : Prop :=
  verifiedEditionApplicability ∧ (treasuryBoardApproved ∧ tariffAndAmendmentsPublishedReasonablyPromptlyOnDepartmentSite)

/-- M-17.1.1, s. 10.1. -/
def governmentDigitalPilotDurationCompliant
    (verifiedEditionApplicability : Prop) (governmentAuthorized qualifyingStatutoryPurpose : Prop) (initialYears extensionYears : Nat) (governmentApprovedExtension : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentAuthorized ∧
    qualifyingStatutoryPurpose ∧ initialYears ≤ 3 ∧ extensionYears ≤ 1 ∧ (0 < extensionYears → governmentApprovedExtension))

/-- M-17.1.1, s. 10.2. -/
def governmentDigitalAttestationClassified
    (verifiedEditionApplicability : Prop) (technologyBasedDocument establishesAuthenticityOrVeracityOfPersonInformationOrFact : Prop) : Prop :=
  verifiedEditionApplicability ∧ (technologyBasedDocument ∧ establishesAuthenticityOrVeracityOfPersonInformationOrFact)

/-- M-17.1.1, s. 10.3. -/
def governmentDigitalIdentityImpositionProhibited
    (verifiedEditionApplicability : Prop) (actorPublicBody imposedUseOnPerson asConditionOfGovernmentServiceDelivery : Prop) : Prop :=
  verifiedEditionApplicability ∧ (actorPublicBody ∧ imposedUseOnPerson ∧ asConditionOfGovernmentServiceDelivery)

/-- M-17.1.1, s. 10.4. -/
def digitalIdentityPersonalInformationGovernanceAvailable
    (verifiedEditionApplicability : Prop) (withinCentralGovernanceFunction informationNecessaryForIdentificationOrAuthentication : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinCentralGovernanceFunction ∧ informationNecessaryForIdentificationOrAuthentication)

/-- M-17.1.1, s. 10.5. -/
def publicBodyDigitalIdentityServiceUseRequired
    (verifiedEditionApplicability : Prop) (coveredPublicBody coveredServiceDeterminedUnderSection4 governmentExemptedBody : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPublicBody ∧ coveredServiceDeterminedUnderSection4 ∧ ¬ governmentExemptedBody)

/-- M-17.1.1, s. 10.6. -/
def officialDigitalDataSourceNecessityGate
    (verifiedEditionApplicability : Prop) (ministerActingAsOfficialSource withinChapterPurpose coveredCollectionUseOrCommunication necessaryForPurpose : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerActingAsOfficialSource ∧
    withinChapterPurpose ∧ coveredCollectionUseOrCommunication ∧ necessaryForPurpose)

end QuebecLaw.CybersecurityAndDigitalMinistry.Provisions001To019
