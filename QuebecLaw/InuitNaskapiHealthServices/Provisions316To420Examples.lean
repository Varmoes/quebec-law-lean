import QuebecLaw.InuitNaskapiHealthServices.Provisions316To420

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions316To420

private def verifiedEdition : Applicability := ⟨True, True⟩

example : smallFacilityInpatientsCommitteeException verifiedEdition 9 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : ¬ smallFacilityInpatientsCommitteeException verifiedEdition 10 True :=
  fun h => (by decide : ¬ (10 < 10)) h.2.2

example : professionalCouncilEstablishmentThreshold verifiedEdition 5 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : ¬ midwivesCouncilEstablishmentThreshold verifiedEdition 4 True :=
  fun h => (by decide : ¬ (5 ≤ 4)) h.2.2

example : writtenAppointmentDecisionDeadline verifiedEdition 10 100 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, by decide⟩

example : ¬ practicePrivilegePrerequisite verifiedEdition True True False :=
  fun h => h.2.2.2

example : ¬ emergencySuspensionActorGate verifiedEdition 21 True True False :=
  fun h => (by decide : ¬ (21 ≤ 20)) h.2.2.2

example : emergencyMidwifeSuspensionCap verifiedEdition 10 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : missingInstitutionContractAuthorizationNull verifiedEdition True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial⟩

end QuebecLaw.InuitNaskapiHealthServices.Provisions316To420
