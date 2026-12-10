import QuebecLaw.PenalProcedure.PenalAppealHearings

namespace QuebecLaw.PenalProcedure.PenalAppealHearings

example : briefRefusalReviewTimely 10 := Nat.le_refl _

example : ¬ memorandumPageLimitMet 11 False := by
  unfold memorandumPageLimitMet
  decide

example : authoritiesLeadTime .appellantOnMerits = .days 40 := rfl
example : authoritiesLeadTime .otherPartyOnMerits = .days 30 := rfl
example : authoritiesLeadTime (.application .judge true) = .asSoonAsPossible := rfl
example : applicationPaperCopies .court = 4 := rfl
example : applicationPaperCopies .clerk = 2 := rfl
example : applicationWorkingDayLeadTime .judge true = none := rfl
example : applicationWorkingDayLeadTime .judge false = some 5 := rfl
example : applicationStartTime .clerk = (9, 0) := rfl

example : ¬ courtReservationFilingTimely 6 := by
  unfold courtReservationFilingTimely
  decide

example : ¬ mayRequestExcusal True True := by
  unfold mayRequestExcusal
  decide

example : ¬ hearingRecordingMayBeProvided True True True True False := by
  unfold hearingRecordingMayBeProvided
  decide

example : ¬ facilitationJudgeMayHearAppeal False := by
  unfold facilitationJudgeMayHearAppeal
  decide

example : ¬ readinessDeclarationRequired True True := by
  unfold readinessDeclarationRequired
  decide

example : ¬ standardHearingNoticeTimely 59 := by
  unfold standardHearingNoticeTimely
  decide

example : ¬ remoteOutlineTimely 0 := by
  unfold remoteOutlineTimely
  decide

example : ¬ mayRequestDecisionWithoutHearing True True False := by
  unfold mayRequestDecisionWithoutHearing
  decide

example : currentRulesGovern true false .authorities = true := rfl
example : currentRulesGovern true false .other = false := rfl
example : currentRulesGovern true true .other = true := rfl
example : replacesPriorPenalAppealRegulation True "C-25.1, r. 0.1" := ⟨trivial, rfl⟩

end QuebecLaw.PenalProcedure.PenalAppealHearings
