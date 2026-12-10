namespace QuebecLaw.RealEstateBrokerage.LicensingAndResidentialContracts

/-- Section 1. Remunerated owner-side or acquirer-side real estate intermediation. -/
def brokerageContract
    (intermediaryRemunerated clientSeeksSaleOrLeaseWithPotentialBuyerOrLessee clientSeeksPurchaseOrLeaseWithOfferor : Prop) : Prop :=
  intermediaryRemunerated ∧ (clientSeeksSaleOrLeaseWithPotentialBuyerOrLessee ∨ clientSeeksPurchaseOrLeaseWithOfferor)

/-- Section 1.1. Three immovable deeming routes and exchange treated as sale. -/
def deemedImmovable
    (promiseToSellImmovable enterpriseMainlyImmovableByMarketValue mobileHomeOnChassis : Prop) : Prop :=
  promiseToSellImmovable ∨ enterpriseMainlyImmovableByMarketValue ∨ mobileHomeOnChassis

/-- Section 2. Licence or authorization gate for sale or purchase and foreign-authorized lease route. -/
def intermediationPermitted
    (salePurchaseOrForeignAuthorizedLease exemptionUnder3 brokerOrAgencyLicence specialAuthorization : Prop) : Prop :=
  salePurchaseOrForeignAuthorizedLease → (exemptionUnder3 ∨ brokerOrAgencyLicence ∨ specialAuthorization)

/-- Section 2.1. Licence required to use brokerage titles or equivalents that imply licensed status. -/
def restrictedTitleUseCompliant
    (usesRestrictedOrMisleadingTitle holdsRequiredLicence : Prop) : Prop :=
  usesRestrictedOrMisleadingTitle → holdsRequiredLicence

/-- Section 3. Seven qualifying exemptions subject to restricted-title exclusion. -/
def licenceException
    (usesRestrictedTitle professionalActingWithinFunctions forestEngineerForestProperty qualifiedAccountantEnterpriseMatter charteredAdministratorIncidentalNonSection23 authorizedTrustCompanyHoldingOrAdministeringImmovable listedRelativeContractsWithOwnerAboutImmovable soleShareholderContractsWithLegalPerson : Prop) : Prop :=
  ¬ usesRestrictedTitle ∧ (professionalActingWithinFunctions ∨ forestEngineerForestProperty ∨ qualifiedAccountantEnterpriseMatter ∨ charteredAdministratorIncidentalNonSection23 ∨ authorizedTrustCompanyHoldingOrAdministeringImmovable ∨ listedRelativeContractsWithOwnerAboutImmovable ∨ soleShareholderContractsWithLegalPerson)

/-- Section 3.1. Actual performance or preparatory acts of licence holder with intent to contract. -/
def brokerageTransaction
    (licensedIntermediary authorizedIntermediary performingBrokerageContract seekingIntermediaryContract : Prop) : Prop :=
   ((licensedIntermediary ∨ authorizedIntermediary) ∧ performingBrokerageContract) ∨ (licensedIntermediary ∧ seekingIntermediaryContract)

/-- Section 4. Natural person broker licence authorizes intermediary role where performance is personal. -/
def brokerLicenceAuthorizesIntermediation
    (naturalPerson licenceHolder personallyPerformsObligations : Prop) : Prop :=
  naturalPerson ∧ licenceHolder ∧ personallyPerformsObligations

/-- Section 5. Issuance to qualifying broker applicants. -/
def brokerLicenceIssuable
    (applicantMeetsActRequirements : Prop) : Prop :=
  applicantMeetsActRequirements

/-- Section 6. Québec establishment, agency and non-resident routes, and address notification. -/
def brokerEstablishmentCompliant
    (quebecEstablishment actsForAgency establishmentMatchesAgency nonResident hasDesignatedQuebecResidentRepresentative establishmentMatchesRepresentative addressAndChangesReported : Prop) : Prop :=
  quebecEstablishment ∧ (actsForAgency → establishmentMatchesAgency) ∧ ((nonResident ∧ ¬ actsForAgency) → hasDesignatedQuebecResidentRepresentative ∧ establishmentMatchesRepresentative) ∧ addressAndChangesReported

/-- Section 8. Insurance-fund premium or prescribed fallback protection. -/
def brokerInsuranceCompliant
    (fundEstablished premiumPaid approvedInsurance prescribedSecurityOrGuarantee : Prop) : Prop :=
   (fundEstablished → premiumPaid) ∧ (¬ fundEstablished → approvedInsurance ∨ prescribedSecurityOrGuarantee)

/-- Section 9. Automatic suspension for breach of section 8. -/
def brokerLicenceSuspendedByLaw
    (section8Compliant : Prop) : Prop :=
  ¬ section8Compliant

/-- Section 10. Deposit third-party money in prescribed trust account, and pay unclaimed interest to Organization. -/
def trustMoneyCompliant
    (receivedInFunctions belongsToBroker depositedInPrescribedTrustAccount entitledPersonHasUnclaimedInterest interestPaidToOrganization : Prop) : Prop :=
   ((receivedInFunctions ∧ ¬ belongsToBroker) → depositedInPrescribedTrustAccount) ∧ (entitledPersonHasUnclaimedInterest → interestPaidToOrganization)

/-- Section 11. Single agency, no simultaneous independent practice and public representation duty. -/
def agencyRepresentationCompliant
    (actsForAgency actsForOtherAgency worksOnOwnAccount presentsAgencyRolePublicly : Prop) : Prop :=
  actsForAgency → (¬ actsForOtherAgency ∧ ¬ worksOnOwnAccount ∧ presentsAgencyRolePublicly)

/-- Section 12. Agency-representing broker solidarily liable for damage caused by contract breach. -/
def brokerSolidarilyLiable
    (brokerRepresentsAgency breachOfBrokerageContract prejudiceCaused : Prop) : Prop :=
  brokerRepresentsAgency ∧ breachOfBrokerageContract ∧ prejudiceCaused

/-- Section 13. Agency may act through licensed natural persons. -/
def agencyLicenceAuthorizesIntermediation
    (agencyLicence allObligationsPerformedByLicensedNaturalPersonsActingForAgency : Prop) : Prop :=
  agencyLicence ∧ allObligationsPerformedByLicensedNaturalPersonsActingForAgency

/-- Section 14. Licence for qualifying persons or partnerships. -/
def agencyLicenceIssuable
    (personOrPartnership meetsActRequirements : Prop) : Prop :=
  personOrPartnership ∧ meetsActRequirements

/-- Section 15. Agency Québec establishment, non-resident route and address updates. -/
def agencyEstablishmentCompliant
    (quebecEstablishment nonResident designatedQuebecResidentRepresentative establishmentMatchesRepresentative principalAddressAndChangesReported : Prop) : Prop :=
  quebecEstablishment ∧ (nonResident → designatedQuebecResidentRepresentative ∧ establishmentMatchesRepresentative) ∧ principalAddressAndChangesReported

/-- Section 16. Agency must disclose names of its acting brokers and changes. -/
def agencyBrokerDisclosureCompliant
    (namesOfActingLicenceHoldersDisclosed allRelevantChangesReported : Prop) : Prop :=
  namesOfActingLicenceHoldersDisclosed ∧ allRelevantChangesReported

/-- Section 17. Agency insurance-fund premium or prescribed fallback protection. -/
def agencyInsuranceCompliant
    (fundEstablished premiumPaid approvedInsurance prescribedSecurityOrGuarantee : Prop) : Prop :=
  brokerInsuranceCompliant fundEstablished premiumPaid approvedInsurance prescribedSecurityOrGuarantee

/-- Section 18. Agency liability for broker’s fault in functions, with recourse against broker. -/
def agencyLiability
    (brokerOfAgency faultInFunctions resultingInjuryToPersonOrPartnership : Prop) : Prop :=
  brokerOfAgency ∧ faultInFunctions ∧ resultingInjuryToPersonOrPartnership

/-- Section 19. Conduct monitoring and compliance oversight for representative licence holders. -/
def representativeOversightCompliant
    (agencyOrApplicableDirectorOrExecutive overseesRepresentativeBrokers ensuresComplianceWithAct : Prop) : Prop :=
  agencyOrApplicableDirectorOrExecutive → (overseesRepresentativeBrokers ∧ ensuresComplianceWithAct)

/-- Section 20. Agency must ensure directors, executive officers and employees comply. -/
def agencyStaffCompliance
    (directorsExecutiveOfficersAndEmployeesComply : Prop) : Prop :=
  directorsExecutiveOfficersAndEmployeesComply

/-- Section 20.1. Executive officer must hold broker licence and meet activity period. -/
def agencyExecutiveEligible
    (brokerLicence carriedOnActivitiesDuringPrescribedPeriod : Prop) : Prop :=
  brokerLicence ∧ carriedOnActivitiesDuringPrescribedPeriod

/-- Section 21. Honesty, loyalty, competence and conflict disclosure for covered persons. -/
def professionalConductCompliant
    (honesty loyalty competence conflictExists conflictDisclosedAsPrescribed : Prop) : Prop :=
  honesty ∧ loyalty ∧ competence ∧ (conflictExists → conflictDisclosedAsPrescribed)

/-- Section 22. Promotional rules for licence holders, franchisers and other brokerage promoters. -/
def promotionalCommunicationsCompliant
    (coveredPromotionalRepresentationAdvertisingOrInformation compliesWithOrganizationRules : Prop) : Prop :=
  coveredPromotionalRepresentationAdvertisingOrInformation → compliesWithOrganizationRules

/-- Section 22.1. Agency broker may practise through controlled corporation, with solidary corporate exposure. -/
def brokerMayPractiseThroughCorporation
    (licenceHolder actsForAgency controlsCorporation compliesWithRegulatoryConditions : Prop) : Prop :=
  licenceHolder ∧ actsForAgency ∧ controlsCorporation ∧ compliesWithRegulatoryConditions

/-- Section 22.2. Corporate designation under insurance fund or fallback coverage. -/
def corporateInsuranceDesignationCompliant
    (brokerPractisesThroughCorporation fundEstablished corporationNamedInsuredAsRequired corporationIncludedInFallbackProtection : Prop) : Prop :=
  brokerPractisesThroughCorporation → ((fundEstablished → corporationNamedInsuredAsRequired) ∧ (¬ fundEstablished → corporationIncludedInFallbackProtection))

/-- Section 22.3. Broker must ensure corporate personnel compliance. -/
def corporatePersonnelCompliance
    (brokerPractisesThroughCorporation ensuresDirectorsExecutiveOfficersAndEmployeesComply : Prop) : Prop :=
  brokerPractisesThroughCorporation → ensuresDirectorsExecutiveOfficersAndEmployeesComply

/-- Section 22.4. Corporate acts, decisions and status cannot justify breach or shield personal responsibility. -/
def corporateJustificationBar
    (corporateActDecisionOrLegalPersonality invokedToJustifyBreachOrLimitPersonalLiability : Prop) : Prop :=
  corporateActDecisionOrLegalPersonality ∧ invokedToJustifyBreachOrLimitPersonalLiability

/-- Section 22.5. Broker may practise in Québec through foreign-constituted corporation subject to other Chapter conditions and authorization rules. -/
def foreignCorporatePracticeAllowed
    (brokerActingForAgency foreignConstitution otherChapterConditions specialAuthorizationRequirementsSatisfied : Prop) : Prop :=
  brokerActingForAgency ∧ foreignConstitution ∧ otherChapterConditions ∧ specialAuthorizationRequirementsSatisfied

/-- Section 22.6. Corporate-practice remuneration belongs to the corporation. -/
def remunerationBelongsToCorporation
    (brokerServiceInCourseOfCorporatePractice : Prop) : Prop :=
  brokerServiceInCourseOfCorporatePractice

/-- Section 23. Chapter scope includes fewer-than-five dwelling branch, residential building land and qualifying residential fractions. -/
def residentialContractChapterApplies
    (realEstateBrokerageContract chieflyResidentialImmovableOrPart residentialConstructionLand chieflyResidentialFractionWithQualifyingAgreementOrDeclaration : Prop) (dwellings : Nat) : Prop :=
  realEstateBrokerageContract ∧ ((chieflyResidentialImmovableOrPart ∧ dwellings < 5) ∨ residentialConstructionLand ∨ chieflyResidentialFractionWithQualifyingAgreementOrDeclaration)

/-- Section 24. Mandatory written form signed by parties is required for formation. -/
def contractFormedUnderChapter
    (writtenOnMandatoryOrganizationForm partiesSigned : Prop) : Prop :=
  writtenOnMandatoryOrganizationForm ∧ partiesSigned

/-- Section 25. Client performance not due before possession of duplicate. -/
def clientObligationsMayBeEnforcedUnderDuplicateRule
    (clientPossessesDuplicate : Prop) : Prop :=
  clientPossessesDuplicate

/-- Section 1.1. Exchange is treated as sale for section 1. -/
def saleForBrokerageDefinition (sale exchange : Prop) : Prop :=
  sale ∨ exchange

/-- Section 2. Remuneration bar is subject to Division IV of Chapter II. -/
def remunerationBarForUnlicensedIntermediation (contravenesFirstParagraph
    divisionFourPermits : Prop) : Prop :=
  contravenesFirstParagraph ∧ ¬ divisionFourPermits

/-- Section 4. A licensed broker may transact personally or through a corporation for an agency. -/
def brokerMayTransactForAgency (brokerLicence personallyTransacts transactsWithinCorporation :
    Prop) : Prop :=
  brokerLicence ∧ (personallyTransacts ∨ transactsWithinCorporation)

/-- Section 9. Restored compliance and regulatory conditions allow lifting a suspension. -/
def insuranceSuspensionMayBeLifted (complianceRestored regulatoryConditionsMet : Prop) : Prop :=
  complianceRestored ∧ regulatoryConditionsMet

/-- Section 13. No agency remuneration for a transaction through an unlicensed natural person. -/
def agencyRemunerationBar (brokerageTransaction intermediaryNaturalPersonWithoutLicence : Prop) :
    Prop :=
  brokerageTransaction ∧ intermediaryNaturalPersonWithoutLicence

/-- Section 18. Agency liability preserves recourse against the broker concerned. -/
def agencyRecoursePreserved (agencyLiableForBrokerFault : Prop) : Prop :=
  agencyLiableForBrokerFault

/-- Section 22.1. Corporation is solidarily liable for obligations and broker fault. -/
def corporateSolidaryExposure (brokerPractisesThroughCorporation statutoryBrokerObligation
    faultCommittedByBroker : Prop) : Prop :=
  brokerPractisesThroughCorporation ∧ (statutoryBrokerObligation ∨ faultCommittedByBroker)

/-- Section 22.5. Québec personal liability rules continue to apply in Québec brokerage. -/
def quebecPersonalLiabilityRulesApply (brokerageInQuebec withinForeignCorporation : Prop) :
    Prop :=
  brokerageInQuebec ∧ withinForeignCorporation

/-- Section 25. Paper and electronic media alternatives, and the duty to deliver a duplicate. -/
def contractMediumPermitted (paper printable integrityEnsured : Prop) : Prop :=
  paper ∨ (printable ∧ integrityEnsured)

def licenceHolderDuplicateDutyCompliant (licenceHolderGaveDuplicateToClient : Prop) : Prop :=
  licenceHolderGaveDuplicateToClient

end QuebecLaw.RealEstateBrokerage.LicensingAndResidentialContracts
