import QuebecLaw.HealthMinistry.Provisions001To042

namespace QuebecLaw.HealthMinistry.Provisions001To042

private def verifiedEdition : Applicability := ⟨True, True⟩

example : nationalPublicHealthDirectorQualifications verifiedEdition 5 True False :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr (by decide)⟩

example : ¬ nationalPublicHealthDirectorQualifications verifiedEdition 4 True False := by
  intro h
  rcases h.2.2 with certified | experienced
  · exact certified
  · exact (by decide : ¬ 5 ≤ 4) experienced

example : ¬ ordinaryDepartmentalSignatureAuthority verifiedEdition False False True False := by
  intro h
  rcases h.2 with minister | deputy | officer
  · exact minister
  · exact deputy
  · exact officer.2

example : certifiedDepartmentRecordAuthenticity verifiedEdition True False False True :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr (Or.inr trivial)⟩

example : ¬ privateMedicalProgramCommencementPrerequisite verifiedEdition True False :=
  fun h => h.2.2

example : healthAccountsTablingGate verifiedEdition 216 199 201 True False :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr ⟨id, by decide, by decide⟩⟩

example : ¬ healthAccountsTablingGate verifiedEdition 217 199 201 True False := by
  intro h
  rcases h.2.2 with sitting | resumed
  · exact sitting.1
  · exact (by decide : ¬ 217 ≤ 201 + 15) resumed.2.2

end QuebecLaw.HealthMinistry.Provisions001To042
