import QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

namespace QuebecLaw.RealEstateBrokerage.OriginalLicenceMaintenanceRules

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

/-- Section 5. Filing of applicable broker materials, with allowance for materials already held. -/
def BrokerApplicationMaterialsSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (applicableBrokerMaterialsFiled organizationAlreadyHoldsMissingMaterials : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (applicableBrokerMaterialsFiled ∨ organizationAlreadyHoldsMissingMaterials)

/-- Section 6. Agency issuance core conditions, including the natural-person licensing and officer gate. -/
def AgencyLicenceCoreEligibility
    (verifiedApplicableVersion : Prop) (date : Nat)
    (applicationFiled actRequirementsSatisfied naturalPerson licensedAndActsAsExecutiveOfficer trainingSatisfied executiveOfficerQualified applicablePaymentsAndComplianceSatisfied : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (applicationFiled ∧ actRequirementsSatisfied ∧ (naturalPerson → licensedAndActsAsExecutiveOfficer) ∧ trainingSatisfied ∧ executiveOfficerQualified ∧ applicablePaymentsAndComplianceSatisfied)

/-- Section 7. Filing of applicable agency materials, with allowance for materials already held. -/
def AgencyApplicationMaterialsSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (applicableAgencyMaterialsFiled organizationAlreadyHoldsMissingMaterials : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (applicableAgencyMaterialsFiled ∨ organizationAlreadyHoldsMissingMaterials)

/-- Section 8. Deemed receipt only when required data, documents and fees are complete. -/
def LicenceApplicationDeemedReceived
    (verifiedApplicableVersion : Prop) (date : Nat)
    (requiredInformationFurnished requiredDocumentsFurnished feesPaid : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (requiredInformationFurnished ∧ requiredDocumentsFurnished ∧ feesPaid)

/-- Section 9. New facts required for application within three years of specified decision. -/
def NewApplicationFactsRequired
    (verifiedApplicableVersion : Prop) (date : Nat)
    (priorDecisionUnder37Or38 withinThreeYearsAfterDecision : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (priorDecisionUnder37Or38 ∧ withinThreeYearsAfterDecision)

/-- Section 10. Ten-day claim reporting after awareness. -/
def ProfessionalLiabilityClaimReportTimely
    (verifiedApplicableVersion : Prop) (date : Nat)
    (licenceHolder claimReported : Prop) (daysSinceAwareness : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (licenceHolder ∧ claimReported ∧ daysSinceAwareness ≤ 10)

/-- Section 11. Obligation to reply in time and according to Organization terms. -/
def UpdateRequestResponseSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (organizationRequestedUpdate replyCompliesWithDeadlineAndTerms : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (organizationRequestedUpdate → replyCompliesWithDeadlineAndTerms)

/-- Section 12. Photo age, supply and verifiable date at each due point. -/
def PeriodicPhotoSubmissionSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (photoDue photoSent dateAscertainable : Prop) (monthsSincePhotoTaken : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (photoDue → photoSent ∧ dateAscertainable ∧ monthsSincePhotoTaken ≤ 6)

/-- Section 13. Discretion to include a commonly used name on request and supporting evidence. -/
def CommonNameMayAppearOnLicence
    (verifiedApplicableVersion : Prop) (date : Nat)
    (holderRequests commonNameEstablishedBySwornDeclarationOrOtherDocument : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (holderRequests ∧ commonNameEstablishedBySwornDeclarationOrOtherDocument)

/-- Section 14. Alternative suspension triggers for a broker without own-account authority. -/
def AgencyDependentBrokerSuspended
    (verifiedApplicableVersion : Prop) (date : Nat)
    (cannotPractiseForOwnAccount agencyLicenceSuspendedOrRevoked ceasesToPractiseForAgency : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (cannotPractiseForOwnAccount ∧ (agencyLicenceSuspendedOrRevoked ∨ ceasesToPractiseForAgency))

/-- Section 15. Six alternative grounds for broker suspension. -/
def BrokerSuspensionGroundApplies
    (verifiedApplicableVersion : Prop) (date : Nat)
    (unpaidNonPremiumInsuranceAmount requiredCourseOrTrainingDefault additionalTrainingDefault trustAccountDefault knownUpdateDefault residualRequirementFailure : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (unpaidNonPremiumInsuranceAmount ∨ requiredCourseOrTrainingDefault ∨ additionalTrainingDefault ∨ trustAccountDefault ∨ knownUpdateDefault ∨ residualRequirementFailure)

/-- Section 16. Seven alternative grounds for agency suspension. -/
def AgencySuspensionGroundApplies
    (verifiedApplicableVersion : Prop) (date : Nat)
    (unpaidInsuranceFundAmount requiredCourseOrTrainingDefault additionalTrainingDefault trustAccountDefault knownUpdateDefault qualifiedLeadershipDefault residualRequirementFailure : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (unpaidInsuranceFundAmount ∨ requiredCourseOrTrainingDefault ∨ additionalTrainingDefault ∨ trustAccountDefault ∨ knownUpdateDefault ∨ qualifiedLeadershipDefault ∨ residualRequirementFailure)

/-- Section 17. Bar on brokerage activity and title use during suspension. -/
def SuspendedLicenceActivityProhibited
    (verifiedApplicableVersion : Prop) (date : Nat)
    (licenceSuspended brokerageTransaction brokerageAdvertisingSolicitationOrRepresentation brokerOrAgencyTitleUse : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (licenceSuspended ∧ (brokerageTransaction ∨ brokerageAdvertisingSolicitationOrRepresentation ∨ brokerOrAgencyTitleUse))

/-- Section 18. Application to lift suspension if cause shown ended, subject to section 104. -/
def MayApplyToLiftSuspension
    (verifiedApplicableVersion : Prop) (date : Nat)
    (actSection104Case suspensionCauseShownEnded : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (¬ actSection104Case ∧ suspensionCauseShownEnded)

/-- Section 19. Six alternative broker revocation grounds at the category level. -/
def BrokerRevocationGroundApplies
    (verifiedApplicableVersion : Prop) (date : Nat)
    (holderRequested qualifyingPaymentDefault qualifyingMisrepresentation noQuebecEstablishment noQualifyingStatus qualifyingRemedialDefault : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (holderRequested ∨ qualifyingPaymentDefault ∨ qualifyingMisrepresentation ∨ noQuebecEstablishment ∨ noQualifyingStatus ∨ qualifyingRemedialDefault)

/-- Section 20. Six alternative agency revocation grounds at the category level. -/
def AgencyRevocationGroundApplies
    (verifiedApplicableVersion : Prop) (date : Nat)
    (holderRequested qualifyingPaymentDefault qualifyingMisrepresentation noQuebecEstablishment qualifyingRemedialDefault naturalPersonNoLongerLicensed : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (holderRequested ∨ qualifyingPaymentDefault ∨ qualifyingMisrepresentation ∨ noQuebecEstablishment ∨ qualifyingRemedialDefault ∨ naturalPersonNoLongerLicensed)

end QuebecLaw.RealEstateBrokerage.OriginalLicenceMaintenanceRules
