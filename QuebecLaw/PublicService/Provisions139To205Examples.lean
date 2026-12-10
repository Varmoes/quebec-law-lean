import QuebecLaw.PublicService.Provisions139To205

namespace QuebecLaw.PublicService.Provisions139To205

example : labourTribunalPublicServiceInquirySubject True True False :=
  Or.inl ⟨True.intro, True.intro⟩

example : ¬ unrepresentedPublicServantRecourseTimely 31 True True True True True :=
  fun facts => (by decide : ¬ (31 ≤ 30)) facts.1

example : publicServiceRegulationCommencementDay 100 none = 115 := rfl

example : publicServiceRegulationCommencementDay 100 (some 123) = 123 := rfl

example : publicServiceSelectionFraudOffence False True True :=
  ⟨Or.inr True.intro, True.intro⟩

example : ¬ publicServicePartisanWorkIntimidationFineInRange 7001 :=
  fun facts => (by decide : ¬ (7001 ≤ 7000)) facts.2

end QuebecLaw.PublicService.Provisions139To205
