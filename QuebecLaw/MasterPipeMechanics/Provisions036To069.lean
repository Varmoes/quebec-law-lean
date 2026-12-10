import Std.Internal.Rat

namespace QuebecLaw.MasterPipeMechanics.Provisions036To069
open Std.Internal (Rat)

/-- M-4, s. 17. -/
def masterTradeTitleUseGate (verifiedApplicableVersion : Prop)
    (usesReservedTitleOrAbbreviation corporationMember compliesWithRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usesReservedTitleOrAbbreviation → corporationMember ∧ compliesWithRegulations)

/-- M-4, s. 18. -/
def buildingActPipingCompliancePreserved (verifiedApplicableVersion : Prop)
    (pipingInstallationContraryToBuildingAct purportedPermissionUnderThisAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pipingInstallationContraryToBuildingAct → ¬ purportedPermissionUnderThisAct)

/-- M-4, s. 19. -/
def enumeratedTradeDishonourGround (verifiedApplicableVersion : Prop)
    (convictedUnderBuildingAct knowinglyDeceivedClientInExecutionOfWorkOrContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (convictedUnderBuildingAct ∨ knowinglyDeceivedClientInExecutionOfWorkOrContract)

/-- M-4, s. 19.8. -/
def corporationInquiryGate (verifiedApplicableVersion : Prop)
    (ministerDesignatedInquirer inquiryConcernsCorporationAdministrationActivitiesOrCouncilConduct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDesignatedInquirer ∧ inquiryConcernsCorporationAdministrationActivitiesOrCouncilConduct)

/-- M-4, s. 19.9. -/
def corporationAdministratorAppointmentGate (verifiedApplicableVersion : Prop)
    (ministerFindsInquiryReportWarrantsIntervention : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerFindsInquiryReportWarrantsIntervention)

/-- M-4, s. 20. -/
def unqualifiedMasterPipeMechanicFineRange (verifiedApplicableVersion : Prop)
    (memberInGoodStanding carriesOnBusinessInQuebecAsMasterPipeMechanic improperlyRepresentsEntitlementOrUsesReservedStyle : Prop) (individual : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ memberInGoodStanding ∧ (carriesOnBusinessInQuebecAsMasterPipeMechanic ∨ improperlyRepresentsEntitlementOrUsesReservedStyle) ∧ (if individual then 5000 ≤ fineDollars ∧ fineDollars ≤ 25000 else 15000 ≤ fineDollars ∧ fineDollars ≤ 75000))

/-- M-4, s. 20.1. -/
def masterTradeDefendantAttributionGate (verifiedApplicableVersion : Prop)
    (agentMandataryOrEmployeeOffenceProven establishedDueDiligenceAndAllNecessaryPrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agentMandataryOrEmployeeOffenceProven ∧ ¬ establishedDueDiligenceAndAllNecessaryPrecautions)

/-- M-4, s. 20.2. -/
def masterTradeOfficerPresumptionGate (verifiedApplicableVersion : Prop)
    (qualifyingPartnershipOrLegalPersonOffence officerOfEntity establishedDueDiligenceAndAllNecessaryPrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPartnershipOrLegalPersonOffence ∧ officerOfEntity ∧ ¬ establishedDueDiligenceAndAllNecessaryPrecautions)

/-- M-4, s. 21. -/
def corporationPenalProsecutionGate (verifiedApplicableVersion : Prop)
    (councilResolution compliesWithCodeOfPenalProcedureArticle10 offenceUnderAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (councilResolution ∧ compliesWithCodeOfPenalProcedureArticle10 ∧ offenceUnderAct)

/-- M-4, s. 21.1. -/
def corporationProsecutionFinesAndReportingDuty (verifiedApplicableVersion : Prop)
    (corporationTookCharge receivesFines reportsConvictionsAnnuallyToDPCP : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationTookCharge → receivesFines ∧ reportsConvictionsAnnuallyToDPCP)

/-- M-4, s. 21.2. -/
def masterTradeProsecutionTimeGate (verifiedApplicableVersion : Prop)
    (withinThreeYearsFromProsecutorKnowledge noMoreThanSevenYearsFromOffence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinThreeYearsFromProsecutorKnowledge ∧ noMoreThanSevenYearsFromOffence)

/-- M-4, s. 22. -/
def professionalRightsSaved (verifiedApplicableVersion : Prop)
    (coveredProfessionalRightOrPrivilege impairedByMasterPipeMechanicsAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProfessionalRightOrPrivilege → ¬ impairedByMasterPipeMechanicsAct)

/-- M-4, s. 23. -/
def offAgreementBidDepositoryMisconduct (verifiedApplicableVersion : Prop)
    (effectiveAgreement corporateMember coveredWork tenderedImproperly contractedOffTender reducedTrueTenderPrice soughtInformationBeforeOpening : Prop) : Prop :=
  verifiedApplicableVersion ∧ (effectiveAgreement ∧ corporateMember ∧ coveredWork ∧ (tenderedImproperly ∨ contractedOffTender ∨ reducedTrueTenderPrice ∨ soughtInformationBeforeOpening))

/-- M-4, s. 24. -/
def bidDepositoryAgreementAdministrationSubject (verifiedApplicableVersion : Prop)
    (administrationOrManagementOfBidDepository : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administrationOrManagementOfBidDepository)

/-- M-4, s. 25. -/
def bidDepositoryServiceExtensionGate (verifiedApplicableVersion : Prop)
    (authorizedByAgreementParties servesPersonsInAnotherCallingOrTrade meetsAgreedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedByAgreementParties ∧ servesPersonsInAnotherCallingOrTrade ∧ meetsAgreedConditions)

/-- M-4, s. 26. -/
def bidDepositoryExtensionAgreementPower (verifiedApplicableVersion : Prop)
    (agreementWithGroupAssociationOrCompany furthersSection25Extension : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementWithGroupAssociationOrCompany ∧ furthersSection25Extension)

/-- M-4, s. 27. -/
def bidDepositoryPenaltyRecoveryGate (verifiedApplicableVersion : Prop)
    (coveredContractObtainedContraryToAgreement proceedingsUnderSection28 noOtherSanctionOrProceedings corporationAuthorizedByCouncilResolution : Prop) (contractPrice penalty : Rat) : Prop :=
  verifiedApplicableVersion ∧ (coveredContractObtainedContraryToAgreement ∧ proceedingsUnderSection28 ∧ noOtherSanctionOrProceedings ∧ corporationAuthorizedByCouncilResolution ∧ penalty = contractPrice * (5 / 100))

/-- M-4, s. 28. -/
def bidDepositoryActionVenueAndDeadline (verifiedApplicableVersion : Prop)
    (districtWhereContractObtained districtOfBidDepository districtOfDefendantDomicile withinTwoYearsOfCauseOfAction : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((districtWhereContractObtained ∨ districtOfBidDepository ∨ districtOfDefendantDomicile) ∧ withinTwoYearsOfCauseOfAction)

/-- M-4, s. 29. -/
def bidDepositoryAgreementTransmissionDuty (verifiedApplicableVersion : Prop)
    (coveredAgreement promptlyForwardedToGovernmentThroughMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement → promptlyForwardedToGovernmentThroughMinister)

end QuebecLaw.MasterPipeMechanics.Provisions036To069
