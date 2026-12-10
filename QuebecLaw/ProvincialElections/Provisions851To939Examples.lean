import QuebecLaw.ProvincialElections.Provisions851To939

namespace QuebecLaw.ProvincialElections.Provisions851To939

private def verified : Applicability := ⟨True⟩

example : enumerationAccessOrDutyFine verified True .first 500 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ enumerationAccessOrDutyFine verified True .qualifyingRepeat 2000 :=
  fun h => (by decide : ¬ 3000 ≤ 2000) h.2.2.1

example : unauthorizedRegisterAccessFine verified True false 30000 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : contraventionOf4902Or4903Fine verified True true .qualifyingRepeat 20000 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ intentionalDeceptionGate verified True True True :=
  fun h => h.2.2.2 trivial

example : lateFilingOrPaymentFine verified True 3 150 :=
  ⟨trivial, trivial, by decide⟩

example : doubleContributionFine verified True True 240 480 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : electoralProceedingPrescribed verified True false 7 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ electoralProceedingPrescribed verified True true 7 :=
  fun h => (by decide : ¬ 10 ≤ 7) h.2.2

example : ¬ judicialReviewRestriction verified True True True True :=
  fun h => h.2.2.2.2 trivial

example : ¬ formerElectionAuthorizationContinues ⟨False⟩ True True True :=
  fun h => h.1

end QuebecLaw.ProvincialElections.Provisions851To939
