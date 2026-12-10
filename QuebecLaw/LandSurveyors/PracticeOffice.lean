namespace QuebecLaw.LandSurveyors.PracticeOffice

/-- A-23, r. 17, s. 1. -/
def currentFrenchPracticeScope (verifiedApplicableVersion : Prop)
    (practisesAsLandSurveyorPartTimeOrFullTime onOwnAccount inOrganizationMainlyForLandSurveying : Prop) : Prop :=
  verifiedApplicableVersion ∧ (practisesAsLandSurveyorPartTimeOrFullTime ∧ (onOwnAccount ∨ inOrganizationMainlyForLandSurveying))

/-- S. 1 in the earlier French wording retained in the English-labelled placeholder. -/
def historicalPlaceholderPracticeScope (verifiedFormerVersion onOrderRoll
    practisesAsLandSurveyorPartTimeOrFullTime onOwnAccount eligibleSoloPartnerOrShareholder : Prop) : Prop :=
  verifiedFormerVersion ∧ onOrderRoll ∧ practisesAsLandSurveyorPartTimeOrFullTime ∧
    onOwnAccount ∧ eligibleSoloPartnerOrShareholder

/-- A-23, r. 17, s. 2.1. -/
def officeOpeningNoticeDuty (verifiedApplicableVersion : Prop)
    (opensOffice notifiedOrderSecretaryInWriting : Prop) (daysAfterOpening : Nat) : Prop :=
  verifiedApplicableVersion ∧ (opensOffice → notifiedOrderSecretaryInWriting ∧ daysAfterOpening ≤ 15)

/-- A-23, r. 17, s. 3. -/
def officeLocationDuty (verifiedApplicableVersion : Prop)
    (coveredPracticeOffice situatedInQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPracticeOffice → situatedInQuebec)

/-- A-23, r. 17, s. 5. -/
def privateResidenceOfficeDuty (verifiedApplicableVersion : Prop)
    (officeInPrivateResidence partReservedExclusivelyForOffice publicAccessAvoidsPrivateArea : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officeInPrivateResidence → partReservedExclusivelyForOffice ∧ publicAccessAvoidsPrivateArea)

/-- A-23, r. 17, s. 6. -/
def exclusiveConsultationOfficeDuty (verifiedApplicableVersion : Prop)
    (coveredPracticeOffice exclusiveConsultationRoom receivesClientsThere conversationsProtected : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPracticeOffice → exclusiveConsultationRoom ∧ receivesClientsThere ∧ conversationsProtected)

/-- A-23, r. 17, s. 7. -/
def clientWaitingRoomDuty (verifiedApplicableVersion : Prop)
    (coveredPracticeOffice waitingRoomForClients : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPracticeOffice → waitingRoomForClients)

/-- A-23, r. 17, s. 8. -/
def officePermitDisplayDuty (verifiedApplicableVersion : Prop)
    (coveredSurveyor displaysPermitInOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSurveyor → displaysPermitInOffice)

/-- A-23, r. 17, s. 9. -/
def professionalRegulationsDisplayDuty (verifiedApplicableVersion : Prop)
    (coveredSurveyor bothRequiredRegulationsVisibleToPublic orderAddressAndTelephoneOnEach : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSurveyor → bothRequiredRegulationsVisibleToPublic ∧ orderAddressAndTelephoneOnEach)

/-- A-23, r. 17, s. 11. -/
def practiceOfficeAccessHoursDuty (verifiedApplicableVersion : Prop)
    (coveredPracticeOffice openAndPubliclyAccessibleDuringNormalOrPostedHours : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPracticeOffice → openAndPubliclyAccessibleDuringNormalOrPostedHours)

/-- A-23, r. 17, s. 12. -/
def extendedSurveyorAbsenceContinuityDuty (verifiedApplicableVersion : Prop)
    (coveredSurveyor necessaryStepsForServiceContinuity : Prop) (consecutiveWorkingDaysAbsent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSurveyor ∧ 15 < consecutiveWorkingDaysAbsent → necessaryStepsForServiceContinuity)

end QuebecLaw.LandSurveyors.PracticeOffice
