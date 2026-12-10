import QuebecLaw.HigherEducationMinistry.Provisions149To185

namespace QuebecLaw.HigherEducationMinistry.Provisions149To185

example : fiscalScheduleArticleTransferred True 3 5 4 5 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : fiscalScheduleArticleTransferred True 4 6 5 6 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : fiscalScheduleArticleTransferred True 6 5 6 5 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : fiscalScheduleArticleTransferred True 7 1 7 1 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : ¬ fiscalScheduleArticleTransferred True 3 6 4 6 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : ¬ fiscalScheduleArticleTransferred True 4 0 5 0 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : ¬ fiscalScheduleArticleTransferred True 5 1 6 1 := by
  simp [fiscalScheduleArticleTransferred, scheduleDChapterForTransferredArticle]
example : ¬ fiscalScheduleArticleTransferred False 3 1 4 1 := by
  simp [fiscalScheduleArticleTransferred]

end QuebecLaw.HigherEducationMinistry.Provisions149To185
