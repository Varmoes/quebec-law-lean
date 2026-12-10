import QuebecLaw.Insurers.ArticlesAndContinuance

namespace QuebecLaw.Insurers.ArticlesAndContinuance

example : requiredArticlesPermission .obviousErrorCorrection = none := by decide
example : requiredArticlesPermission .amendmentOfCoveredEntrenchedProvision = some .minister :=
  by decide
example : requiredArticlesPermission .otherCancellation = some .authority := by decide
example : ¬ permissionAttachmentsComply .otherCorrection False True True := by
  simp [permissionAttachmentsComply]
example : ¬ mustSendContinuanceRecordToMinister True True := by
  simp [mustSendContinuanceRecordToMinister]
example : privateActEffectOnCorporateContinuance true = .actContinuesWithUpdatedInsurerReferences :=
  by decide
example : ¬ mayApplyToContinueOutsideQuebec True True False False := by
  simp [mayApplyToContinueOutsideQuebec]
example : ¬ mayApplyToContinueOutsideQuebec True False False True := by
  simp [mayApplyToContinueOutsideQuebec]

end QuebecLaw.Insurers.ArticlesAndContinuance
