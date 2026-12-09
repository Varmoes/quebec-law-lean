import QuebecLaw.PrivateInternationalLaw.PersonalStatusAndUnions

namespace QuebecLaw.PrivateInternationalLaw

example : article3083NaturalPersonStatusAndCapacityLaw "domicile" = "domicile" := rfl
example : article3083LegalPersonLaw "organization" none = "organization" := rfl
example : article3083LegalPersonLaw "organization" (some "place of activity") =
    "place of activity" := rfl
example : article3084MayApplyForumLawProvisionally false true true = true := rfl
example : article3084MayApplyForumLawProvisionally true false false = false := rfl

example : Article3084_1SexDesignationFacts.registrarMayChangeDesignation
    ⟨true, true, true, true, true⟩ = true := rfl
example : Article3084_1SexDesignationFacts.registrarMayChangeGivenNames
    ⟨true, true, true, true, true⟩ false = false := rfl
example : Article3084_1SexDesignationFacts.registrarMayChangeDesignation
    ⟨true, true, false, true, true⟩ = false := rfl

example : article3085ProtectionRegimeLaw "domicile" = "domicile" := rfl
example : Article3085QuebecTutorshipFacts.tutorMayBeAppointed ⟨true, true, true, true⟩ =
    true := rfl
example : Article3085QuebecTutorshipFacts.tutorMayBeAppointed ⟨true, true, false, true⟩ =
    false := rfl
example : article3086CannotInvokeIncapacity true true true false = true := rfl
example : article3086CannotInvokeIncapacity true true true true = false := rfl
example : article3087LegalPersonCannotInvokeRepresentationRestriction true true false =
    true := rfl
example : article3087LegalPersonCannotInvokeRepresentationRestriction true false false =
    false := rfl

example : article3088MarriageLaws "first" "second" "solemnization" =
    ⟨"first", "second", "solemnization"⟩ := rfl
example : article3088CourtAuthorizationRequired false true = true := rfl
example : article3088CourtAuthorizationRequired false false = false := rfl

example : article3089MarriageEffectsLaw (.commonDomicile "domicile") "solemnization" =
    "domicile" := rfl
example : article3089MarriageEffectsLaw
    (.differentStates ⟨some "current", some "prior"⟩) "solemnization" = "current" := rfl
example : article3089MarriageEffectsLaw
    (.differentStates ⟨none, some "prior"⟩) "solemnization" = "prior" := rfl
example : article3089MarriageEffectsLaw
    (.differentStates ⟨none, none⟩) "solemnization" = "solemnization" := rfl
example : article3090SeparationLaw (.differentStates ⟨none, none⟩) "forum" = "forum" := rfl

example : article3090_1CivilUnionValidityLaw "solemnization" = "solemnization" := rfl
example : article3090_1CivilUnionEffectsLaw true "mandatory effects" "solemnization" =
    "mandatory effects" := rfl
example : article3090_1CivilUnionEffectsLaw false "mandatory effects" "solemnization" =
    "solemnization" := rfl
example : Article3090_2DissolutionBasis.dissolutionAndEffectsLaw (.domicile "domicile") =
    "domicile" := rfl
example : Article3090_2DissolutionBasis.dissolutionAndEffectsLaw
    (.solemnization "solemnization") = "solemnization" := rfl
example : article3090_3CivilUnionLaw ⟨none, none⟩ (.applicableDissolutionForum "forum") =
    "forum" := rfl
example : article3090_3CivilUnionLaw ⟨some "current", none⟩
    (.applicableSolemnizationPlace "solemnization") = "current" := rfl

example : article3090_4ParentalUnionEffectsLaw (.differentStates ⟨none, some "prior"⟩)
    "birthplace" = "prior" := rfl
example : article3090_4ParentalUnionEffectsLaw (.differentStates ⟨none, none⟩)
    "birthplace" = "birthplace" := rfl

end QuebecLaw.PrivateInternationalLaw
