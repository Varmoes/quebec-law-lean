import QuebecLaw.MunicipalTerritory.Schedules

namespace QuebecLaw.MunicipalTerritory.Schedules

example : wardenCandidacyBar False True := .inr trivial
example : ¬ electionOfficerProtectedAgainstPenalty True True False := fun h => h.2.2
example : pollingSubdivisionSizeCompliant .french 500 False := by unfold pollingSubdivisionSizeCompliant; decide
example : ¬ pollingSubdivisionSizeCompliant .french 501 True := by unfold pollingSubdivisionSizeCompliant; decide
example : pollingSubdivisionSizeCompliant .english 501 True := .inr trivial
example : revisionPlaceNoticeTimely 22 := by unfold revisionPlaceNoticeTimely; decide
example : ¬ localReturningOfficerNoticeTimely 43 := by unfold localReturningOfficerNoticeTimely; decide
example : advancePollListTransmissionsTimely 4 3 := ⟨by decide, by decide⟩
example : pollingReturningOfficer true = .regionalCountyMunicipality := rfl
example : localReturningOfficerStatementMedium false = .paper := rfl
example : ¬ mustUseBallotBoxStatements True True True False := fun h => h.2.2.2
example : section249FirstParagraphDisapplied True := trivial
example : ¬ unorganizedTerritoryMailVotingAvailable True True True False True := fun h => h.2.2.2.1
example : simultaneousElectionSharedAdministration True True True := ⟨trivial, trivial, trivial⟩
example : originalPredecessorVersionDate = 19890301 := rfl
example : updatedPredecessorVersionDate = 19970301 := rfl
example : originalPredecessorSectionRepealed 235 True := ⟨trivial, by decide⟩
example : ¬ originalPredecessorSectionRepealed 264 True := fun h => h.2 (by decide)
example : updatedPredecessorSection235Repealed True := trivial

end QuebecLaw.MunicipalTerritory.Schedules
