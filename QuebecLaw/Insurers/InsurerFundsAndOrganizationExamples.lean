import QuebecLaw.Insurers.InsurerFundsAndOrganization

namespace QuebecLaw.Insurers.InsurerFundsAndOrganization

example : registerChangeDeclarationCompliant True False 30 := fun _ => by decide

example : ¬ registerChangeDeclarationCompliant True False 31 :=
  fun compliant => (by decide : ¬ 31 ≤ 30) (compliant ⟨trivial, id⟩)

example : supervisoryEvidenceUseAllowed False True True False False False False False False :=
  Or.inr (Or.inl ⟨trivial, trivial⟩)

example : ¬ sroIncreaseOrderAvailable True 9 := fun available =>
  (by decide : ¬ 10 ≤ 9) available.2

example : reciprocalApplicableChapter 12 := Or.inr ⟨by decide, by decide⟩

example : ¬ businessCorporationsActAppliesToMutualCompany True False True True :=
  fun applies => applies.2.2 ⟨trivial, trivial⟩

example : ¬ mutualIncorporationAndRegulationLinked True False :=
  fun linked => linked.mp trivial

example : mutualCompanyApplicationPermitted True True True 200 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ mutualCompanyApplicationPermitted True True True 199 :=
  fun permitted => (by decide : ¬ 200 ≤ 199) permitted.2.2.2

end QuebecLaw.Insurers.InsurerFundsAndOrganization
