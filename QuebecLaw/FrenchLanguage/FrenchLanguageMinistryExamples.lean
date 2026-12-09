import QuebecLaw.FrenchLanguage.FrenchLanguageMinistry

namespace QuebecLaw.FrenchLanguage

example : ¬ section155_ministerialAdvisoryDuty False False True False :=
  fun duty => duty.2 trivial

example : ¬ section156_consultationAndAdviceDuties True False False False :=
  fun duty => duty.1 trivial

example : section156_0_1_canadianFrancophonieDuties True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ section156_1_measuresImplementationDuty True True False :=
  fun duty => (duty trivial).2

example : ¬ section156_2_francophoneLinguisticHeritageElement True False :=
  fun element => element.2

example : section156_3_ministerMayExercisePower ⟨True, False, False, False, False, True⟩
    .interveneInProceeding :=
  ⟨trivial, trivial⟩

example : ¬ section156_4_annualReportScope True True :=
  fun scope => scope.2 trivial

example : section156_4_annualReportTiming True False True :=
  ⟨fun sitting => sitting trivial, fun _ => trivial⟩

example : ¬ section156_5_informationTransmissionDuty .internalDesignee True True False :=
  fun duty => (duty trivial).2

example : ¬ section156_6_administrationListDuty True False := fun duty => duty.2

example : ¬ section156_7_ministerMayRequireOfficeReview .complianceInspection False True :=
  fun authority => authority.1

example : section156_8_departmentUnderFrenchLanguageMinister := trivial

example : ¬ section156_9_deputyAppointmentRequirement True False := fun appointment => appointment.2

example : ¬ section156_10_deputyDuties True True False := fun duties => duties.2 trivial

end QuebecLaw.FrenchLanguage
