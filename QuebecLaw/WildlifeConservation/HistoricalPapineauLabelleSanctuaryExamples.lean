import QuebecLaw.WildlifeConservation.HistoricalPapineauLabelleSanctuary

namespace QuebecLaw.WildlifeConservation.HistoricalPapineauLabelleSanctuary

example : withinArchivedOrderInterval 20190522 := by
  unfold withinArchivedOrderInterval
  decide

example : ¬ withinArchivedOrderInterval 20210317 := by
  unfold withinArchivedOrderInterval
  decide

example : ¬ designatedAsPapineauLabelle 20190522 True False := by
  simp [designatedAsPapineauLabelle]

example : orderReplacedPredecessor True := by
  simp [orderReplacedPredecessor]

end QuebecLaw.WildlifeConservation.HistoricalPapineauLabelleSanctuary
