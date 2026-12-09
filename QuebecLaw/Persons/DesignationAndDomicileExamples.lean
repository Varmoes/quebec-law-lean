import QuebecLaw.Persons.DesignationAndDomicile

namespace QuebecLaw.Persons

example : article70_1Identifier .female (some .nonBinary) = .nonBinary := rfl
example : article70_1Identifier .female none = .female := rfl
example : DesignationChangeEligibility.article71RequirementsMet
    ⟨true, true, true, false, false, true⟩ = true := rfl
example : article71MedicalTreatmentOrSurgeryMayBeRequired = false := rfl
example : article71_1ApplicantEligible 13 .minorAlone = false := rfl
example : article71_1ApplicantEligible 14 .minorAlone = true := rfl
example : article71_1ApplicantEligible 14 (.tutor false) = false := rfl
example : article71_1OtherTutorBarrier 13 .objects false = true := rfl
example : article71_1OtherTutorBarrier 13 .objects true = false := rfl
example : article72FilingRequirementsMet true false = false := rfl
example : article73NameChangePublicationRequirementsApply = false := rfl
example : article73_1MayApplyToCourtFirst 13 true true false = true := rfl
example : article74DecisionMayBeReviewed .changeOfDesignation true = true := rfl
example : article75DomicileFromPrincipalEstablishment "Québec" = "Québec" := rfl
example : article76DomicileChanges true false = false := rfl
example : article77ResidenceRelevantToDomicile (some "Québec") = some "Québec" := rfl
example : article78DeemedDomicile true none (some "Québec") (some "Laval") = some "Québec" := rfl
example : article79RetainsDomicile true true = false := rfl
example : article80UnemancipatedMinorDomicile
    (.parentsBothTutorsWithSeparateDomiciles (some "Laval") (some "Québec")) = some "Québec" := rfl
example : article81AdultUnderTutorshipDomicile
    (AdultTutorshipDomicileFacts.fatherAndMotherBothTutorsWithSeparateDomiciles (Place := String) none) = none := rfl
example : article82SeparateDomicilesPermitted true = true := rfl
example : article83WrittenElectionEstablished true false = false := rfl

end QuebecLaw.Persons
