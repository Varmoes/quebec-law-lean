namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksServiceAccounts

/-- Requires verification of the historical version applicable to the facts. -/
def HistoricalWaterworksRegulationApplies (verifiedApplicableVersion : Prop) : Prop :=
  verifiedApplicableVersion

/-- Section 1. Subscriber definition. -/
def HistoricalSubscriberClassified
    (verifiedApplicableVersion : Prop) (ownsOrOccupiesImmovable immovableSuppliedByWaterworksOrSewer : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (ownsOrOccupiesImmovable ∧ immovableSuppliedByWaterworksOrSewer)

/-- Section 2. Ordinary coverage of services operated by a person, regardless of consideration. -/
def HistoricalServiceWithinOrdinaryScope
    (verifiedApplicableVersion : Prop) (waterworksOrSewerService operatedByPerson divisionVIException : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (waterworksOrSewerService ∧ operatedByPerson ∧ ¬ divisionVIException)

/-- Section 3. Duty to follow plans and specifications referred to in authorization. -/
def HistoricalInstallationComplianceSatisfied
    (verifiedApplicableVersion : Prop) (constructionOrInstallation matchesPlansAndSpecificationsInMinisterialAuthorization : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (constructionOrInstallation → matchesPlansAndSpecificationsInMinisterialAuthorization)

/-- Section 11. Duty to prepare and maintain current system plan. -/
def HistoricalSystemPlanDutySatisfied
    (verifiedApplicableVersion : Prop) (planPrepared keptCurrent requiredReferenceMarksIncluded : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (planPrepared ∧ keptCurrent ∧ requiredReferenceMarksIncluded)

/-- Section 14. Connection actor, prior agreement and subscriber liability limited to actual cost. -/
def HistoricalServiceConnectionConditionsSatisfied
    (verifiedApplicableVersion : Prop) (operatorMakesConnection subscriberWithPermissionMakesConnection atSubscribersExpense priorAgreement actualOperatorConnectionCosts : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ ((operatorMakesConnection ∨ subscriberWithPermissionMakesConnection) ∧ atSubscribersExpense ∧ priorAgreement ∧ actualOperatorConnectionCosts)

/-- Section 17. Continuous subscriber service requirement. -/
def HistoricalContinuousServiceDutySatisfied
    (verifiedApplicableVersion : Prop) (continuousServiceEnsured : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (continuousServiceEnsured)

/-- Section 18. Maintenance, preparedness and prompt obstruction removal duties. -/
def HistoricalMaintenanceDutySatisfied
    (verifiedApplicableVersion : Prop) (systemMaintained emergencyReadiness requiredMaterialsAvailable obstructionRemovedPromptlyIfAny : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (systemMaintained ∧ emergencyReadiness ∧ requiredMaterialsAvailable ∧ obstructionRemovedPromptlyIfAny)

/-- Section 19. Prohibition on prejudicial favoritism. -/
def HistoricalSubscriberPreferenceProhibited
    (verifiedApplicableVersion : Prop) (favoursSomeSubscribers toPrejudiceOfOthers : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (favoursSomeSubscribers ∧ toPrejudiceOfOthers)

/-- Section 20. Seasonal inspection duties. -/
def HistoricalInspectionsSatisfied
    (verifiedApplicableVersion : Prop) (springInspectionAfterThaw autumnInspectionBeforeFirstSnow : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (springInspectionAfterThaw ∧ autumnInspectionBeforeFirstSnow)

/-- Section 21. Access right confined to operator-side authorized classes and Ministry representatives. -/
def HistoricalFacilityAccessAuthorized
    (verifiedApplicableVersion : Prop) (operatorAuthorizedRole ministryRepresentative : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (operatorAuthorizedRole ∨ ministryRepresentative)

/-- Section 22. Notice and corrective plan disclosure for covered permanent supply failure. -/
def HistoricalSupplyFailureNoticeSatisfied
    (verifiedApplicableVersion : Prop) (coveredPermanentServiceObstruction ministerNotifiedWithoutDelay plannedMeasuresCommunicated : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (coveredPermanentServiceObstruction → ministerNotifiedWithoutDelay ∧ plannedMeasuresCommunicated)

/-- Section 23. Copy to Minister within thirty days of signature. -/
def HistoricalNonDomesticServiceDocumentCopyTimely
    (verifiedApplicableVersion : Prop) (qualifyingDocumentSigned copySentToMinister : Prop) (daysAfterSigning : Nat) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (qualifyingDocumentSigned → copySentToMinister ∧ daysAfterSigning ≤ 30)

/-- Section 24. Domestic connection entitlement for qualifying immovable and requester. -/
def HistoricalDomesticConnectionRequired
    (verifiedApplicableVersion : Prop) (immovableAlongOrNearSystem qualifyingRequest domesticConsumption : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (immovableAlongOrNearSystem ∧ qualifyingRequest ∧ domesticConsumption)

/-- Section 25. Special agreement gate for required fire protection flow and pressure. -/
def HistoricalFireProtectionSupplyDutyApplies
    (verifiedApplicableVersion : Prop) (specialAgreementWithSubscriber : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (specialAgreementWithSubscriber)

/-- Section 26. Automatic renewal on same conditions absent timely written notice. -/
def HistoricalServiceAgreementRenews
    (verifiedApplicableVersion : Prop) (agreedTermExpired timelyWrittenTerminationNoticeBySubscriber : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (agreedTermExpired ∧ ¬ timelyWrittenTerminationNoticeBySubscriber)

/-- Section 27. Service obligation through at least the second storey. -/
def HistoricalWaterworksPressureDutySatisfied
    (verifiedApplicableVersion : Prop) (serviceAvailableThroughAtLeastSecondStorey : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (serviceAvailableThroughAtLeastSecondStorey)

/-- Section 29. Two routes for temporary interruption. -/
def HistoricalTemporaryInterruptionAvailable
    (verifiedApplicableVersion : Prop) (temporaryInterruption necessaryForRepairMaintenanceOrImprovement unforeseeableCircumstance : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (temporaryInterruption ∧ (necessaryForRepairMaintenanceOrImprovement ∨ unforeseeableCircumstance))

/-- Section 30. Proportional reimbursement trigger on either strict threshold. -/
def HistoricalInterruptionReimbursementRequired
    (verifiedApplicableVersion : Prop) (consecutiveDays totalDaysInYear : Nat) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (5 < consecutiveDays ∨ 20 < totalDaysInYear)

/-- Section 31. Fire response duty when system has hydrants. -/
def HistoricalFireResponseDutyTriggered
    (verifiedApplicableVersion : Prop) (fire systemHasHydrants : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (fire ∧ systemHasHydrants)

/-- Section 32. Ten-day waiting period and notice requirements for service suspension. -/
def HistoricalSuspensionNoticeGateSatisfied
    (verifiedApplicableVersion : Prop) (operativeStatutoryGround writtenRegisteredNoticeWithAcknowledgment : Prop) (daysAfterSending : Nat) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (operativeStatutoryGround ∧ writtenRegisteredNoticeWithAcknowledgment ∧ 10 ≤ daysAfterSending)

/-- Section 33. Form 1 for nonpayment and Form 2 otherwise. -/
def HistoricalSuspensionNoticeFormSatisfied
    (verifiedApplicableVersion : Prop) (nonpayment formOne formTwo : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ ((nonpayment → formOne) ∧ (¬ nonpayment → formTwo))

/-- Section 34. Continuation following objection and copy, pending agreement or order. -/
def HistoricalObjectionRequiresContinuedService
    (verifiedApplicableVersion : Prop) (writtenObjectionToMinister copyForwardedToOperator agreementReached ministerialOrderIssued : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (writtenObjectionToMinister ∧ copyForwardedToOperator ∧ ¬ agreementReached ∧ ¬ ministerialOrderIssued)

/-- Section 35. Only regulatory grounds justify interruption or suspension. -/
def HistoricalServiceInterruptionProhibited
    (verifiedApplicableVersion : Prop) (interruptsOrSuspendsSubscriberService fallsWithinPrescribedCase : Prop) : Prop :=
  HistoricalWaterworksRegulationApplies verifiedApplicableVersion ∧ (interruptsOrSuspendsSubscriberService ∧ ¬ fallsWithinPrescribedCase)

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksServiceAccounts
