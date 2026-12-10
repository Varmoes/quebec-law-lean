namespace QuebecLaw.HighwaySafety.Licensing

/-- Section 76.1.4. Two-year extension to one- and three-year sanctions. -/
def additionalSanctionPeriod (qualifyingDemandRefusalOrHighAlcoholOffence : Bool) (years : Nat) : Prop :=
  if qualifyingDemandRefusalOrHighAlcoholOffence then years = 2 else years = 0

/-- Section 76.1.4.1. Health assessment exemption and maintenance assessment. -/
def comprehensiveAssessmentExemptionApplies (qualifyingHealthAssessment positiveHealthAssessment maintenanceAssessmentPassed : Prop) : Prop :=
  qualifyingHealthAssessment ∧ positiveHealthAssessment ∧ maintenanceAssessmentPassed

/-- Section 76.1.5. Two-year interlock licence condition. -/
def twoYearInterlockConditionApplies (personUnderSection76point1point4 newLicence comprehensiveOrMaintenanceAssessmentPassed : Prop) : Prop :=
  personUnderSection76point1point4 ∧ newLicence ∧ comprehensiveOrMaintenanceAssessmentPassed

/-- Section 76.1.6. Interlock requirement on new and subsequent licences. -/
def lifetimeInterlockConditionApplies (coveredCurrentCancellationOrSuspension priorCoveredCancellationOrSuspensionWithinTenYears : Prop) : Prop :=
  coveredCurrentCancellationOrSuspension ∧ priorCoveredCancellationOrSuspensionWithinTenYears

/-- Section 76.1.6.1. Venue, service and supporting evidence. -/
def interlockReliefApplicationComplies (courtAtApplicantDomicile societeServed intendedEvidenceAttached : Prop) (daysBeforePresentation : Nat) : Prop :=
  courtAtApplicantDomicile ∧ societeServed ∧ intendedEvidenceAttached ∧ 60 ≤ daysBeforePresentation

/-- Section 76.1.6.2. Société disclosure of device data and relevant information. -/
def societeDisclosureComplies (servedWithApplication disclosedToCourtAndApplicant allDeviceDataAndRelevantInformation : Prop) (daysBeforePresentation : Nat) : Prop :=
  servedWithApplication → disclosedToCourtAndApplicant ∧ allDeviceDataAndRelevantInformation ∧ 30 ≤ daysBeforePresentation

/-- Section 76.1.6.3. Lifetime condition continues on renewed sanctions. -/
def renewedSanctionRuleApplies (alreadyUnderLifetimeRule newCancellationOrSuspension : Prop) : Prop :=
  alreadyUnderLifetimeRule ∧ newCancellationOrSuspension

/-- Section 76.1.6.4. Suspension of specified assessment and voluntary interlock rules. -/
def specifiedRequirementsSuspended (personUnderLifetimeRule currentlySubjectToInterlockCondition : Prop) : Prop :=
  personUnderLifetimeRule ∧ currentlySubjectToInterlockCondition

/-- Section 76.1.7. High blood alcohol definition for reinstatement rules. -/
def highBloodAlcoholCategory (criminalCode320point14Offence courtFindingOfLevelAtOffence : Prop) (mgPer100ml : Nat) : Prop :=
  criminalCode320point14Offence ∧ courtFindingOfLevelAtOffence ∧ 160 ≤ mgPer100ml

/-- Section 76.1.7. Offence categories based on the applicable Criminal Code provision. -/
def alcoholOrDrugOffenceCategory (under320point14 highBloodAlcoholCategoryApplies : Prop) : Prop :=
  under320point14 ∧ ¬ highBloodAlcoholCategoryApplies

def demandRefusalCategory (under320point15 demandUnder320point27Or320point28 : Prop) : Prop :=
  under320point15 ∧ demandUnder320point27Or320point28

def failureToStopCategory (under320point16 : Prop) : Prop :=
  under320point16

def fleeingPeaceOfficerCategory (under320point17 : Prop) : Prop :=
  under320point17

/-- Section 76.1.8. Discretionary interlock-only licence. -/
def conditionalLicenceMayBeIssued (failedOrRefusedCoveredAssessment societeDeterminesPeriod approvedInterlockRequired : Prop) : Prop :=
  failedOrRefusedCoveredAssessment ∧ societeDeterminesPeriod ∧ approvedInterlockRequired

/-- Section 76.1.9. Authorized assessment setting and provider. -/
def assessmentProviderComplies (qualifiedRehabilitationOrHospitalCentre assessorAuthorizedByProperBody governingAgreementRulesComplied : Prop) : Prop :=
  qualifiedRehabilitationOrHospitalCentre ∧ assessorAuthorizedByProperBody ∧ governingAgreementRulesComplied

/-- Section 76.1.10. Excluded time for one- and two-year interlock periods. -/
def interlockPeriodTimeExcluded (licenceSuspended prohibitionUnderSection93point1FirstParagraph : Prop) : Prop :=
  licenceSuspended ∨ prohibitionUnderSection93point1FirstParagraph

/-- Section 76.1.11. Learner replacement and learning period. -/
def replacementLearnerLicenceRequired (cancelledLicenceWasLearner : Prop) : Prop :=
  cancelledLicenceWasLearner

/-- Section 76.1.12. Discretionary medical interlock exemption. -/
def medicalInterlockExemptionMayBeGranted (exceptionalMedicalReasons : Prop) : Prop :=
  exceptionalMedicalReasons

/-- Section 76.2. Deemed disqualification. -/
def drivingDeemedDisqualified (section76point1point1RestrictedHolder droveRoadVehicle missingRequiredInterlock violatedInterlockConditions : Prop) : Prop :=
  section76point1point1RestrictedHolder ∧ droveRoadVehicle ∧ (missingRequiredInterlock ∨ violatedInterlockConditions)

/-- Section 76.3. Learner and no-prior-licence bars. -/
def restrictedLicenceNotBarred (cancelledLicenceWasLearner previouslyHeldQualifyingPassengerVehicleLicence : Prop) : Prop :=
  ¬ cancelledLicenceWasLearner ∧ previouslyHeldQualifyingPassengerVehicleLicence

/-- Section 76.4. Adapted cross-references. -/
def restrictedLicenceCrossReferencesApply (restrictedLicenceUnderSection76point1point1 : Prop) : Prop :=
  restrictedLicenceUnderSection76point1point1

/-- Section 80.1. Reinstatement waiting periods. -/
def post187point1LicenceTimingComplies (regulatoryConditionsAndFormalitiesMet : Prop) (otherSanctionsInPriorTwoYears monthsElapsed : Nat) : Prop :=
  regulatoryConditionsAndFormalitiesMet ∧ (if otherSanctionsInPriorTwoYears = 0 then 3 else if otherSanctionsInPriorTwoYears = 1 then 6 else 12) ≤ monthsElapsed

/-- Section 81. Grounds for discretionary refusal to issue or change class. -/
def licenceRefusalGroundEstablished (refusedAssessmentOrReportMissing prescribedRelativeIncompatibility establishedUnaddressedIncompatibility refusedOrFailedProficiency prescribedDebt : Prop) : Prop :=
  refusedAssessmentOrReportMissing ∨ prescribedRelativeIncompatibility ∨ establishedUnaddressedIncompatibility ∨ refusedOrFailedProficiency ∨ prescribedDebt

/-- Section 82. Grounds to decline removal of licence condition. -/
def conditionRemovalRefusalGroundEstablished (refusedAssessmentOrReportMissing originalConditionPersistsPerReport refusedOrFailedProficiency : Prop) : Prop :=
  refusedAssessmentOrReportMissing ∨ originalConditionPersistsPerReport ∨ refusedOrFailedProficiency


/-- Section 76.1.4. Qualifying offence and sanction history trigger a comprehensive assessment. -/
def comprehensiveAssessmentRequired
    (qualifyingDemandRefusalOrHighAlcoholOffence noCoveredPriorSanctionInTenYears : Prop) : Prop :=
  qualifyingDemandRefusalOrHighAlcoholOffence ∧ noCoveredPriorSanctionInTenYears

/-- Section 76.1.6. Review eligibility after qualifying time under a second sanction. -/
def interlockReliefMayBeRequested (secondCancellationOrSuspension : Prop)
    (creditedInterlockYears : Nat) : Prop :=
  secondCancellationOrSuspension ∧ 10 ≤ creditedInterlockYears

/-- Section 76.1.12. An exempt driver remains subject to the zero-alcohol requirement. -/
def medicallyExemptDriverComplies (medicalExemption drivingOrCareOrControl alcoholPresent : Prop) :
    Prop :=
  medicalExemption ∧ drivingOrCareOrControl → ¬ alcoholPresent

end QuebecLaw.HighwaySafety.Licensing
