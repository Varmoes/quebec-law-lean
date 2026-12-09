import QuebecLaw.Successions.Renunciation

namespace QuebecLaw.Successions

example : article646RenunciationEstablished (.express .notarialActEnMinute) = true := rfl
example : article646RenunciationEstablished (.express .other) = false := rfl
example : article646RenunciationEstablished (.byOperationOfLaw true) = true := rfl
example : article647DeemedNeverSuccessor true = true := rfl
example : article648RenunciationConditionMet .englishConjunction false false = true := rfl
example : article648RenunciationConditionMet .englishConjunction true false = false := rfl
example : article648RenunciationConditionMet .frenchDisjunction true false = true := rfl
example : article649MayAcceptAfterRenunciation true true true .recordedJudicialDeclaration =
    true := rfl
example : article649MayAcceptAfterRenunciation true true false .notarialActEnMinute =
    false := rfl
example : article649ThirdPersonAcquiredRightPreserved true true = true := rfl
example : article650RenunciationDeemed true false true = true := rfl
example : article650RenunciationDeemed false true true = false := rfl
example : article651RenunciationDeemed .omittedPropertyFromInventory false = false := rfl
example : article651RenunciationDeemed .concealedProperty true = true := rfl

end QuebecLaw.Successions
