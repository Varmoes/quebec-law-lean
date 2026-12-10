import QuebecLaw.Cooperatives.AgriculturalConsumerAndHousing

namespace QuebecLaw.Cooperatives.AgriculturalConsumerAndHousing

example : associateDirectorSeats 1 6 9 = some 1 := rfl
example : associateDirectorSeats 1 7 11 = some 2 := rfl
example : associateDirectorSeats 3 4 8 = some 2 := rfl
example : associateVotingShare 4 10 = some (1 / 4) := by decide
example : ¬ belowMemberBusinessThreshold 20 100 := fun h => (by decide : ¬ 5 * 20 < 100) h.2
example : memberIncludesAssociate (.wholeSection 139) = false := rfl
example : ¬ consumerBoardMayDelegateAdmissions True True := fun h => h.2 trivial
example : previouslyRenewedLeaseTerminationDate 8 12 = 8 := rfl
example : ¬ cohabitantVotingAuthorizationPermitted False True True False := fun h => h.2.2.2

end QuebecLaw.Cooperatives.AgriculturalConsumerAndHousing
