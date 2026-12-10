namespace QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042

/-- The archive records repeal on 1 January 2022. The date is that of the historical statutory event. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20200901 ≤ dateYYYYMMDD ∧ dateYYYYMMDD < 20220101

inductive InfrastructureFundCreditSource where
  | itqCollectionsForFundFinancedGoodsAndServices
  | financeMinisterTransfersUnderSections53And54
  | ministerOrScheduleOneBodyTransfersFromAppropriations
  | giftsLegaciesAndOtherCompatibleContributions
  | interestOnFundCredits

/-- I-8.4, s. 22. -/
def itqPersonnelAppointmentDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (personnelAppointed appointmentInAccordanceWithPublicServiceAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (personnelAppointed → appointmentInAccordanceWithPublicServiceAct)

/-- I-8.4, s. 23. -/
def itqServiceAndAdministrativeFinancing (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (servicesFinancedFromDedicatedFund administrationFinancedFromParliamentaryAppropriations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (servicesFinancedFromDedicatedFund ∧ administrationFinancedFromParliamentaryAppropriations)

/-- I-8.4, s. 24. -/
def itqServiceTariffApprovalAndPublication (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredTariffOrRemuneration approvedByConseilDuTresor scheduleAndAmendmentsPublishedWithinReasonableTime : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredTariffOrRemuneration → approvedByConseilDuTresor ∧ scheduleAndAmendmentsPublishedWithinReasonableTime)

/-- I-8.4, s. 25. -/
def itqInformationAndReportDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (chairRequestsActivityInformationOrReport providedToChair : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (chairRequestsActivityInformationOrReport → providedToChair)

/-- I-8.4, s. 26. -/
def governmentInfrastructureFundEstablishment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (fundEstablishedAtITQWithStatutoryIdentity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (fundEstablishedAtITQWithStatutoryIdentity)

/-- I-8.4, s. 27. -/
def infrastructureFundFinancingPurpose (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (publicBodyCommonTechnologyInfrastructureOrSupportSystems offeredOrProvidedITQServices : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicBodyCommonTechnologyInfrastructureOrSupportSystems ∨ offeredOrProvidedITQServices)

/-- I-8.4, s. 28. -/
def infrastructureFundCreditDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (source : InfrastructureFundCreditSource) (creditedToFund : InfrastructureFundCreditSource → Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (creditedToFund source)

/-- I-8.4, s. 29. -/
def infrastructureFundDebitDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (necessarySection27Expense ITQAdministrativeExpense debitedFromFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (necessarySection27Expense ∧ ¬ ITQAdministrativeExpense → debitedFromFund)

/-- I-8.4, s. 30. -/
def infrastructureFundSurplusTransferDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (governmentSpecifiedSurplusTransfer fundsTransferredToGeneralFundOnSpecifiedDatesAndExtent : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentSpecifiedSurplusTransfer → fundsTransferredToGeneralFundOnSpecifiedDatesAndExtent)

/-- I-8.4, s. 31. -/
def infrastructureFundManagementAssignment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (presidentAndCEOManagesFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (presidentAndCEOManagesFund)

/-- I-8.4, s. 32. -/
def infrastructureFundAuditDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (auditorGeneralAuditsAnnually auditsWhenGovernmentOrders : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (auditorGeneralAuditsAnnually ∧ auditsWhenGovernmentOrders)

/-- I-8.4, s. 33. -/
def itqPredecessorSuccession (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (functionEntrustedToITQ predecessorRightsAcquired predecessorObligationsAssumed : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (functionEntrustedToITQ → predecessorRightsAcquired ∧ predecessorObligationsAssumed)

/-- I-8.4, s. 33. Transfer destinations for qualifying assets and liabilities. -/
def itqPredecessorAssetAndLiabilityAllocation (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (assetsOrLiabilitiesIdentifiedByChair relatesToAdministration relatesToServices
      transferredToITQ transferredToFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧
    (assetsOrLiabilitiesIdentifiedByChair →
      (relatesToAdministration → transferredToITQ) ∧ (relatesToServices → transferredToFund))

/-- I-8.4, s. 34. -/
def itqRecordsSuccession (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (predecessorRecordRelatesToEntrustedFunction becomesITQRecord : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (predecessorRecordRelatesToEntrustedFunction → becomesITQRecord)

/-- I-8.4, s. 35. -/
def itqPendingTenderContinuity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (predecessorResponsible forEntrustedFunction approvedElectronicTenderSystem : Prop) (publicationDate : Nat) (continuedWithoutInterruptionByITQ : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (predecessorResponsible ∧ forEntrustedFunction ∧ approvedElectronicTenderSystem ∧ publicationDate = 20200831 → continuedWithoutInterruptionByITQ)

/-- I-8.4, s. 36. -/
def itqInterimClientServiceDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (clientServedByPredecessorOnAugust312020 serviceRelatesToEntrustedFunction firstSection3DecisionInForce continuedServiceByITQ : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (clientServedByPredecessorOnAugust312020 ∧ serviceRelatesToEntrustedFunction ∧ ¬ firstSection3DecisionInForce → continuedServiceByITQ)

/-- I-8.4, s. 37. -/
def itqConsolidationProjectContinuity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (projectUnderOrderInCouncil38Of2019 continuesUnderSameConditionsThroughITQ : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (projectUnderOrderInCouncil38Of2019 → continuesUnderSameConditionsThroughITQ)

/-- I-8.4, s. 38. -/
def itqEmployeeTransferDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (predecessorEmployee assignedToCoveredFunctions identifiedByConseilDuTresorChair : Prop) (identificationDate : Nat) (becameITQEmployeeWithoutFormality : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (predecessorEmployee ∧ assignedToCoveredFunctions ∧ identifiedByConseilDuTresorChair ∧ identificationDate ≤ 20200831 → becameITQEmployeeWithoutFormality)

/-- I-8.4, s. 39. -/
def infrastructureFundEstimateApproval (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (scheduleIEstimates : Prop) (fiscalStartYear : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (scheduleIEstimates ∧ fiscalStartYear = 2020)

/-- I-8.4, s. 40. -/
def itqPredecessorReferenceSubstitutionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredReferenceToPredecessorOrAct relatesToITQEntrustedFunctions contraryContextOrStatute : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredReferenceToPredecessorOrAct ∧ relatesToITQEntrustedFunctions ∧ ¬ contraryContextOrStatute)

/-- I-8.4, s. 41. -/
def itqFormationContractOrCommitmentGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (secretaryActsOnBehalfOfITQ beforeFirstCEOAssumesOffice consideredNecessaryForITQEstablishmentAndOperations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (secretaryActsOnBehalfOfITQ ∧ beforeFirstCEOAssumesOffice ∧ consideredNecessaryForITQEstablishmentAndOperations)

/-- I-8.4, s. 42. -/
def itqMinisterialAdministrationAssignment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (conseilDuTresorChairResponsibleForAdministration : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (conseilDuTresorChairResponsibleForAdministration)

end QuebecLaw.HistoricalTechnologyInfrastructure.Provisions022To042
