namespace QuebecLaw.HighwaySafety.ImpoundmentAndRecovery

/-- Section 202.5. Applies to a noncompliance with one of the statutorily listed demands. -/
def refusalSuspensionDays (qualifyingDemand failedOrRefused : Bool) : Option Nat :=
  if qualifyingDemand && failedOrRefused then some 90 else none

/-- Section 202.5.1. The archive marks the whole section as awaiting commencement.
The independent commencement evidence is required rather than the XML sentinel date. -/
def orientationTestAuthorized (expressCommencementVerified drivingOrCareOrControl
    reasonableGroundsToSuspectDanger atInterception : Prop) : Prop :=
  expressCommencementVerified ∧ drivingOrCareOrControl ∧
    reasonableGroundsToSuspectDanger ∧ atInterception

def orientationSuspensionRequired (expressCommencementVerified lawfullyRequiredTest
    classifiedTestFailure : Prop) : Prop :=
  expressCommencementVerified ∧ lawfullyRequiredTest ∧ classifiedTestFailure

def orientationSuspensionContinues (expressCommencementVerified validOrientationSuspension
    qualifyingMedicalClearance : Prop) : Prop :=
  expressCommencementVerified ∧ validOrientationSuspension ∧ ¬ qualifyingMedicalClearance

inductive RoadsideSuspensionBasis where
  | section202_1_4 | section202_4 | section202_4_1 | section202_5 | section202_5_1 | other

/-- Section 202.6. Valid suspension and illegal or potentially dangerous occupancy are
distinct legal requirements. -/
def suspensionBasisSupportsRoadsideImpound (orientationSectionCommenced : Prop) :
    RoadsideSuspensionBasis → Prop
  | .section202_5_1 => orientationSectionCommenced
  | .other => False
  | _ => True

def roadsideImpoundAuthorized (basis : RoadsideSuspensionBasis) (orientationSectionCommenced
    suspensionImposed illegalOrPotentiallyDangerousOccupancy : Prop) : Prop :=
  suspensionBasisSupportsRoadsideImpound orientationSectionCommenced basis ∧
    suspensionImposed ∧ illegalOrPotentiallyDangerousOccupancy

inductive RoadsideExpensePayer where
  | owner | heavyVehicleOperator
  deriving DecidableEq

def roadsideImpoundExpensePayer (heavyVehicle : Bool) : RoadsideExpensePayer :=
  if heavyVehicle then .heavyVehicleOperator else .owner

/-- Section 202.6.1. The suspended person's refusal to receive the report does not stay suspension. -/
def suspensionReportDutiesMet (prescribedReport copyLeft societeRequiresCopy
    societeCopySent : Prop) : Prop :=
  prescribedReport ∧ copyLeft ∧ (societeRequiresCopy → societeCopySent)

/-- Section 202.6.2. Review applies to a ninety-day licence or entitlement suspension. -/
def societeReviewAvailable (suspensionOfLicenceOrRight : Prop) (suspensionDays : Nat) : Prop :=
  suspensionOfLicenceOrRight ∧ suspensionDays = 90

/-- Sections 202.6.3–202.6.4. Prescribed application filing and supporting documentation. -/
def reviewApplicationFormFiled (completedOfficialForm filedAtSocieteOffice feesPaid : Prop) :
    Prop :=
  completedOfficialForm ∧ filedAtSocieteOffice ∧ feesPaid

def reviewProceedsOnRecord (meetingRequested : Prop) : Prop := ¬ meetingRequested

def reviewApplicationAttachmentsComplete (signedByPerson peaceOfficerReport
    technicianCertificateCopy evaluatingOfficerFindingsCopy : Prop) : Prop :=
  signedByPerson ∧ peaceOfficerReport ∧
    (technicianCertificateCopy ∨ evaluatingOfficerFindingsCopy)

inductive ReviewEvidenceKind where
  | relevantWrittenRepresentationsOrInformation
  | peaceOfficerReportOrRelevantDocument
  | classifiedTechnicalOrEvaluationDocument
  | relevantMeetingRepresentationsOrInformation
  | other

/-- Section 202.6.5. Meeting submissions can be considered only when a meeting occurs. -/
def reviewEvidenceCanBeConsidered (meetingHeld : Prop) : ReviewEvidenceKind → Prop
  | .relevantMeetingRepresentationsOrInformation => meetingHeld
  | .other => False
  | _ => True

inductive LiftingGround where
  | noAlcoholForListedProhibitions
  | belowApplicableAlcoholThreshold
  | noDrugImpairment
  | reasonableExcuseForListedDemand
  | noDrivingCareOrControlInStatutoryCircumstances
  deriving DecidableEq

/-- Section 202.6.6. A legally applicable ground must be established on the balance of
probabilities. Classification of the suspension and medical or evidential facts is external. -/
def suspensionMustBeLifted (isApplicableGround establishedOnBalanceOfProbabilities : Prop)
    (_ground : LiftingGround) : Prop :=
  isApplicableGround ∧ establishedOnBalanceOfProbabilities

/-- Sections 202.6.6 and 202.6.12. Either review body lifting the suspension triggers reimbursement. -/
def reviewFeesMustBeReimbursed (societeLifted tribunalLifted feesPaidToSociete : Prop) : Prop :=
  (societeLifted ∨ tribunalLifted) ∧ feesPaidToSociete

/-- Section 202.6.7. The statement substitute requires attested first-hand ascertainment. -/
def officerReportMayReplaceStatement (personallyAscertainedFactsAttested
    originalOrAuthorizedCertifiedCopy : Prop) : Prop :=
  personallyAscertainedFactsAttested ∧ originalOrAuthorizedCertifiedCopy

def technicalDocumentCopyEvidencesContents (qualifyingTechnicianCertificateOrEvaluationCopy :
    Prop) : Prop :=
  qualifyingTechnicianCertificateOrEvaluationCopy

/-- Sections 202.6.8 and 202.6.9. The applicable trigger date is calculated independently. -/
def requestedReviewMeetingTimely (daysAfterDulyFiled : Nat) : Prop := daysAfterDulyFiled ≤ 10

def societeReviewDecisionTimely (feesPaid : Prop) (daysFromFilingOrMeeting : Nat) : Prop :=
  feesPaid ∧ daysFromFilingOrMeeting ≤ 10

/-- Section 202.6.10. Filing by itself leaves a valid suspension in effect. -/
def reviewFilingDoesNotLift (validSuspension otherwiseLifted : Prop) : Prop :=
  validSuspension ∧ ¬ otherwiseLifted

/-- Section 202.6.11. Contest period before the Administrative Tribunal of Québec. -/
def tribunalContestTimely (daysAfterSocieteReviewDecision : Nat) : Prop :=
  daysAfterSocieteReviewDecision ≤ 10

def article107StayAppliesToThisContest : Bool := false

/-- Section 202.7. Every suspension under the division must be reported as directed. -/
def suspensionReportedAsRequired (suspensionUnderDivision noticeInDirectedTimeAndManner :
    Prop) : Prop :=
  suspensionUnderDivision → noticeInDirectedTimeAndManner

/-- Section 202.7.1. Applies to section 202.1.3 and the stated fine range. -/
def contravenesSection202_7_1 (failedToComplyWith202_1_3 reasonableExcuse : Prop) : Prop :=
  failedToComplyWith202_1_3 ∧ ¬ reasonableExcuse

def section202_7_1FineBounds : Nat × Nat := (200, 300)

/-- Section 202.8. The reasonable-excuse branch qualifies demand noncompliance. -/
def contravenesSection202_8 (contravenedListedProhibition failedToComplyWith202_3
    reasonableExcuse : Prop) : Prop :=
  contravenedListedProhibition ∨ (failedToComplyWith202_3 ∧ ¬ reasonableExcuse)

def section202_8FineBounds : Nat × Nat := (300, 600)

/-- Section 209.1. Independent legally classified grounds for immediate seizure. -/
def unlicensedOrLicenceConditionSeizureAuthorized (reasonableCauseOfUnlicensedDriving
    applicableInterlockLicenceDrivingBreach section76_1_12DrivingCareOrControlBreach :
    Prop) : Prop :=
  reasonableCauseOfUnlicensedDriving ∨ applicableInterlockLicenceDrivingBreach ∨
    section76_1_12DrivingCareOrControlBreach

def section209_1ImpoundDays : Nat := 30

/-- Section 209.2. The statutory list includes certain portions of sections 190 and 194,
so the exact sanction authority must be legally classified. -/
def sanctionedDriverSeizureAuthorized (reasonableGroundsOfSection106_1Sanction
    sanctionCoversVehicleClass sanctionImposedUnderListedAuthority : Prop) : Prop :=
  reasonableGroundsOfSection106_1Sanction ∧ sanctionCoversVehicleClass ∧
    sanctionImposedUnderListedAuthority

def section209_2ImpoundDays : Nat := 30

end QuebecLaw.HighwaySafety.ImpoundmentAndRecovery
