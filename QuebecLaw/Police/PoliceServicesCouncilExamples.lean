import QuebecLaw.Police.PoliceServicesCouncil

namespace QuebecLaw.Police.PoliceServicesCouncil

example : (seatAllocation.map Prod.snd).foldl (· + ·) 0 = 21 := rfl
example : ¬ councilSeatMayVote .ministryPersonnel := fun hasVote => hasVote rfl
example : chairRotates .federationQuebecoiseMunicipalites .unionMunicipalitesQuebec :=
  Or.inl ⟨rfl, rfl⟩
example : memberRemainsAtEndOfTerm True False False := ⟨trivial, id, id⟩
example : vacancyFromAbsences 3 := by unfold vacancyFromAbsences; decide
example : quorumAtPointInMeeting 21 11 True := ⟨by decide, by decide, trivial⟩
example : ¬ quorumAtPointInMeeting 21 10 True :=
  fun quorum => (by decide : ¬ 21 < 2 * 10) quorum.2.1
example : ¬ quorumAtPointInMeeting 21 21 False := fun quorum => quorum.2.2
example : majorityOfVotingMembersPresent 18 10 := by unfold majorityOfVotingMembersPresent; decide
example : ¬ majorityOfVotingMembersPresent 18 9 := by unfold majorityOfVotingMembersPresent; decide

end QuebecLaw.Police.PoliceServicesCouncil
