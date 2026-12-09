import QuebecLaw.Persons.TutorshipAccountsAndReplacement

namespace QuebecLaw.Persons

example : article240InitialInventoryTimely 60 = true := rfl
example : article240InitialInventoryTimely 61 = false := rfl
example : article241InventoryExempt true false = false := rfl
example : article242SecurityRequired 4000000 false = false := rfl
example : article242SecurityRequired 4000001 false = true := rfl
example : article242SecurityRequired 5000000 true = false := rfl
example : article242CuratorMayDetermineSecurity true false 5 = false := rfl
example : article242CuratorMayDetermineSecurity true false 6 = true := rfl
example : MinorTutorshipSecurityProofFacts.article243DutiesMet ⟨true, true, false⟩ = false := rfl
example : article244LegalPersonExempt true = true := rfl
example : article245MayReleaseSecurity .formerMinorNowAdult true = true := rfl
example : article246AnnualAccountRecipients true true =
    [.council, .publicCurator, .minorOrFormerPupil, .tutorToPerson] := rfl
example : article247FinalAccountRecipients (.tutorReplaced true) =
    some [.replacementTutor, .minorOrFormerPupil] := rfl
example : article247FinalAccountRecipients .other = none := rfl
example : article248AgreementNull true true false = true := rfl
example : article249OversightWithinScope (.audit false) = false := rfl
example : article250DativeTutorMaySeekRelief true true true true = false := rfl
example : article251ReplacementApplication (.councilMember false) true = .noRouteEstablished := rfl
example : article251ReplacementApplication (.councilMember true) true = .mustApply := rfl
example : article251ReplacementApplication .interestedPerson true = .mayApply := rfl
example : article252InterestedPersonMayApply true true false = false := rfl
example : article253TutorContinuesDuringProceeding true true = false := rfl
example : article254ReplacementJudgmentRequirementsMet true false = false := rfl
example : article255TutorshipEnds .tutorReplaced = false := rfl
example : article255TutorOfficeEnds .tutorReplaced = true := rfl
example : article255TutorshipEnds .minorObtainedFullEmancipation = true := rfl

end QuebecLaw.Persons
