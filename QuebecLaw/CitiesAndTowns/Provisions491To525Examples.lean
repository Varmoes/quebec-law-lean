import QuebecLaw.CitiesAndTowns.Provisions491To525

open QuebecLaw.CitiesAndTowns.Provisions491To525

example : ¬ specialSittingRequiredMemberCountMet 8 3 ∧
    specialSittingRequiredMemberCountMet 8 4 := by
  unfold specialSittingRequiredMemberCountMet
  decide

example : ¬ ordinaryLackOfQuorumAdjournmentGate 29 True True := by
  unfold ordinaryLackOfQuorumAdjournmentGate
  decide

example : remoteFamilyParticipationMaximumWeeks 16 = 34 := rfl

example : ¬ remoteHealthParticipationGate 4 False := by
  unfold remoteHealthParticipationGate
  decide

example : specialNoticeServiceTimeAllowed 360 False True := by
  unfold specialNoticeServiceTimeAllowed
  decide

example : ¬ municipalBulletinComplies 7 False True True False := by
  unfold municipalBulletinComplies
  decide

example : ¬ publicImmovableAccessProhibitionGate 91 True True True := by
  unfold publicImmovableAccessProhibitionGate
  decide

example : ¬ councilPermitCancellationApplicationGate True False True True := by
  unfold councilPermitCancellationApplicationGate
  decide
