import QuebecLaw.DepositProtection.AuthorizationReviewAndRevocation

namespace QuebecLaw.DepositProtection.AuthorizationReviewAndRevocation

example : ¬ operationNoticeRequired True True True :=
  fun h => h.2 ⟨trivial, trivial⟩
example : ¬ operationNoticeMustBePublished True True := fun h => h.2 trivial
example : governingChapter .grant = 2 := rfl
example : governingChapter .suspend = 11 := rfl
example : ¬ revocationFinal True True := fun h => h.2 trivial
example : tribunalContestTimely True 30 := ⟨trivial, by decide⟩
example : authorityRevocationPublicationDue True True False := ⟨trivial, Or.inl trivial⟩
example : ¬ voluntaryRevocationMayBeGranted False False True False := by
  intro h
  rcases h with impossible | impossible | successor
  · exact impossible
  · exact impossible
  · exact successor.2
example : ¬ changeDeclarationRequired True True := fun h => h.2 trivial

end QuebecLaw.DepositProtection.AuthorizationReviewAndRevocation
