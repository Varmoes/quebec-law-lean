namespace QuebecLaw.JamesBayNativeDevelopment.Schedules

structure CapitalPayment where
  date : Nat
  dollars : Nat
  shares : Nat
  deriving DecidableEq

/-- The ten §15 schedule payments, with dates encoded as YYYYMMDD. -/
def capitalPayments : List CapitalPayment :=
  [ ⟨19781006, 1000000, 1000⟩,
    ⟨19790415, 750000, 750⟩,
    ⟨19800415, 500000, 500⟩,
    ⟨19810415, 250000, 250⟩,
    ⟨19820415, 250000, 250⟩,
    ⟨19830415, 250000, 250⟩,
    ⟨19840415, 250000, 250⟩,
    ⟨19850415, 250000, 250⟩,
    ⟨19860415, 250000, 250⟩,
    ⟨19870415, 250000, 250⟩ ]

/-- The repeal schedule applies to S.Q. 1978, c. 96 as in force on June 1, 1979. -/
def predecessorRepealed (withinJune1979Version revisedChapterCommenced : Prop) : Prop :=
  withinJune1979Version ∧ revisedChapterCommenced

end QuebecLaw.JamesBayNativeDevelopment.Schedules
