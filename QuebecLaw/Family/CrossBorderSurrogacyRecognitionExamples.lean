import QuebecLaw.Family.CrossBorderSurrogacyRecognition

namespace QuebecLaw.Family

example : ¬ article541_26_crossBorderRequirements True True False :=
  fun duty => (duty trivial).2

example : ¬ article541_27_registrarNoticeDuty True False := fun duty => duty trivial

example : ¬ article541_28_applicantEligibility True True False True False True :=
  fun eligibility => (eligibility.2.1 trivial).2 id

example : article541_29_informationMeetingRequirements Unit (fun _ => True) (fun _ => True)
    True True True :=
  ⟨trivial, trivial, trivial, fun _ => ⟨trivial, trivial⟩⟩

example : ¬ article541_30_consentFormalities True False False .written :=
  fun formalities => formalities.2 id

example : ¬ article541_31_designationPrerequisites True True True True False :=
  fun prerequisites => prerequisites.2.2.2.2

example : ¬ article541_32_modificationRequirement True False := fun duty => duty trivial

example : ¬ article541_33_certificateOutcomeRequirements False False True False :=
  fun duty => (duty.2 id).2

example : ¬ article541_34_attachedStatusClaimRequired .oneOfTwoApplicantSpouses False := id

example : article541_34_attachedStatusClaimRequired .bothApplicantSpouses False := trivial

example : article541_35_youthProtectionDirectorMayAct True True .complete := ⟨trivial, trivial⟩

example : article541_36_filiationConsentEstablished False True False := Or.inr (Or.inl trivial)

example : ¬ article541_36_hearingRequiredWithoutCertificate False False := fun duty => duty id

example : article541_36_refusalRequired False True := ⟨id, trivial⟩

example : ¬ article541_36_exceptionForIncompleteMinisterialSteps True True False :=
  fun exception => exception.2.2

example : article541_37_recognitionEffectiveDate 9 = 9 := rfl

end QuebecLaw.Family
