namespace QuebecLaw.HighwaySafety.SuspensionReviews

/-- Section 178. Models the offence fine range for violations of sections 170 or 171. -/
def fineFor170Or171
    (contravention : Prop) (fine : Nat) : Prop :=
  contravention ∧ 200 ≤ fine ∧ fine ≤ 300

/-- Section 179. Models the offence fine range for violations of sections 168 or 169. -/
def fineFor168Or169
    (contravention : Prop) (fine : Nat) : Prop :=
  contravention ∧ 600 ≤ fine ∧ fine ≤ 2000

/-- Section 180. Models the automatic sanction for a listed conviction committed with a qualifying vehicle. -/
def triggersAutomaticLicenceSanction
    (listedConviction roadOrOffHighwayVehicle : Prop) : Prop :=
  listedConviction ∧ roadOrOffHighwayVehicle

/-- Section 181. Models the same-event exception to distinct sanctions. -/
def consolidatesImpairedDrivingConvictions
    (multipleConvictions allUnder32014Or32015 sameEvent : Prop) : Prop :=
  multipleConvictions ∧ allUnder32014Or32015 ∧ sameEvent

/-- Section 182. Maintains the section 181 sanction despite a qualifying discharge. -/
def sanctionSurvivesDischarge
    (sanctionUnder181 indictableConviction conditionalOrAbsoluteDischarge : Prop) : Prop :=
  sanctionUnder181 ∧ indictableConviction ∧ conditionalOrAbsoluteDischarge

/-- Section 185. Models the inclusive general threshold for the cancellation or suspension. -/
def demeritThresholdReached
    (points prescribedThreshold : Nat) : Prop :=
  prescribedThreshold ≤ points

/-- Section 187.1. Models suspension of the right to obtain a licence when the offender ceases to hold it. -/
def mustSuspendRightAfterLicenceCeases
    (deemedConvictionUnder94 licenceCeasedAfterOffence : Prop) : Prop :=
  deemedConvictionUnder94 ∧ licenceCeasedAfterOffence

/-- Section 187.3. Models revocation discretion for noncompliance with established conditions of use. -/
def mayRevokeDeviceRestrictedLicence
    (holdsRestrictedLicence breachedUseConditions : Prop) : Prop :=
  holdsRestrictedLicence ∧ breachedUseConditions

/-- Section 188. Models the weighing certificate ground for discretionary vehicle prohibition. -/
def mayProhibitReturnForMissingWeightCertificate
    (validWeightCertificateRequest furnishedWithinTenDays : Prop) : Prop :=
  validWeightCertificateRequest ∧ ¬ furnishedWithinTenDays

/-- Section 189. Distinguishes four triggers for mandatory vehicle prohibition. -/
def mustProhibitVehicleReturn
    (specifiedRightWithdrawn heavyVehicleMeasure ownerLacksRequiredInsurance
    offHighwayVehicleWithNotice : Prop) : Prop :=
  specifiedRightWithdrawn ∨ heavyVehicleMeasure ∨ ownerLacksRequiredInsurance ∨
    offHighwayVehicleWithNotice

/-- Section 190. Models the discretionary ground for assessment or report noncompliance. -/
def maySuspendForAssessmentNoncompliance
    (specifiedAssessment refusalOrMissingReport : Prop) : Prop :=
  specifiedAssessment ∧ refusalOrMissingReport

/-- Section 191. Models the report-based mandatory ground subject to the statutory exception. -/
def mustSuspendForEssentialInconsistency
    (specifiedReport essentiallyInconsistentWithClass : Prop) : Prop :=
  specifiedReport ∧ essentiallyInconsistentWithClass

/-- Section 191.1. Models two alternatives for a discretionary exception. -/
def mayAvoidOrLiftMedicalSuspension
    (societeSatisfied safeWithCompensatoryAbilities safeUnderFunctionalConditions : Prop) : Prop
    :=
  societeSatisfied ∧ (safeWithCompensatoryAbilities ∨ safeUnderFunctionalConditions)

/-- Section 191.2. Models the inclusive special threshold with independently established licence history. -/
def specialDemeritThresholdReached
    (points prescribedThreshold : Nat) (qualifyingLicenceHistory : Prop) : Prop :=
  prescribedThreshold ≤ points ∧ qualifyingLicenceHistory

/-- Section 192. Models the initial suspension trigger after a support-enforcement notice. -/
def mustSuspendOnSupportNotice
    (firstParagraphNoticeReceived : Prop) : Prop :=
  firstParagraphNoticeReceived

/-- Section 194. Identifies when all measures must end following the second notice. -/
def mustLiftPenalNoticeMeasures
    (art365NoticeReceived nextWorkingDay : Prop) : Prop :=
  art365NoticeReceived ∧ nextWorkingDay

/-- Section 194.1. Models the transaction prohibition by qualifying measure and affected counterparty. -/
def transactionBarApplies
    (transferAcquisitionOrLease anotherPartySubjectToSpecifiedMeasures : Prop) : Prop :=
  transferAcquisitionOrLease ∧ anotherPartySubjectToSpecifiedMeasures

/-- Section 194.2. Identifies exceptions for registration or operation following qualifying ownership transfers. -/
def transactionBarAllowsRegistrationOrOperation
    (ownershipTransferByJudgment qualifyingStatutoryTransfer exerciseOfVehicleRight : Prop) :
    Prop :=
  ownershipTransferByJudgment ∨ qualifyingStatutoryTransfer ∨ exerciseOfVehicleRight

/-- Section 194.3. Models the conditions for applying a reimbursement to fines or costs. -/
def reimbursementAppliedToFinesOrCosts
    (prohibitedFromOperatingUnder194 reimbursementRequested entitled : Prop) : Prop :=
  prohibitedFromOperatingUnder194 ∧ reimbursementRequested ∧ entitled

/-- Section 195. Identifies when expiration transforms the remaining licence suspension into suspension of the right to obtain one. -/
def remainingRightSuspension
    (licenceExpiry suspensionEnd : Nat) : Prop :=
  licenceExpiry < suspensionEnd

/-- Section 195.1. Models the trigger including an imposed right suspension that has yet to take effect. -/
def mustSuspendRestrictedLicence
    (issuedUnder76_1_1Or118 laterRightSuspension alreadyInEffectOrImposed : Prop) : Prop :=
  issuedUnder76_1_1Or118 ∧ laterRightSuspension ∧ alreadyInEffectOrImposed

end QuebecLaw.HighwaySafety.SuspensionReviews
