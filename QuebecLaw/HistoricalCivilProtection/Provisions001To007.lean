namespace QuebecLaw.HistoricalCivilProtection.Provisions001To007

/-- Both archive notices place replacement on 1 September 1980. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19800901

inductive CoordinatorFunction where
  | representQuebecWithCanadaForWartimeProtectionPlan
  | agreementsAndProjectsWithCanadaOrBorderingProvince
  | directCoordinateAndImplementProtectionMeasuresInQuebec
  | otherRelatedAssignedDuty
  deriving DecidableEq

/-- P-33, s. 1. -/
def civilProtectionCoordinatorAppointmentPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (quebecGovernmentAppointsCivilProtectionCoordinator : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (quebecGovernmentAppointsCivilProtectionCoordinator)

/-- P-33, s. 2. -/
def authorizedCoordinatorFunction (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (function : CoordinatorFunction) (governmentAuthorized : CoordinatorFunction → Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentAuthorized function)

/-- P-33, s. 3. -/
def municipalCivilProtectionAgreementPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (municipalCorporation priorGeneralOrSpecialMunicipalCommissionApproval powersNecessaryToImplementQuebecCivilProtectionAgreement : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalCorporation ∧ priorGeneralOrSpecialMunicipalCommissionApproval ∧ powersNecessaryToImplementQuebecCivilProtectionAgreement)

/-- P-33, s. 4. -/
def civilProtectionStaffAppointmentAndPayPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (governmentActForStatutoryPurposes officerOrEmployeeAppointment setsSalaryOrIndemnity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentActForStatutoryPurposes ∧ (officerOrEmployeeAppointment ∨ setsSalaryOrIndemnity))

/-- P-33, s. 5. -/
def civilProtectionPersonalImmunityGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coordinatorOrOfficerOrEmployeeAppointedUnderAct actsInAssignedStatutoryDuties goodFaith : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coordinatorOrOfficerOrEmployeeAppointedUnderAct ∧ actsInAssignedStatutoryDuties ∧ goodFaith)

/-- P-33, s. 6. -/
def civilProtectionCoordinatorDisqualificationException (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (statutoryCoordinator receivesAllocatedIndemnitiesOrDutyExpenses incursSection55DisqualificationFromPayment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (statutoryCoordinator ∧ receivesAllocatedIndemnitiesOrDutyExpenses → ¬ incursSection55DisqualificationFromPayment)

/-- P-33, s. 7. -/
def civilProtectionExpensePaymentDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (governmentExpenseOccasionedByAct paidFromConsolidatedRevenueFund : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentExpenseOccasionedByAct → paidFromConsolidatedRevenueFund)

end QuebecLaw.HistoricalCivilProtection.Provisions001To007
