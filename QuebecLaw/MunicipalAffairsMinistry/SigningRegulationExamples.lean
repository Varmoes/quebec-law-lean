import QuebecLaw.MunicipalAffairsMinistry.SigningRegulation

namespace QuebecLaw.MunicipalAffairsMinistry.SigningRegulation

example : signingExpenditureDollars 11500 1500 = some 10000 := rfl
example : signingExpenditureDollars 100 120 = none := rfl

example : superiorSigningAuthority ⟨True⟩ True True False True 100000 :=
  ⟨trivial, trivial, trivial, Or.inr ⟨trivial, by decide⟩⟩

example : ¬ signatureBindsMinister ⟨False⟩ True := fun h => h.1

example : directSigningAuthority ⟨True⟩ True .s25 .construction 5000 := by
  refine ⟨trivial, trivial, ⟨⟨[.services, .supplies, .construction], some 5000⟩, ?_, ?_, ?_⟩⟩
  · exact List.Mem.head _
  · exact List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))
  · intro ceiling member
    simp at member
    subst ceiling
    exact Nat.le_refl _

example : replacesFormerSigningRegulation ⟨True⟩ 2 := ⟨trivial, rfl⟩

end QuebecLaw.MunicipalAffairsMinistry.SigningRegulation
