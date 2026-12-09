import QuebecLaw.CivilProcedure.ConductAndCommonRules

namespace QuebecLaw.CivilProcedure

example : article17MayAffectPartyRights true false true = true := rfl
example : article17MayAffectPartyRights true false false = false := rfl
example : article17CourtMustUpholdAdversarialPrinciple .executionOfJudgment true = true := rfl
example : article17MayRelyOnGround false = false := rfl
example : article18PartyStepCompliant .pleadingIncludingFormOfDefence false = false := rfl
example : article18JudicialManagementCompliant true false = false := rfl
example : article19PartyControlWithinRules true false = false := rfl
example : article19LitigationConductCompliant true false true = false := rfl
example : Article19ResolutionRoute.agreedJudicialConciliation ∈ article19RoutesAvailableDuringProceedings :=
  by decide
example : article20CooperationCompliant true false = false := rfl
example : article20TimelyDisclosureCompliant true true false = false := rfl
example : article21CalledWitnessComplied true true false = false := rfl
example : article21WitnessInformationCompliant ⟨true, true, true, false, false⟩ = false := rfl
example : article22ExpertMissionCompliant .singleParty false true false true true true = false := rfl
example : article23SelfRepresentationAvailable true true = true := rfl
example : Article24OathUndertaking.tellTruth ∈ article24OathUndertakings := by decide
example : article24OathRequired false true = true := rfl
example : article24ValidRecipient .unauthorizedPerson = false := rfl
example : Article25CodePurpose.facilitateDisputeResolution ∈ article25Purposes := by decide
example : article25FailureDoesNotBarDecision true true = false := rfl
example : article25FailureDoesNotBarDecision false true = true := rfl
example : article25AlternativeProcedurePermitted true false = false := rfl
example : article26PreferTechnology true true false true = false := rfl
example : article26CourtMayUseTechnology true = true := rfl
example : article26CourtMayOrderTechnology true false = false := rfl
example : article26CourtMayRequireInPerson .conference true true = true := rfl
example : article27MeasureAuthorized false .governmentDeclaredEmergency (.suspendOrExtend .prescription true) =
    false := rfl
example : article27MeasureAuthorized true .practicalImpossibilityOfUsingMeansOfCommunication
    (.authorizeAnotherMeans true) = true := rfl
example : article27JointDecisionEffectiveImmediately true = true := rfl
example : article27GazetteDutyDischarged true false = false := rfl

end QuebecLaw.CivilProcedure
