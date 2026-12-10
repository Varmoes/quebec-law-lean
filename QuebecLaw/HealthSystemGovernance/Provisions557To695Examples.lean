import QuebecLaw.HealthSystemGovernance.Provisions557To695

namespace QuebecLaw.HealthSystemGovernance.Provisions557To695

private def verifiedEdition : Applicability := ⟨True, True⟩

example : ordinaryFosterFamilyCapacity verifiedEdition 2 9 True True True True :=
  ⟨⟨trivial, trivial⟩, Or.inr rfl, by decide, trivial, trivial, trivial, trivial⟩

example : ¬ seniorsResidenceAuthorizationRequired verifiedEdition 1 True True True True :=
  fun h => (by decide : ¬ (2 ≤ 1)) h.2.2.2.2.2

example : conditionReviewTribunalDeadline verifiedEdition 100 160 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide, by decide⟩

example : ¬ conditionReviewTribunalDeadline verifiedEdition 100 161 True True :=
  fun h => (by decide : ¬ (161 ≤ 100 + 60)) h.2.2.2.2

example : ¬ specializedCentreTerritorialAdvisoryAgreementDuty verifiedEdition False True True :=
  fun h => h.2.1

example : ¬ seniorsResidenceTerritorialAdvisoryAgreementDuty verifiedEdition False True True :=
  fun h => h.2.1

example : ¬ communityOrganizationTerritorialAdvisoryAgreementDuty verifiedEdition False True True :=
  fun h => h.2.1

example : provisionalAdministrationMaxPeriod verifiedEdition 180 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : premisesAuthorizationEndEarliest verifiedEdition 175 200 [175, 192] :=
  ⟨⟨trivial, trivial⟩, by decide⟩

end QuebecLaw.HealthSystemGovernance.Provisions557To695
