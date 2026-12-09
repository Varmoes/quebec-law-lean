import QuebecLaw.PayEquity.ScopePlansAndEmployeeParticipation

namespace QuebecLaw.PayEquity

example : section1RedressObjectiveApplies true true = true := rfl
example : section1WithinEnterpriseComparisonRule false = false := rfl
example : section2ActPrevailsOverInstrument .collectiveAgreementDecree = true := rfl
example : section3StateActorBound .stateMandatary = true := rfl
example : section3PublicServiceEnterpriseIncludes false true true = false := rfl
example : section3ParapublicEnterpriseIncludes true false = false := rfl
example : section4FirstApplicationYear 2026 [9, 11] = some 2027 := rfl
example : section4FirstApplicationYear 2026 [9, 10] = none := rfl
example : section4ImplementationReportRequired true true = true := rfl
example : section5SingleEnterpriseAndFederationEmployer true true false = false := rfl
example : section5EmployeeAndAssociationNotificationComplies true true false = false := rfl
example : section6AverageEmployeeCount [8, 11] = some (19, 2) := rfl
example : section6AverageEmployeeCount [] = none := rfl
example : section7ObligationsContinue true true = true := rfl
example : section8Employee true true true (some .seniorManagement) = false := rfl
example : section8Employee true true true none = true := rfl
example : section9IndependentOperatorDeemedEmployee
    ⟨true, true, true, false, false, true, true, false, false⟩ = true := rfl
example : section9IndependentOperatorOutsideAct
    ⟨true, true, true, false, false, true, true, true, false⟩ = true := rfl
example : section10EnterpriseWidePlanRequired [99, 101] = true := rfl
example : section10SeparateEstablishmentPlanAuthorizationAvailable true true = false := rfl
example : section11AgreedSeparatePlansPermitted true false = false := rfl
example : section11ParapublicPlanCountsComply 1 2 true true = true := rfl
example : section11ParapublicPlanCountsComply 1 3 true true = false := rfl
example : section12CommonProcedurePermitted 2 false = false := rfl
example : section12_1RecognitionPermitted true false = false := rfl
example : section12_1AdjustmentPaymentDate 20270101 (some 20260101) = 20260101 := rfl
example : section12_1PrescriptionPeriod true 365 60 = 425 := rfl
example : section13ExternalComparatorsPermitted true true false true false 1 = false := rfl
example : section13ExternalComparatorsPermitted true true false true false 2 = true := rfl
example : section14InformationDistributionComplies true false true = true := rfl
example : section14_1PlanPreparationRecordsMustBeKept false = true := rfl
example : section14_1CompletionRecordsAndPostingContentsMustBeKept true true = true := rfl
example : section15PlanConductProhibited true true false false false true = true := rfl
example : section16EmployeeParticipationComplies true false = false := rfl
example : section17CommitteeCompositionComplies 6 4 2 true = true := rfl
example : section17CommitteeCompositionComplies 6 3 2 true = false := rfl
example : section18AlternativeParticipationPermitted true true 3 1 = false := rfl
example : section19UnrepresentedEmployeesDesignateRepresentatives true = true := rfl
example : section19_1ClassRepresentationExtended true true true true true = false := rfl
example : section20ConstituencyDesignationComplies 51 100 2 4 = false := rfl
example : section20ConstituencyDesignationComplies 51 100 3 4 = true := rfl
example : section20ConstituencyDesignationComplies 50 100 1 4 = true := rfl
example : section20_1CertifiedAssociationTreatment true true
    .inuitAndNaskapiHealthAndSocialServicesSection432Body = true := rfl

end QuebecLaw.PayEquity
