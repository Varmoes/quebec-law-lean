import QuebecLaw.Persons.AdultAssistantRecognition

namespace QuebecLaw.Persons

example : article297_19FilingRequirementsMet true true (.throughAdvocateOrNotary false) =
    false := rfl
example : article297_20RequiredAccompanimentProvided true = true := rfl
example : AdultAssistantMeetingFacts.article297_21RequirementsMet ⟨false, true, true, true⟩ =
    false := rfl
example : article297_22VerificationPerformed true = true := rfl
example : article297_23NotificationRequirementsMet 1 true false = false := rfl
example : article297_23NotificationRequirementsMet 0 false true = true := rfl
example : AdultAssistantProfessionalMinutesFacts.article297_24MeetsRequirements
    ⟨true, true, true, false⟩ = false := rfl
example : article297_24ProfessionalConclusionsBindPublicCurator = false := rfl
example : AdultAssistantRecognitionFacts.article297_25Outcome
    ⟨false, false, false, true, false⟩ = .statutoryExceptionToRecognition := rfl
example : AdultAssistantRecognitionFacts.article297_25Outcome
    ⟨false, false, false, false, true⟩ = .refusalDiscretionary := rfl
example : AdultAssistantRecognitionFacts.article297_25Outcome
    ⟨false, false, false, false, false⟩ = .recognitionRequired := rfl
example : article297_25AdultMaySeekReview true 30 = true := rfl
example : article297_25AdultMaySeekReview true 31 = false := rfl
example : article297_26RecognitionEnds .threeYearsExpired false = true := rfl
example : article297_26RecognitionEnds .assistantCeasedActing false = false := rfl
example : article297_26DeleteEntryAndInformAdultAndAssistant
    .temporaryRepresentativeDesignatedForAssistant true = true := rfl
example : article297_27NoticeRequired true = true := rfl
example : article297_27AdultMaySeekReview true 31 = false := rfl

end QuebecLaw.Persons
