namespace QuebecLaw.ConstructionLabour

inductive ConstructionGenerallyExcludedAct where
  | labourCode
  | collectiveAgreementDecrees
  | workforceVocationalTrainingAndQualification

def section124GeneralExclusionApplies (_act : ConstructionGenerallyExcludedAct)
    (inConstructionIndustry expresslyProvidedOtherwise : Bool) : Bool :=
  inConstructionIndustry && !expresslyProvidedOtherwise

inductive ConstructionTribunalProvisionSource where
  | administrativeLabourTribunalAct
  | labourCode
  | regulationUnderEitherAct

def section124TribunalProvisionApplies (_source : ConstructionTribunalProvisionSource)
    (relevantToTribunalItsMembersOrItsLabourRelationsOfficers tribunalProceedingUnderR20 : Bool) : Bool :=
  relevantToTribunalItsMembersOrItsLabourRelationsOfficers && tribunalProceedingUnderR20

inductive LegacyHydroQuebecJobSite where
  | manicouagan
  | outardes
  | gentilly
  | temiscamingueFallsOne

def section125LabourCodeApplies (_jobSite : LegacyHydroQuebecJobSite)
    (hydroQuebecOrItsEmployee workThenInHandStillUnderway : Bool) : Bool :=
  hydroQuebecOrItsEmployee && workThenInHandStillUnderway

def section126_0_1MeasuresProcessComplies
    (humanRightsAndYouthRightsCommissionConsulted developedMeasuresForWomenAndPersonsRepresentativeOfDiversity
      addressesAccessMaintenanceRetentionAndIncreasedRepresentation : Bool) : Bool :=
  humanRightsAndYouthRightsCommissionConsulted &&
    developedMeasuresForWomenAndPersonsRepresentativeOfDiversity &&
    addressesAccessMaintenanceRetentionAndIncreasedRepresentation

def section126_0_1ReportOrInformationRequired (ministerRequested informationConcernsMeasures :
    Bool) : Bool :=
  ministerRequested && informationConcernsMeasures

def section126_0_1TransmissionComplies
    (providedRequestedMaterial meetsMinisterDeadline meetsMinisterForm : Bool) : Bool :=
  providedRequestedMaterial && meetsMinisterDeadline && meetsMinisterForm

/-- Dates are encoded as YYYYMMDD. The optional date is the commencement of the
qualifying fee regulation under section 123(8.1). Use none only where the qualifying
regulation has not come into force. -/
def section126_0_2FeeWindowApplies (workDay : Nat) (regulationCommencement : Option Nat) : Bool :=
  decide (19950226 ≤ workDay) &&
    match regulationCommencement with
    | some day => decide (workDay < day)
    | none => true

/-- Each component is payable separately, first by the remitting person and then
by the covered employee. Amounts are in mills (one thousandth of a dollar). -/
def section126_0_2FeesInMills (workHours : Nat)
    (withinFeeWindow remitsSupplementaryPlanContributionsAndAssessments
      employeeNotSubjectToAct : Bool) : Nat × Nat :=
  if withinFeeWindow && remitsSupplementaryPlanContributionsAndAssessments &&
      employeeNotSubjectToAct then
    (75 * workHours, 75 * workHours)
  else (0, 0)

def section126_0_2EmployeeFeeMayBeDeducted (employeeFeePayable : Bool) : Bool :=
  employeeFeePayable

inductive ConstructionMinisterDelegationScope where
  | general
  | special

inductive ConstructionMinisterDelegate where
  | ministryPersonnelMember
  | designatedPerson

def section126_0_4MinisterMayDelegate (_scope : ConstructionMinisterDelegationScope)
    (_delegate : ConstructionMinisterDelegate) (powerConferredOnMinisterByAct : Bool) : Bool :=
  powerConferredOnMinisterByAct

def section126_1MinisterOfLabourResponsibleForAdministration : Bool := true

end QuebecLaw.ConstructionLabour
