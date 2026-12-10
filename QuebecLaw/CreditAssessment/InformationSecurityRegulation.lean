namespace QuebecLaw.CreditAssessment.InformationSecurityRegulation

/-- Section 1. Qualifying statuses under the enabling statutes. -/
def regulationApplies
    (authorizedInsurerOrMutualFederation qualifyingCooperative
     authorizedDepositInstitution authorizedTrustCompany designatedCreditAssessmentAgent : Prop) :
    Prop :=
  authorizedInsurerOrMutualFederation ∨ qualifyingCooperative ∨ authorizedDepositInstitution ∨
    authorizedTrustCompany ∨ designatedCreditAssessmentAgent

/-- Section 2. The grounds refer to an infringement affecting an information system
or information it contains. -/
def qualifiesAsInformationSecurityIncident
    (affectsAvailability affectsIntegrity affectsConfidentiality : Prop) : Prop :=
  affectsAvailability ∨ affectsIntegrity ∨ affectsConfidentiality

/-- Section 3. Policy adoption, implementation and the required categories of procedure. -/
def incidentPolicyComplies
    (developed implemented detectionAssessmentAndResponseProcedures
     internalReportingProcedures otherStakeholderReportingProcedures : Prop) : Prop :=
  developed ∧ implemented ∧ detectionAssessmentAndResponseProcedures ∧
    internalReportingProcedures ∧ otherStakeholderReportingProcedures

/-- Section 4. A cooperative designates a manager. Other covered entities designate an officer. -/
def monitoringDesignationComplies
    (written cooperative designatesManager designatesOfficer : Prop) : Prop :=
  written ∧ (cooperative → designatesManager) ∧ (¬ cooperative → designatesOfficer)

/-- Section 5. The second route is keyed to reporting or notice to a specified third party. -/
def initialNoticeRequired
    (potentialAdverseEffects reportedToOfficersOrManagers
     reportedOrNotifiedToQualifyingThirdParty : Prop) : Prop :=
  (potentialAdverseEffects ∧ reportedToOfficersOrManagers) ∨
    reportedOrNotifiedToQualifyingThirdParty

/-- Section 5. The elapsed interval runs from the applicable reporting trigger. -/
def initialNoticeTimely (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ 24

/-- Section 6. A qualifying CAI notification also triggers simultaneous AMF notification. -/
def simultaneousNoticeComplies (qualifyingCAINotice simultaneousAMFNotice : Prop) : Prop :=
  qualifyingCAINotice → simultaneousAMFNotice

/-- Section 7. The AMF provides the required form on its website. -/
def notificationFormComplies (usesRequiredAMFForm : Prop) : Prop :=
  usesRequiredAMFForm

/-- Section 8. The interval runs from the preceding notice and applies until the
confirmation of both incident control and normal operations has been sent. -/
def followUpTimingComplies (daysSincePreviousNotice : Nat)
    (requiredClosureConfirmationSent : Prop) : Prop :=
  ¬ requiredClosureConfirmationSent → daysSincePreviousNotice ≤ 3

/-- Section 9. The final report is due within 30 days after sending the confirmation. -/
def finalReportComplies (daysAfterConfirmationSent : Nat)
    (identifiesSourceAndType recurrenceAssessment actionsTakenToReduceRecurrence : Prop) : Prop :=
  daysAfterConfirmationSent ≤ 30 ∧ identifiesSourceAndType ∧ recurrenceAssessment ∧
    actionsTakenToReduceRecurrence

structure RegisterEntry where
  incidentDateAndTime : Prop
  location : Prop
  nature : Prop
  descriptionAndRecurrenceAssessment : Prop
  injury : Prop
  thirdParties : Prop
  actionsTaken : Prop
  residualRiskDecisionAndReasons : Prop
  plannedActions : Prop
  closureDate : Prop

/-- Section 10. Required contents for each incident in a current register. -/
def currentRegisterEntryComplies (current : Prop) (entry : RegisterEntry) : Prop :=
  current ∧ entry.incidentDateAndTime ∧ entry.location ∧ entry.nature ∧
    entry.descriptionAndRecurrenceAssessment ∧ entry.injury ∧ entry.thirdParties ∧
    entry.actionsTaken ∧ entry.residualRiskDecisionAndReasons ∧ entry.plannedActions ∧
    entry.closureDate

/-- Section 11. The five-year minimum runs from the final report in section 9. -/
def registerRetentionComplies (yearsFromFinalReport : Nat)
    (secure confidential integrityMaintained : Prop) : Prop :=
  5 ≤ yearsFromFinalReport ∧ secure ∧ confidential ∧ integrityMaintained

/-- Section 12. Potential sanction for four prescribed failures. -/
def section12PenaltyAvailable
    (coveredEntity designationFailure initialNoticeFailure simultaneousNoticeFailure
     followUpFailure : Prop) : Prop :=
  coveredEntity ∧
    (designationFailure ∨ initialNoticeFailure ∨ simultaneousNoticeFailure ∨ followUpFailure)

def section12PenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- Section 13. Potential sanction for the listed policy, register and retention failures. -/
def section13PenaltyAvailable
    (coveredEntity policyFailure currentRegisterFailure fiveYearRetentionFailure : Prop) : Prop :=
  coveredEntity ∧ (policyFailure ∨ currentRegisterFailure ∨ fiveYearRetentionFailure)

def section13PenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

/-- Section 14. Six calendar months after Gazette publication, as confirmed by the AMF. -/
def commencementDateYYYYMMDD : Nat := 20250423

end QuebecLaw.CreditAssessment.InformationSecurityRegulation
