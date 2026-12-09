import QuebecLaw.Persons.DativeTutorshipAndAdministration

namespace QuebecLaw.Persons

example : Article200AppointmentInstrument.protectionMandate.allowed true = true := by decide
example : Article200AppointmentInstrument.other.allowed true = false := by decide
example : article201ExclusiveAppointmentRight true false = false := rfl
example : article201CourtChoosesBetweenAppointees true true true = true := rfl
example : article201CourtChoosesBetweenAppointees true true false = false := rfl
example : article202OfficeStatus .accepted false = .assumesOfficeOnAcceptance := rfl
example : article202OfficeStatus .noRefusalWithinThirtyDaysOfLearning false =
    .presumedAcceptance := rfl
example : article202OfficeStatus .accepted true = .contestedDesignation := rfl
example : article203ResponseNoticesComply true true false = false := rfl
example : article204PromptNoticeToReplacementDue true true = true := rfl
example : article204CanRetractRefusal true false false = true := rfl
example : article204CanRetractRefusal true false true = false := rfl
example : article204CanRetractRefusal true true false = false := rfl

example : article205CourtMayConferTutorship (some .appointTutorAdHoc) false true = true := rfl
example : article205CourtMayConferTutorship (some .contestedParentAppointment) false false =
    false := rfl
example : Article206Applicant.minor.mayApply = true := by decide
example : article206ProposedTutorQualifies true false = false := rfl
example : Article207Applicant.directorRecommendedAsTutor.mayApply
    (some .childLikelyInDangerIfReturnedToParents) = true := by decide
example : Article207Applicant.other.mayApply (some .minorOrphanWithoutTutor) = false := by decide
example : article208TutorsPropertyAdministration = .simpleAdministration := rfl

example : Article209ParentalAdministrationDuty.inventory.exceptionDoesNotExcuse 4000000 false =
    false := by decide
example : Article209ParentalAdministrationDuty.security.exceptionDoesNotExcuse 4000001 false =
    true := by decide
example : Article209ParentalAdministrationDuty.annualAccount.exceptionDoesNotExcuse 100 true =
    true := by decide
example : article210PropertyOutsideTutorsAdministration true true = true := rfl
example : article210ThirdPartyHasTutorToPropertyRightsAndDuties true false = false := rfl
example : article211TutorMayAcceptGift true false = false := rfl
example : article211TutorMayAcceptGift false false = true := rfl
example : Article212TutorAction.bringAppeal.allowed false = false := rfl

example : (Article213RelevantValue.amountInCents 4000000).requiredAuthority = .tutorshipCouncil :=
  by decide
example : (Article213RelevantValue.amountInCents 4000001).requiredAuthority =
    .courtSeekingCouncilAdvice := by decide
example : Article213RelevantValue.relevantValueNotEstablished.requiredAuthority =
    .valuationNeeded := rfl
example : Article213Action.significantLoan.necessityRequirementMet none = false := rfl
example : Article213Action.giveSecurity.necessityRequirementMet
    (some .safeguardPatrimonyValue) = true := rfl
example : Article213Action.necessityRequirementMet
    .definitivePartitionOfMinorUndividedImmovables none = true := rfl

end QuebecLaw.Persons
