namespace QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule

/-- Schedule II, item 4. The scope of the guarantee and the manager's opinion
    are independently verified. The dispute exception is explicit. -/
def correctiveWorkRequired (verifiedEditionApplies managerConsidersClaimFounded
    correctiveWorkCovered disputeExists : Prop) : Prop :=
  verifiedEditionApplies ∧ managerConsidersClaimFounded ∧ correctiveWorkCovered ∧ ¬ disputeExists

/-- Schedule II, item 6 trigger events. Days use a common verified timeline. -/
structure RegistrationEvents where
  contractSigned : Option Nat
  permitIssued : Option Nat
  workBegan : Option Nat

def RegistrationEvents.occurredDays (events : RegistrationEvents) : List Nat :=
  [events.contractSigned, events.permitIssued, events.workBegan].filterMap id

def registrationTrigger (verifiedEditionApplies : Prop) (events : RegistrationEvents)
    (triggerDay : Nat) : Prop :=
  verifiedEditionApplies ∧ triggerDay ∈ events.occurredDays ∧
    ∀ day ∈ events.occurredDays, triggerDay ≤ day

def registrationAndPremiumGateMet (verifiedEditionApplies registeredWithManager correctPremiumPaid
    complianceWithoutDelay : Prop) (events : RegistrationEvents) (triggerDay : Nat) : Prop :=
  registrationTrigger verifiedEditionApplies events triggerDay ∧
    registeredWithManager ∧ correctPremiumPaid ∧ complianceWithoutDelay

/-- Schedule II, item 8. Each covered payment must be reported on the supplied
    form when paid. Completion and timing are verified for each payment. -/
def partialPaymentReportingComplies (verifiedEditionApplies coveredPartialPayment
    reportedOnSuppliedFormWhenPaid : Prop) : Prop :=
  verifiedEditionApplies ∧ (coveredPartialPayment → reportedOnSuppliedFormWhenPaid)

/-- Schedule II, items 1–3 and 5. The insolvency notice and reimbursement
    are conditional on the specified filing or failure events. -/
def basicContractorUndertakingsMet
    (verifiedEditionApplies membershipCriteriaMet applicableStandardsMet insolvencyFiling
      managerNotified guaranteeFailureCausedManagerExpense managerMadeWhole : Prop) : Prop :=
  verifiedEditionApplies ∧ membershipCriteriaMet ∧ applicableStandardsMet ∧
    (insolvencyFiling → managerNotified) ∧
    (guaranteeFailureCausedManagerExpense → managerMadeWhole)

/-- Schedule II, items 7 and 9. Item 7 covers a building whether or not it is registered. -/
def buildingObligationsAndCompletionListMet
    (verifiedEditionApplies coveredBuilding managerObligationsMet outstandingWorkRecordedAtAcceptance
      completionListSentOnProvidedForm : Prop) : Prop :=
  verifiedEditionApplies ∧ (coveredBuilding → managerObligationsMet) ∧
    (outstandingWorkRecordedAtAcceptance → completionListSentOnProvidedForm)

/-- Schedule II, items 10, 11 and 15. Each document request and the
    applicable form of construction supervision are verified separately. -/
def requestedDocumentsComply
    (verifiedEditionApplies plansRequested plansAndMajorAlterationsSupplied
      transmissionToBeneficiarySyndicateAuthorized independentReportsRequiredAndRequested
      independentReportsAndCertificateSent architectOrEngineerReportsRequiredAndRequested
      periodicReportsAndCertificatesProduced : Prop) : Prop :=
  verifiedEditionApplies ∧
    (plansRequested → plansAndMajorAlterationsSupplied ∧ transmissionToBeneficiarySyndicateAuthorized) ∧
    (independentReportsRequiredAndRequested → independentReportsAndCertificateSent) ∧
    (architectOrEngineerReportsRequiredAndRequested → periodicReportsAndCertificatesProduced)

/-- Schedule II, items 12 and 14. The end-of-work notice duties distinguish
    common portions from the case of an unknown beneficiary. -/
def endOfWorkNoticesComply
    (verifiedEditionApplies commonPortionsCompleted knownBeneficiariesAndSyndicateNotified
      managerAndFuturePrivatePortionPurchasersNotified beneficiaryUnknownCoveredWorkComplete
      managerAndFuturePurchaserNotified : Prop) : Prop :=
  verifiedEditionApplies ∧
    (commonPortionsCompleted → knownBeneficiariesAndSyndicateNotified ∧
      managerAndFuturePrivatePortionPurchasersNotified) ∧
    (beneficiaryUnknownCoveredWorkComplete → managerAndFuturePurchaserNotified)

/-- Schedule II, items 13, 16 and 17. Participation, recipients and inspections
    are assessed against the applicable verified requirements. -/
def inspectionUndertakingsMet
    (verifiedEditionApplies preacceptanceInspectionRequired jointInspectionAndChecklistComplete
      copiesProvidedToRequiredRecipients managerRequestsFindings findingsSentToManager
      managerInspectionProgramFollowed siteAccessAndRequiredReportsProvided
      collaborationWithAppointedRepresentative : Prop) : Prop :=
  verifiedEditionApplies ∧
    (preacceptanceInspectionRequired → jointInspectionAndChecklistComplete ∧
      copiesProvidedToRequiredRecipients ∧ (managerRequestsFindings → findingsSentToManager)) ∧
    managerInspectionProgramFollowed ∧ siteAccessAndRequiredReportsProvided ∧
    collaborationWithAppointedRepresentative

/-- Schedule II, items 18 and 19. Required fees include applicable membership,
    renewal, inspection and arbitration charges. -/
def preservationAndFeesUndertakingsMet
    (verifiedEditionApplies preservationRequired contractorTookMeasures
      beneficiaryForcedToActUrgently beneficiaryReimbursed applicableFeesPaid : Prop) : Prop :=
  verifiedEditionApplies ∧
    (preservationRequired → contractorTookMeasures ∨
      (beneficiaryForcedToActUrgently ∧ beneficiaryReimbursed)) ∧
    applicableFeesPaid

end QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule
