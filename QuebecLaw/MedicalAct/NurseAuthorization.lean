import Std

namespace QuebecLaw.MedicalAct.NurseAuthorization

inductive ActivityProvision where
  | section2
  | section4
  | section5
  deriving DecidableEq, Repr

/-- Section 1. The regulation concerns specified physician activities that nurses
may perform subject to prescribed requirements. -/
def regulatedActivityScope (verifiedApplicableVersion coveredPhysicianActivity nurse : Prop) : Prop :=
  verifiedApplicableVersion ∧ coveredPhysicianActivity ∧ nurse

/-- Section 2. The eligible act must fall within the nurse’s reserved care
activity and within the provision’s express authorization. -/
def section2Scope (verifiedApplicableVersion nurse actsWithinReservedNursingActivity
    activityWithinEnumeratedScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ nurse ∧ actsWithinReservedNursingActivity ∧ activityWithinEnumeratedScope

/-- Section 3. Model the distinct consultation and referral obligations using
verified triggering facts. -/
def section3Duties (verifiedApplicableVersion consultationTriggered referralTriggered
    consultedAuthorizedProfessionalOrTeam referredToPhysician : Prop) : Prop :=
  verifiedApplicableVersion ∧
    (consultationTriggered → consultedAuthorizedProfessionalOrTeam) ∧
    (referralTriggered → referredToPhysician)

/-- Section 4. A public health activity must be within the specified statutory scope,
with any applicable program protocol observed. -/
def section4Scope (verifiedApplicableVersion nurse underNationalPublicHealthProgram
    activityWithinEnumeratedScope protocolRequired compliedWithProtocol : Prop) : Prop :=
  verifiedApplicableVersion ∧ nurse ∧ underNationalPublicHealthProgram ∧ activityWithinEnumeratedScope ∧
    (protocolRequired → compliedWithProtocol)

/-- Section 5. Membership in the stated activity scope is a legal input. -/
def section5Scope (verifiedApplicableVersion nurse activityWithinEnumeratedScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ nurse ∧ activityWithinEnumeratedScope

/-- Section 6. The individual-prescription rules apply to the three authorizing sections. -/
def compliesWithIndividualPrescriptionRules (verifiedApplicableVersion compliesWithM9r25 : Prop)
    (_source : ActivityProvision) : Prop :=
  verifiedApplicableVersion ∧ compliesWithM9r25

structure Qualifications where
  designatedDiploma : Prop
  bachelorByAccumulatedCertificates : Prop
  nursingCertificates : Nat
  universityScheduleOneHours : Nat
  frenchStateDiploma : Prop
  quebecFranceArrangementPermit : Prop
  outsideQuebecAuthorizationPermit : Prop
  nursingUniversityDiplomaOutsideQuebec : Prop
  communityHealthHours : Nat

/-- Section 7. Represents the alternative credential routes and their hour minima.
Schedule I coverage and recognition must be established when counting its hours. -/
def ordinaryQualification (verifiedApplicableVersion : Prop) (q : Qualifications) : Prop :=
  verifiedApplicableVersion ∧
    (q.designatedDiploma ∨
     (q.bachelorByAccumulatedCertificates ∧ 2 ≤ q.nursingCertificates ∧ 45 ≤ q.universityScheduleOneHours) ∨
     (q.frenchStateDiploma ∧ q.quebecFranceArrangementPermit) ∨
     q.outsideQuebecAuthorizationPermit ∨
     (q.nursingUniversityDiplomaOutsideQuebec ∧ 45 ≤ q.communityHealthHours ∧ 45 ≤ q.universityScheduleOneHours))

/-- Section 8. The Order’s attestation must cover successful completion of
the required two hours and subject areas. -/
def trainingAttestation (verifiedApplicableVersion orderIssued successfulInRequiredAreas : Prop)
    (trainingHours : Nat) : Prop :=
  verifiedApplicableVersion ∧ orderIssued ∧ successfulInRequiredAreas ∧ 2 ≤ trainingHours

structure TransitionalEvidence where
  nursingCollegeDiploma : Prop
  practisedOnJune30_2017UnderCollectivePrescription : Prop
  writtenAttestationOfPriorApplication : Prop
  attestorIsDirectorOfNursingCare : Prop
  outsideSpecifiedInstitutionCentre : Prop
  attestorSignedCollectivePrescription : Prop

def collectivePrescriptionTransitionEvidence (e : TransitionalEvidence) : Prop :=
  e.nursingCollegeDiploma ∧ e.practisedOnJune30_2017UnderCollectivePrescription ∧
    e.writtenAttestationOfPriorApplication ∧
    (e.attestorIsDirectorOfNursingCare ∨
      (e.outsideSpecifiedInstitutionCentre ∧ e.attestorSignedCollectivePrescription))

/-- Section 9. The evidence relates to section 2 activities. -/
def section2Continuation (verifiedApplicableVersion priorActsUnderSection2 : Prop)
    (e : TransitionalEvidence) : Prop :=
  verifiedApplicableVersion ∧ priorActsUnderSection2 ∧ collectivePrescriptionTransitionEvidence e

/-- Section 10. The evidence relates to section 4 activities. -/
def section4Continuation (verifiedApplicableVersion priorActsUnderSection4 : Prop)
    (e : TransitionalEvidence) : Prop :=
  verifiedApplicableVersion ∧ priorActsUnderSection4 ∧ collectivePrescriptionTransitionEvidence e

/-- Section 11. Transitional eligibility requires attestation before
12 July 2018. Date uses YYYYMMDD. -/
def transitionalAttestationTimely (verifiedApplicableVersion qualifiedAttestation : Prop)
    (attestationDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ qualifiedAttestation ∧ attestationDate < 20180712

/-- Schedule I. Covers recognition and the two identified routes for
acquiring university-level training with the required curriculum. -/
def scheduleOneTrainingQualifies (verifiedApplicableVersion orderRecognized
    coveredRequiredCurriculum acquiredInUniversityNursingDiploma
    acquiredFromTrainerWhoIsOrderMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ orderRecognized ∧ coveredRequiredCurriculum ∧
    (acquiredInUniversityNursingDiploma ∨ acquiredFromTrainerWhoIsOrderMember)

end QuebecLaw.MedicalAct.NurseAuthorization
