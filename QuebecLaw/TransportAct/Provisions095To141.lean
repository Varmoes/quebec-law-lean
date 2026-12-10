namespace QuebecLaw.TransportAct.Provisions095To141

/-- T-12 s. 44. Notice for acquisition of an interest. -/
def transportBusinessAcquisitionNoticeRequired
    (intendsDirectOrIndirectAcquisition targetMainOccupationTransport : Prop) : Prop :=
  intendsDirectOrIndirectAcquisition ∧ targetMainOccupationTransport

/-- T-12 s. 46. Tariff authority subject to government limits. -/
def transportTariffSettingWithinCommissionAuthority
    (coveredPassengerOrBrokerageTariff requestedSpecificCarrierTariff governmentLimitPrecludes :
      Prop) : Prop :=
  (coveredPassengerOrBrokerageTariff ∨ requestedSpecificCarrierTariff) ∧ ¬ governmentLimitPrecludes

/-- T-12 s. 46.1. Prior consultation in place of ordinary section 8 publication requirements.. -/
def transportTariffRegulationConsultationComplies
    (priorConsultation noticePublishedInDaily invitesInterestedObservations : Prop) : Prop :=
  priorConsultation ∧ noticePublishedInDaily ∧ invitesInterestedObservations

/-- T-12 s. 47.1. Nullity for inconsistency with regulatory stipulations. -/
def coveredForestTransportContractNull
    (qualifyingStateForestTimberContract violatesRegulatoryStipulations : Prop) : Prop :=
  qualifyingStateForestTimberContract ∧ violatesRegulatoryStipulations

/-- T-12 s. 47.9. Register scope and separate public information classification. -/
def bulkTruckingRegisterEntryInScope
    (heavyVehicleOperator subjectToSmallEnterpriseStipulationInGovernmentContract : Prop) : Prop :=
  heavyVehicleOperator ∧ subjectToSmallEnterpriseStipulationInGovernmentContract

/-- T-12 s. 47.10. Historical registration based on existing authority. -/
def historicalBulkTruckingRegistrationRequired
    (heavyVehicleOperator authorizedByQualifyingPermitOrLicenceForAllGroup1MaterialsAtDec31_1999 :
      Prop) : Prop :=
  heavyVehicleOperator ∧ authorizedByQualifyingPermitOrLicenceForAllGroup1MaterialsAtDec31_1999

/-- T-12 s. 47.11. Discretionary registration; registration is non-transferable. -/
def outOfQuebecTruckingRegistrationMayBeGranted
    (requested meetsRegulatoryConditions principalEstablishmentInOutsidePartyTerritory : Prop) :
      Prop :=
  requested ∧ meetsRegulatoryConditions ∧ principalEstablishmentInOutsidePartyTerritory

/-- T-12 s. 47.12. Core continuing requirements. -/
def bulkTruckingRegistrationMaintenanceComplies
    (localAndInterzoneSubscriptionsWhenApplicable principalEstablishmentRequirement
      registeredTrucksOwnAndMatchNumber paidAnnualDuties otherApplicableRequirements : Prop) : Prop
      :=
  localAndInterzoneSubscriptionsWhenApplicable ∧ principalEstablishmentRequirement ∧
    registeredTrucksOwnAndMatchNumber ∧ paidAnnualDuties ∧ otherApplicableRequirements

/-- T-12 s. 47.13. Selected removal grounds. -/
def bulkTruckingRegisterRemovalGround
    (failsMaintenanceRequirements prohibitedQuebecOwnershipOrAssociation unsatisfactorySafetyRating
      expelledForOwnActsOrOmissions anotherStatutoryGround : Prop) : Prop :=
  failsMaintenanceRequirements ∨ prohibitedQuebecOwnershipOrAssociation ∨ unsatisfactorySafetyRating
    ∨ expelledForOwnActsOrOmissions ∨ anotherStatutoryGround

/-- T-12 s. 47.13.1. Quorum, two-thirds approval and advance notice. -/
def brokerageBylawSubscriberApprovalComplies
    (approvals present total daysNotice : Nat) (specialMeeting compliantNoticeWithBylaw : Prop) :
      Prop :=
  0 < total ∧ approvals ≤ present ∧ present ≤ total ∧ total ≤ 4 * present ∧ 2 * present ≤ 3 *
    approvals ∧ 15 ≤ daysNotice ∧ specialMeeting ∧ compliantNoticeWithBylaw

/-- T-12 s. 47.13.2. Submission to section 8 approval. -/
def brokerageBylawExtensionSubmissionAllowed
    (approvedUnder47131 extendsAllAndOnlyGovernmentContractBylaws toNonGovernmentContractsOfHolder :
      Prop) : Prop :=
  approvedUnder47131 ∧ extendsAllAndOnlyGovernmentContractBylaws ∧ toNonGovernmentContractsOfHolder

/-- T-12 s. 47.14. Priority list requirements. -/
def brokerageTruckPriorityListComplies
    (singleList atBylawTimes classifiesAllSubscriberTrucksInPriorityOrder : Prop) : Prop :=
  singleList ∧ atBylawTimes ∧ classifiesAllSubscriberTrucksInPriorityOrder

/-- T-12 s. 47.15. Default priority allocation and request-specific exception. -/
def brokerageRequestPriorityAllocationComplies
    (specificRequirementUnderBylaws followsPriorityList : Prop) : Prop :=
  specificRequirementUnderBylaws ∨ followsPriorityList

/-- T-12 s. 47.15.1. Prohibits two fee distinctions including transferor-related distinctions.. -/
def brokerageFeesDoNotDiscriminateOnProhibitedGround
    (variesByPreviousServiceOrTransferor variesByEstablishmentZoneOrTerritory : Prop) : Prop :=
  ¬ variesByPreviousServiceOrTransferor ∧ ¬ variesByEstablishmentZoneOrTerritory

/-- T-12 s. 47.16. Two authorized exclusivity rule types. -/
def brokerageExclusivityRuleTypeAuthorized
    (refersDirectRequestFromCoveredCustomerOrOfferRecipient
      requiresFirstSolicitingHolderBeforeThirdPartyTransport : Prop) : Prop :=
  refersDirectRequestFromCoveredCustomerOrOfferRecipient ∨
    requiresFirstSolicitingHolderBeforeThirdPartyTransport

/-- T-12 s. 47.17. Classification as one subscriber and cap on first trucks. -/
def relatedBrokerageSubscriberGroupTruckDesignationComplies
    (firstTrucks : Nat) (groupRelatedCorporations authorizedByBylaw : Prop) : Prop :=
  groupRelatedCorporations ∧ authorizedByBylaw ∧ firstTrucks ≤ 3

/-- T-12 s. 47.18. Presidential appointment gate. -/
def brokerageArbitratorAppointmentAuthorized
    (eitherPartyRequested disputeBetweenHolderAndSubscriber concernsListedSectionsOrApprovedBylaw :
      Prop) : Prop :=
  eitherPartyRequested ∧ disputeBetweenHolderAndSubscriber ∧ concernsListedSectionsOrApprovedBylaw

/-- T-12 s. 47.19. Arbitrator neutrality and consent for prior mediator.. -/
def brokerageArbitratorEligible
    (interestInDispute priorPartyRepresentative priorMediatorBetweenParties partiesAgreeToMediator :
      Prop) : Prop :=
  ¬ interestInDispute ∧ ¬ priorPartyRepresentative ∧ (priorMediatorBetweenParties → partiesAgreeToMediator)

/-- T-12 s. 47.20. Law and fact decision duties. -/
def brokerageArbitrationDecisionProcessComplies
    (appliesRulesOfLaw determinesQuestionsOfFact : Prop) : Prop :=
  appliesRulesOfLaw ∧ determinesQuestionsOfFact

/-- T-12 s. 47.21. Award timing and form. -/
def brokerageAwardFormAndTimingComply
    (withinThreeMonthsOfAdvisement written reasoned signed forwardedWithoutDelay : Prop) : Prop :=
  withinThreeMonthsOfAdvisement ∧ written ∧ reasoned ∧ signed ∧ forwardedWithoutDelay

/-- T-12 s. 47.22. Default costs and reasoned departure. -/
def arbitrationCostsDefaultToLosingParty (substantiatedContraryCostsAllocation : Prop) : Prop :=
  ¬ substantiatedContraryCostsAllocation

/-- T-12 s. 47.23. Official-act immunity.. -/
def goodFaithBrokerageArbitratorProceedingsBarred
    (officialAct goodFaith withinOfficialFunctions : Prop) : Prop :=
  officialAct ∧ goodFaith ∧ withinOfficialFunctions

/-- T-12 s. 48. Public information. -/
def commissionApplicantIdentificationPublic (applicantNameOrAddress : Prop) : Prop :=
  applicantNameOrAddress

/-- T-12 s. 48.2. Strict majority and representational fitness. -/
def regionalTruckerAssociationRecognitionEligible
    (represented subscribers : Nat) (nonProfitLegalPerson adequatelyRepresentsMajority : Prop) :
      Prop :=
  represented ≤ subscribers ∧ subscribers < 2 * represented ∧ nonProfitLegalPerson ∧
    adequatelyRepresentsMajority

/-- T-12 s. 48.3. Core representative functions. -/
def regionalAssociationCoreFunctionInScope
    (representsSubscribers promotesTheirInterests : Prop) : Prop :=
  representsSubscribers ∨ promotesTheirInterests

/-- T-12 s. 48.4. Membership and participation in recognized association.. -/
def brokerageSubscriberAssociationMembershipEntitled
    (subscriberToLicensedBrokerage commissionRecognizedAssociationInRegion : Prop) : Prop :=
  subscriberToLicensedBrokerage ∧ commissionRecognizedAssociationInRegion

/-- T-12 s. 48.7. Inquiry designation and statutory immunity/powers except imprisonment.. -/
def regionalAssociationInquiryDesignationAuthorized
    (inquiryIntoManagementOrActivities protectsMembersInterests : Prop) : Prop :=
  inquiryIntoManagementOrActivities ∧ protectsMembersInterests

/-- T-12 s. 48.8. Ordinary report basis or exceptional urgent action. -/
def governmentAssociationSuspensionMayBeOrdered
    (adverseCommissionInquiryReport urgentCase : Prop) : Prop :=
  adverseCommissionInquiryReport ∨ urgentCase

/-- T-12 s. 48.9. Cancellation gate and good-faith third-party protection.. -/
def administratorMayCancelAssociationDecision
    (inMembersInterests respectsGoodFaithThirdPartyRights : Prop) : Prop :=
  inMembersInterests ∧ respectsGoodFaithThirdPartyRights

/-- T-12 s. 48.10. Report contents and timing. -/
def administratorReportComplies
    (completeFindings recommendations presentedToGovernmentPromptly : Prop) : Prop :=
  completeFindings ∧ recommendations ∧ presentedToGovernmentPromptly

/-- T-12 s. 48.11. Choices after administrator report.. -/
def governmentPostReportActionAuthorized
    (administratorReported liftsSuspension ordersSpecialElectionMeeting : Prop) : Prop :=
  administratorReported ∧ (liftsSuspension ∨ ordersSpecialElectionMeeting)

/-- T-12 s. 47.1. The contract may not alter covered collective agreement conditions or rules. -/
def forestTransportContractEmploymentTermsComply
    (coveredContract modifiesCollectivelyAgreedEmploymentConditions
      modifiesCoveredConciliationOrArbitrationRules : Prop) : Prop :=
  coveredContract →
    ¬ modifiesCollectivelyAgreedEmploymentConditions ∧
      ¬ modifiesCoveredConciliationOrArbitrationRules

/-- T-12 s. 47.9. Directly public fields in the bulk trucking register. -/
def bulkTruckingRegisterFieldPublic
    (operatorName addressOfMainEstablishment : Prop) : Prop :=
  operatorName ∨ addressOfMainEstablishment

end QuebecLaw.TransportAct.Provisions095To141
