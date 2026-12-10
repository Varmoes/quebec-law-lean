import QuebecLaw.MontrealCharter.Provisions201To250

namespace QuebecLaw.MontrealCharter.Provisions201To250

example : ¬ ChiefDismissal110 True True True False := by simp [ChiefDismissal110]
example : ¬ MunicipalTowingContract124 True True True False := by simp [MunicipalTowingContract124]
example : ¬ BoroughLitigationCapacity130_2 True False False 20031217 := by
  simp [BoroughLitigationCapacity130_2]
example : ¬ BoroughBudget143_2 True True 100 101 := by simp [BoroughBudget143_2]
example : ¬ BoroughBudgetAmendment144 True True 6 := by simp [BoroughBudgetAmendment144]
example : NoticeOfBoroughBudgetMeeting144_6 True True 8 := by
  simp [NoticeOfBoroughBudgetMeeting144_6]

end QuebecLaw.MontrealCharter.Provisions201To250
