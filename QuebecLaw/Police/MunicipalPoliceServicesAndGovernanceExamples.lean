import QuebecLaw.Police.MunicipalPoliceServicesAndGovernance

namespace QuebecLaw.Police.MunicipalPoliceServicesAndGovernance

example : section68PriorServiceMayCount true true true true = false := rfl
example : section69MunicipalForceHasJurisdiction .municipalBylawOffence true false = false := rfl
example : section69MunicipalForceHasJurisdiction .statutoryOffence true false = true := rfl
example : section70MunicipalServiceLevel 99999 = 1 := rfl
example : section70MunicipalServiceLevel 100000 = 2 := rfl
example : section70MunicipalServiceLevel 250000 = 3 := rfl
example : section70MunicipalServiceLevel 500000 = 4 := rfl
example : section70MunicipalServiceLevel 1000000 = 5 := rfl
example : section70SureteSuppliesHigherLevel 2 3 true = false := rfl
example : section70SharingAgreementPermitted .jointEquipmentPremisesOrSpace 11 true true =
    false := rfl
example : section71MetropolitanMunicipalLevel 15000 = 2 := rfl
example : section71MetropolitanProvider true false = .sureteDuQuebec := rfl
example : section72NonMetropolitanProvider 50000 true false = .sureteDuQuebec := rfl
example : section72NonMetropolitanProvider 50000 true true = .municipalForce := rfl
example : section72ServiceLevelExemptionApplies .naskapiVillage false false = true := rfl
example : section72_1MinisterMayDetermineProcedure true true = true := rfl
example : section73ChangeAuthorized .abolition true false true true = false := rfl
example : section73ChangeAuthorized .reduction true false true true = true := rfl
example : section73_1WrittenCommentTimely 16 = false := rfl
example : section73_1ConsultationComplies ⟨true, 2, true, 29, true, true, true, true⟩ = false :=
  rfl
example : section73_2ChangeEffectiveDate 20260601 (some (20260501, 20260401)) = 20260401 := rfl
example : section73_2CommitteeCompositionComplies true true 2 2 true false = false := rfl
example : section74AgreementRenews (some 8) = true := rfl
example : section74AgreementRenews (some 9) = false := rfl
example : section74OfficerIntegrationComplies true false true = false := rfl
example : section75EquivalentPowers .secretary = .clerkOrClerkTreasurer := rfl
example : section76SureteAgreementComplies
    ⟨true, true, true, true, true, true, true, 9, true, true, true, true⟩ = false := rfl
example : section77ServiceChargeComplies true false = false := rfl
example : section78CommitteeCompositionComplies 7 2 true true true true = true := rfl
example : section78CommitteeCompositionComplies 8 2 true true true true = false := rfl
example : section78MeetingFrequencyComplies true 3 = false := rfl
example : section79SureteMustProvideUnavailableRequiredService true = true := rfl
example : section80InterimScheduleCServicesRequired false true = false := rfl
example : section81MinisterMayDirectSureteSubstitution true false = false := rfl
example : section81_1OrganizationPlanUpdateRequired false true = true := rfl
example : section82MunicipalityPaysSection77Amount true = true := rfl
example : section83DirectorAppointmentComplies 4 false = false := rfl
example : section83NonrenewalNoticeComplies true 5 = false := rfl
example : section84OathsComply true true false true = false := rfl
example : section85RegisterComplies true = true := rfl
example : section86BylawTransmissionComplies true 15 = true := rfl
example : section87CouncilDecisionRequirementsMet true true true 5 10 = false := rfl
example : section87TextDoesNotBarDismissalOrPayReduction .french false true true 6 = true := rfl
example : section87TextDoesNotBarDismissalOrPayReduction .english false true true 6 = false := rfl
example : section88ImmediateUnpaidSuspension true = true := rfl
example : section88TextSpecifiesEffectOnEvent .french (.judgmentOnContestation false) = false :=
  rfl
example : section88TextSpecifiesEffectOnEvent .english (.judgmentOnContestation false) = true :=
  rfl
example : section89PanelComplies 3 = true := rfl
example : section89ContestFilingComplies .french true true 30 10 9 = true := rfl
example : section89ContestFilingComplies .english true true 30 10 9 = false := rfl
example : section89SalaryAndBenefitsRestorationMayBeOrdered true false = false := rfl
example : section89_1SpecializedForceHasJurisdiction false true true = false := rfl
example : section89_2IsSpecializedPoliceForce .antiCorruptionActPoliceForceUnder8_4 = true := rfl

end QuebecLaw.Police.MunicipalPoliceServicesAndGovernance
