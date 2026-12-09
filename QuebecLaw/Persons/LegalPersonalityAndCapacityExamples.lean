import QuebecLaw.Persons.LegalPersonalityAndCapacity

namespace QuebecLaw.Persons

example : article298HasJuridicalPersonality .privateInterest = true := rfl
example : article299ConstitutionFormProvidedByLaw false true = true := rfl
example : article299ExistsFrom
    (.publicInterestOrConstitutedDirectlyOrByOperationOfLaw 20 (some 25)) = 25 := rfl
example : article299ExistsFrom
    (.publicInterestOrConstitutedDirectlyOrByOperationOfLaw 20 none) = 20 := rfl
example : article299ExistsFrom (.otherLegalPerson 30) = 30 := rfl
example : article300PrimaryLaw .publicInterest = .specialConstitutingAndApplicableActs := rfl
example : article300PrimaryLaw .privateInterest = .actsApplicableToParticularType := rfl
example : article300CodeSupplementsOtherActs .publicInterest true = true := rfl
example : article301FullEnjoymentOfCivilRights .privateInterest = true := rfl
example : article302HasPatrimony .publicInterest = true := rfl
example : article302PatrimonyUsePermitted .appropriationToPurpose false = false := rfl
example : article302ExtrapatrimonialRightOrObligationRecognized true = true := rfl
example : article303CapacityToExerciseRight false false = true := rfl
example : article303CapacityToExerciseRight true false = false := rfl
example : article303CapacityToExerciseRight false true = false := rfl
example : article304MayHoldOffice true .tutorMandataryOrTemporaryRepresentativeToPerson =
    false := rfl
example : article304MayHoldOffice true .tutorMandataryOrTemporaryRepresentativeToProperty =
    true := rfl
example : article304MayHoldOffice false .trustee = false := rfl
example : article305ConstitutionNameRequirementsMet true true true false = false := rfl
example : article305ConstitutionNameRequirementsMet true true false false = true := rfl
example : article305NameForExerciseAndPerformance "Example" = "Example" := rfl
example : article306AlternateNameDeclarationsMet true true true false = false := rfl
example : article306AlternateNameDeclarationsMet true true false false = true := rfl
example : article307Domicile "Québec" "Head office address" = ⟨"Québec", "Head office address"⟩ := rfl
example : article308ChangeAllowed .domicile false = false := rfl
example : article309DistinctFromMembers .privateInterest = true := rfl
example : article309ActBindsLegalPersonAlone false = true := rfl
example : article309ActBindsLegalPersonAlone true = false := rfl

end QuebecLaw.Persons
