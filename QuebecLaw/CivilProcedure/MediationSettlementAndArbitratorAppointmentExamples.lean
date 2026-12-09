import QuebecLaw.CivilProcedure.MediationSettlementAndArbitratorAppointment

namespace QuebecLaw.CivilProcedure

example : article612PartiesMustAgreeToStayThroughEndOfMediation true false = false := rfl
example : article612PartiesMustAgreeToStayThroughEndOfMediation true true = true := rfl
example : article613SettlementTerminatesDispute true true = true := rfl
example : article613SettlementQualifiesAsTransaction true true false = false := rfl
example : article613MediatorEnsuredUnderstanding true = true := rfl
example : article614PartyMayDiscontinueMediation .withdraw = true := rfl
example : article614MediatorMayEndMediation false = false := rfl
example : article615MediatorEndOfProcessAccountingMet true false = false := rfl
example : article615CostAllocation false false = .equalShares := rfl
example : article615CostAllocation true false = .partiesDifferentAgreement := rfl
example : article615IncludedInSharedProcessCosts .otherExpenseIncurredByParty = false := rfl
example : article616FamilyMediatorCertificationRequired true true = true := rfl
example : article616MediatorMustInformPartiesOfInformationSession true = true := rfl
example : article617MediatorCountPermitted 2 false = false := rfl
example : article617AttendancePermitted (.singleParty true) = true := rfl
example : article617AttendancePermitted (.otherPerson true false true) = false := rfl
example : article617TechnologyPermitted true false true = false := rfl
example : Article617FamilyMediationReportFacts.requirementsMet ⟨true, true, true, false⟩ =
    false := rfl
example : article618MediatorMustInviteRemedy true = true := rfl
example : article618MediatorMustInviteThirdPersonAdvice true false = false := rfl
example : article618MediatorMayEndForPrejudice true = true := rfl
example : article619GovernmentDesignatesCertifiers true = true := rfl
example : article619GovernmentMayRegulate .publiclyPayableServicesFeesClaimsAndPayment =
    true := rfl
example : article619MinisterDeterminesByOrder .conditionsForServiceTechnology = true := rfl
example : article620ArbitrationDecisionRequirementsMet (.amiableCompositeur false)
    true true true = false := rfl
example : article620ArbitratorMustAttemptConciliation true false = false := rfl
example : article620MayContinueAfterFailedConciliation true true = true := rfl
example : article621ArbitratorImmunityApplies true false .ordinaryOrNone = true := rfl
example : article621ArbitratorImmunityApplies true true .ordinaryOrNone = false := rfl
example : article621ArbitratorImmunityApplies true false .intentional = false := rfl
example : article622CourtRouteBarApplies true true = false := rfl
example : article622ReferralApplicationTimely false 45 = true := rfl
example : article622ReferralApplicationTimely false 46 = false := rfl
example : article622ReferralApplicationTimely true 90 = true := rfl
example : article622ReferralApplicationTimely true 91 = false := rfl
example : article622CourtMustRefer true true true = false := rfl
example : article622ArbitrationMayProceedOrAwardWhilePending true = true := rfl
example : article622AgreementMayNotDerogate .documentNotificationRight = true := rfl
example : article623CourtMayGrantMeasure true false .provisionalMeasure = false := rfl
example : article624AppointmentProcedureMet (.panelOfThree true false) = false := rfl
example : article624AppointmentProcedureMet .individualByThirdPersonAskedByParties = true := rfl
example : article624AppointmentProcedureAppliesToReplacement true = true := rfl
example : article625CourtMayTakeNecessaryAppointmentMeasure true true = true := rfl
example : article625CourtMayAppointOnDefault true (.twoAppointeesCannotAgreeOnThird false) =
    false := rfl
example : article626RecusationGroundEstablished false true = true := rfl
example : article626ArbitratorMustDisclose true = true := rfl
example : Article627InitialRecusationFacts.requirementsMet ⟨true, true, 15, true, true⟩ =
    true := rfl
example : Article627InitialRecusationFacts.requirementsMet ⟨true, true, 10, true, false⟩ =
    false := rfl
example : article627ArbitratorsMustRuleWithoutDelay true true false = false := rfl
example : article627CourtApplicationTimely true 30 = true := rfl
example : article627CourtApplicationTimely true 31 = false := rfl
example : article627ArbitratorsMayProceedOrAwardWhileCourtApplicationPending true = true := rfl
example : article628PartyMayRequestRevocation false true = true := rfl
example : article629CourtMayRule true false .recusation = false := rfl
example : article630CourtDecisionAppealable .appointment = false := rfl

end QuebecLaw.CivilProcedure
