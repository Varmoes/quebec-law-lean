import QuebecLaw.PublicProtector.AppointmentsAndIntervention

namespace QuebecLaw.PublicProtector

example : section1AppointmentValid true true 83 125 = false := rfl
example : section1AppointmentValid true true 84 125 = true := rfl
example : section2TermYears = 5 := rfl
example : section2HoldsOfficeAfterExpiry false = true := rfl
example : section3ResignationComplies true = true := rfl
example : section3DismissalPermitted false 100 125 = false := rfl
example : section4DeputyAppointmentsComply true true
    [.healthAndSocialServicesOmbudsmanFunctions, .publicProtectorActFunctions,
      .publicIntegrityDisclosureAndReprisalFunctions] = true := rfl
example : section4DeputySalaryComplies true 100000 99999 = false := rfl
example : section4DeputyTermComplies 6 = false := rfl
example : section4DeputyEarlyDismissalPermitted true false = false := rfl
example : section5OathComplies .publicProtector true true false true = false := rfl
example : section5OathComplies .deputy true true false true = true := rfl
example : section6ExclusiveServiceComplies .deputy true true true false = false := rfl
example : section7TemporaryReplacement true false = some .governmentTemporaryAppointee := rfl
example : section7PermanentReplacementTimely .cessationWhileAssemblyInSession true 31 = false :=
  rfl
example : section8PensionTierQuarters 4 none = 0 := rfl
example : section8PensionTierQuarters 8 (some 2) = 2 := rfl
example : section8PensionTierQuarters 15 none = 3 := rfl
example : section8DisabilityEstablished .deputy true true false = false := rfl
example : section8AnnualPension 80000 2 = ⟨160000, 4⟩ := rfl
example : section8ReducedAnnualPension ⟨40000, 1⟩ 12 60 = some ⟨1920000, 60⟩ := rfl
example : section8SurvivorPension .civilUnion true true ⟨40000, 1⟩ = some ⟨40000, 2⟩ := rfl
example : section8SurvivorPension .married false true ⟨40000, 1⟩ = none := rfl
example : section8PensionAlienableOrSeizable = false := rfl
example : section9Section8DisplacedAndServiceCountsForJudicialPension true = true := rfl
example : section10PensionSuspended true true true = true := rfl
example : section10_1SpousalPensionRegulationPermitted .establishOrAssessAccruedBenefits false =
    false := rfl
example : section11StaffDismissalPermitted true false = false := rfl
example : section11StaffTermsComply true true false = false := rfl
example : section11StaffOathComplies true true true = true := rfl
example : section12DelegationPermitted .section27_3 true true = false := rfl
example : section12DelegationPermitted .other true true = true := rfl
example : section13InterventionRequired .requestOnAnothersBehalf true true true false = true :=
  rfl
example : section13InterventionRequired .ownInitiative true true true true = false := rfl
example : section13AssignedAdditionalFunctionMustBeExercised .disclosureReprisalsAct true =
    true := rfl

end QuebecLaw.PublicProtector
