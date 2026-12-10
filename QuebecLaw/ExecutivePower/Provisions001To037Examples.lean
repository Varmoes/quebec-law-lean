import QuebecLaw.ExecutivePower.Provisions001To037

namespace QuebecLaw.ExecutivePower.Provisions001To037

private def verified : Applicability := ⟨True⟩

example : listedExecutiveAppointment verified True True True 41 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ listedExecutiveAppointment verified True True True 34 :=
  fun h => (by decide : ¬ 34 ∈ listedOfficeParagraphs) h.2.2.2.2

example : executiveAnnualIndemnity verified True true 100 105 :=
  ⟨trivial, trivial, by decide⟩

example : executiveAnnualIndemnity verified True false 100 75 :=
  ⟨trivial, trivial, by decide⟩

example : executiveOrderInForce verified True 7 7 := ⟨trivial, trivial, by decide⟩

example : formerPremierExtensionCalculation verified 4 10 365 (12 * 365) :=
  ⟨trivial, by decide, by decide, by decide⟩

example : formerPremierExtensionCalculation verified 2 100 365 (6 * 365 + 3 * 100) :=
  ⟨trivial, by decide, by decide, by decide⟩

example : administrativeSupportStart verified 90 (some 40) 40 := ⟨trivial, by decide⟩

example : ¬ formerPremierSupportUseAllowed verified True False False True :=
  fun h => h.2.2.2.2 trivial

example : ¬ noticeRegulationProcedure verified True True 44 :=
  fun h => (by decide : ¬ 45 ≤ 44) h.2.2.2

example : orderNoticeRegulationInForce verified True True 30 none 30 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ advisoryOpinionPublicationAllowed verified False False :=
  fun h => h.2.elim id id

example : ¬ publicHealthAgreementAuthority ⟨False⟩ True True True True :=
  fun h => h.1

end QuebecLaw.ExecutivePower.Provisions001To037
