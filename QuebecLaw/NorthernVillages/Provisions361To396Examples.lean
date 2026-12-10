import QuebecLaw.NorthernVillages.Provisions361To396

open QuebecLaw.NorthernVillages.Provisions361To396

example : ¬ directorGeneralDemandWithinScope True True := by
  unfold directorGeneralDemandWithinScope
  decide

example : ¬ regionalFinancialInstrumentSignaturesComply True True True False := by
  unfold regionalFinancialInstrumentSignaturesComply
  decide

example : ¬ regionalNoticeDeliveryComplies True False True False := by
  unfold regionalNoticeDeliveryComplies
  decide

example : ordinancePublicationComplies 31 True True True ∧
    ¬ ordinancePublicationComplies 31 False True True := by
  unfold ordinancePublicationComplies
  decide

example : ¬ deferredOrdinanceRepublicationComplies 14 True True := by
  unfold deferredOrdinanceRepublicationComplies
  decide

example : regionalFineWithinCap 500 none ∧ ¬ regionalFineWithinCap 501 none := by
  unfold regionalFineWithinCap
  decide

example : ¬ repeatedOrdinanceBreachCourtApplicationComplies True True True True False := by
  unfold repeatedOrdinanceBreachCourtApplicationComplies
  decide
