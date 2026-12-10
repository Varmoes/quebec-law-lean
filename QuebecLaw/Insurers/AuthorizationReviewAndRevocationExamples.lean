import QuebecLaw.Insurers.AuthorizationReviewAndRevocation

namespace QuebecLaw.Insurers.AuthorizationReviewAndRevocation

example : operationDeemedInsignificant True 5 100 := ⟨trivial, by decide, by decide⟩
example : ¬ operationDeemedInsignificant True 6 100 :=
  fun h => (by decide : ¬ 100 * 6 ≤ 5 * 100) h.2.2
example : ¬ operationNoticePublished True True := fun h => h.2 trivial
example : governingChapter .suspend = 10 := rfl
example : revocationFull .byLaw true = true := rfl
example : ¬ revocationFinal True True := fun h => h.2 trivial
example : coveredNewContractActivityAllowed True True := Or.inr trivial
example : tribunalChallengeTimely True 30 := ⟨trivial, by decide⟩
example : ¬ voluntaryRevocationGrantPermitted True True True True True :=
  fun h => h.2 trivial
example : ¬ registerInformationProvesContents True False := And.right

end QuebecLaw.Insurers.AuthorizationReviewAndRevocation
