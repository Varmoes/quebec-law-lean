import QuebecLaw.MunicipalTaxation.AssessmentAmendments2026

namespace QuebecLaw.MunicipalTaxation.AssessmentAmendments2026

example : addedAssessmentFieldsPresent requiredAddedFields := fun _ membership => membership

example : ¬ addedAssessmentFieldsPresent [.waterworksConnections, .sanitarySewerConnections] :=
  fun present => (by decide : AddedAssessmentField.stormSewerConnections ∉
    ([.waterworksConnections, .sanitarySewerConnections] : List AddedAssessmentField))
      (present .stormSewerConnections (by decide))

example : scheduleVInsertionPoint .stormSewerConnections = .afterRentalRooms := rfl
example : scheduleVInsertionPoint .workableUnworkedAgriculturalArea =
    .afterRegisteredAgriculturalOperation := rfl

example : formAmendmentsEffectiveDate = 20260319 := rfl
example : assessmentRollTextChange .one = .deleteParagraph "4" 3 := rfl
example : assessmentRollTextChange .two = .deleteParagraph "8" 2 := rfl
example : assessmentRollTextChange .three = .deleteParagraph "12.2" 3 := rfl
example : assessmentRollTextChange .four = .replaceDollarAmount "14" 4 1000 5000 := rfl
example : assessmentRollTextChange .five = .revokeSection "23" := rfl
example : assessmentRollAmendmentsEffectiveDate = 20260319 := rfl

end QuebecLaw.MunicipalTaxation.AssessmentAmendments2026
