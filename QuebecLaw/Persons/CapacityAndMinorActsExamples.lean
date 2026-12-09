import QuebecLaw.Persons.CapacityAndMinorActs

namespace QuebecLaw.Persons

example : article153OfFullAge 17 = false := rfl
example : article153OfFullAge 18 = true := rfl
example : article154RecognizedCapacityLimitGround .judgmentAuthorizingTemporaryRepresentation =
    true := rfl
example : article154RecognizedCapacityLimitGround .other = false := rfl
example : article155MinorMayExerciseRight false = false := rfl
example : article156DeemedAdultForAct 13 true = false := rfl
example : article156DeemedAdultForAct 14 true = true := rfl
example : article156DeemedAdultForAct 14 false = false := rfl
example : article157MinorMayContractAlone false true = false := rfl
example : article158TutorRepresentationRequired false = true := rfl
example : article158RepresentativeMayAlsoAct true = false := rfl
example : article159MinorMayInstituteAlone .status false = false := rfl
example : article159DefenceMatterEligible .status = true := rfl
example : article160MinorMayRaiseDefectAloneInDefence true = true := rfl
example : article161AbsolutelyNull true false true = false := rfl
example : article161AbsolutelyNull true false false = true := rfl
example : article162AnnulmentGroundOnMinorsApplication true true false = true := rfl
example : article163InjuryRequirementMet .tutorActMissingRequiredCouncilAuthorization false =
    false := rfl
example : article164NullityOrReductionActionBarred true = true := rfl
example : article164ExtracontractualReparationDue true = true := rfl
example : article165MereDeclarationOfMajorityBarsRemedy = false := rfl
example : article166MayConfirm true (.tutorOmittedFormalities false) = false := rfl
example : article166MayConfirm true (.tutorOmittedFormalities true) = true := rfl

end QuebecLaw.Persons
