namespace QuebecLaw.HistoricalElectricityComplaints.Provisions001To034

/-- E-17.1, s. 1. -/
def coveredDomesticElectricityDispute
    (verifiedHistoricalApplicability : Prop) (customerOfDistributor deliveryAndSupplyForDomesticUse dwellingUnit : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (customerOfDistributor ∧ deliveryAndSupplyForDomesticUse ∧ dwellingUnit)

/-- E-17.1, s. 2. -/
def electricityDistributorCovered
    (verifiedHistoricalApplicability : Prop) (hydroQuebec governmentIdentifiedQualifyingSystemOperator : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (hydroQuebec ∨ governmentIdentifiedQualifyingSystemOperator)

/-- E-17.1, s. 3. -/
def deemedElectricityCustomer (verifiedHistoricalApplicability : Prop) (coveredLessee coveredOwner ownerOccupiesDwellingUnit : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredLessee ∨ (coveredOwner ∧ ownerOccupiesDwellingUnit))

/-- E-17.1, s. 4. -/
def internalComplaintProcedureDuty (verifiedHistoricalApplicability : Prop) (distributorWithinAct contractPerformanceComplaint : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (distributorWithinAct ∧ contractPerformanceComplaint)

/-- E-17.1, s. 5. -/
def initialComplaintProcedurePublicationTimely
    (verifiedHistoricalApplicability : Prop) (daysAfterActApplies newspapersInServiceTerritory : Nat) (procedureAndFilingLocationNoticePublished : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (daysAfterActApplies ≤ 30 ∧
    2 ≤ newspapersInServiceTerritory ∧ procedureAndFilingLocationNoticePublished)

/-- E-17.1, s. 6. -/
def internalProcedurePermitsComplaintAndRectification
    (verifiedHistoricalApplicability : Prop) (complaintFilingAllowed appropriateRectificationRequestAllowed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (complaintFilingAllowed ∧ appropriateRectificationRequestAllowed)

/-- E-17.1, s. 7. -/
def complaintFormulationAssistanceRequired (verifiedHistoricalApplicability : Prop) (customerRequestedAssistance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (customerRequestedAssistance)

/-- E-17.1, s. 8. -/
def summaryComplaintDismissalAvailable
    (verifiedHistoricalApplicability : Prop) (procedureAllowsSummaryReview frivolousVexatiousOrBadFaith : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (procedureAllowsSummaryReview ∧ frivolousVexatiousOrBadFaith)

/-- E-17.1, s. 9. -/
def complaintProcessingTimely
    (verifiedHistoricalApplicability : Prop) (withinDistributorsFirstTwelveMonths : Bool) (daysSinceWrittenFiling : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (daysSinceWrittenFiling ≤ (if withinDistributorsFirstTwelveMonths then 45 else 30))

/-- E-17.1, s. 10. -/
def commissionerAppointmentDuty (verifiedHistoricalApplicability : Prop) (appointmentByGovernmentForDivision : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointmentByGovernmentForDivision)

/-- E-17.1, s. 11. -/
def customerApplicationToCommissionerAvailable
    (verifiedHistoricalApplicability : Prop) (writtenDistributorComplaint disagreesWithActualOrDeemedConclusions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenDistributorComplaint ∧ disagreesWithActualOrDeemedConclusions)

/-- E-17.1, s. 12. -/
def commissionerApplicationFormCompliant
    (verifiedHistoricalApplicability : Prop) (writtenApplication reasonsIncluded distributorSentConclusions conclusionsAttached : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenApplication ∧ reasonsIncluded ∧ (distributorSentConclusions → conclusionsAttached))

/-- E-17.1, s. 13. -/
def complaintRecordTransferTimely
    (verifiedHistoricalApplicability : Prop) (daysFromReceiptOfApplicationCopy : Nat) (recordSentToCommissioner : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (daysFromReceiptOfApplicationCopy ≤ 15 ∧ recordSentToCommissioner)

/-- E-17.1, s. 14. -/
def privateExaminationDuty (verifiedHistoricalApplicability : Prop) (reasonableGroundsInterventionJustified : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (reasonableGroundsInterventionJustified)

/-- E-17.1, s. 15. -/
def commissionerMeetingAttendanceRequired (verifiedHistoricalApplicability : Prop) (calledByCommissioner validExcuse : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (calledByCommissioner ∧ ¬ validExcuse)

/-- E-17.1, s. 16. -/
def discretionaryExaminationRefusalAvailable
    (verifiedHistoricalApplicability : Prop) (reasonableGroundsOfStatutoryDefect moreThanYearFromAwareness exceptionalDelayJustification : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (reasonableGroundsOfStatutoryDefect ∨ (moreThanYearFromAwareness ∧
    ¬ exceptionalDelayJustification))

/-- E-17.1, s. 17. -/
def parallelJudicialProceedingBarsExamination
    (verifiedHistoricalApplicability : Prop) (sameFacts customerAgainstDistributor pendingOrFinallyDecided : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (sameFacts ∧ customerAgainstDistributor ∧ pendingOrFinallyDecided)

/-- E-17.1, s. 18. -/
def refusalReasonsDeliveryDutySatisfied
    (verifiedHistoricalApplicability : Prop) (refusedOrCeased writtenReasonsSentToBothParties : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (refusedOrCeased → writtenReasonsSentToBothParties)

/-- E-17.1, s. 19. -/
def examinationVerificationDutySatisfied
    (verifiedHistoricalApplicability : Prop) (proceeded contractPerformanceChecked distributorServicePracticesChecked : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (proceeded → (contractPerformanceChecked ∧ distributorServicePracticesChecked))

/-- E-17.1, s. 20. -/
def commissionerReportDutySatisfied
    (verifiedHistoricalApplicability : Prop) (diligentReport findingsOrRecommendations reportedToDistributorAndCustomer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (diligentReport ∧ findingsOrRecommendations ∧ reportedToDistributorAndCustomer)

/-- E-17.1, s. 21. -/
def recommendationResponseTimely
    (verifiedHistoricalApplicability : Prop) (daysSinceReport : Nat) (writtenResponseToBoth reactionProvided noActionIntended reasonsProvided : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (daysSinceReport ≤ 15 ∧
    writtenResponseToBoth ∧ reactionProvided ∧ (noActionIntended → reasonsProvided))

/-- E-17.1, s. 22. -/
def commissionerMaterialsCourtUseBar
    (verifiedHistoricalApplicability : Prop) (penalMatter reportOrPartyCommunication useOnOtherwiseAvailableGround : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ penalMatter ∧ reportOrPartyCommunication ∧ useOnOtherwiseAvailableGround)

/-- E-17.1, s. 23. -/
def commissionerTermWithinMaximum (verifiedHistoricalApplicability : Prop) (appointmentYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (appointmentYears ≤ 5)

/-- E-17.1, s. 24. -/
def temporaryReplacementAvailable
    (verifiedHistoricalApplicability : Prop) (commissionerAbsentOrTemporarilyUnable replacementGovernmentAppointed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (commissionerAbsentOrTemporarilyUnable ∧ replacementGovernmentAppointed)

/-- E-17.1, s. 25. -/
def commissionerDelegationCompliant (verifiedHistoricalApplicability : Prop) (delegatedInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (delegatedInWriting)

/-- E-17.1, s. 26. -/
def commissionerOrStaffProceedingsProtection
    (verifiedHistoricalApplicability : Prop) (commissionerOrAssignedStaff actOrOmissionInOfficialFunctions goodFaith : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (commissionerOrAssignedStaff ∧ actOrOmissionInOfficialFunctions ∧ goodFaith)

/-- E-17.1, s. 27. -/
def distributorProcedureReportRequired (verifiedHistoricalApplicability : Prop) (annualReportDue commissionerRequested : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (annualReportDue ∨ commissionerRequested)

/-- E-17.1, s. 28. -/
def semiannualDistributorReportDate (verifiedHistoricalApplicability : Prop) (month day : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((month = 4 ∧ day = 30) ∨ (month = 10 ∧ day = 31))

/-- E-17.1, s. 29. -/
def annualCommissionerReportTimely (verifiedHistoricalApplicability : Prop) (beforeDecember31 deliveredToMinister : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (beforeDecember31 ∧ deliveredToMinister)

/-- E-17.1, s. 30. -/
def ministerialReportTablingTimely
    (verifiedHistoricalApplicability : Prop) (daysFromReceiptOrResumption : Nat) (tabledRequiredReports : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (daysFromReceiptOrResumption ≤ 15 ∧ tabledRequiredReports)

/-- E-17.1, s. 31. -/
def informationOrAttendanceOffenceFineWithinMaximum
    (verifiedHistoricalApplicability : Prop) (knowinglyFalseOrMisleading requiredInformationOmitted calledMeetingMissedWithoutExcuse : Prop) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((knowinglyFalseOrMisleading ∨ requiredInformationOmitted ∨ calledMeetingMissedWithoutExcuse) ∧
    fineDollars ≤ 2000)

/-- E-17.1, s. 33. -/
def archivedResponsibleMinister (verifiedHistoricalApplicability : Prop) (ministerOfRelationsWithCitizensAndImmigration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfRelationsWithCitizensAndImmigration)

end QuebecLaw.HistoricalElectricityComplaints.Provisions001To034
