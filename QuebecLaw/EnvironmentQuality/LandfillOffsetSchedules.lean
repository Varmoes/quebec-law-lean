import Std.Internal.Rat

namespace QuebecLaw.EnvironmentQuality.LandfillOffsetSchedules

open Std.Internal (Rat)

inductive RatedDevice where
  | openFlare
  | enclosedFlare
  | internalCombustionEngine
  | boiler
  | gasTurbine
  | networkInjection
  | compressionOrLiquefaction

/-- Appendix A default efficiencies used solely in credit accounting. -/
def defaultEfficiency : RatedDevice → Rat
  | .openFlare => 96 / 100
  | .enclosedFlare => 995 / 1000
  | .internalCombustionEngine => 936 / 1000
  | .boiler => 98 / 100
  | .gasTurbine => 995 / 1000
  | .networkInjection => 98 / 100
  | .compressionOrLiquefaction => 95 / 100

/-- Selected Appendix D reporting and recording rows. -/
def monitoringRecordCoversCoreRows
    (areaRecordedAtReportingStart annualWasteTonnageRecorded
      methaneConcentrationRecordedAndDailyTotalized statusRecordedHourly : Prop) : Prop :=
  areaRecordedAtReportingStart ∧ annualWasteTonnageRecorded ∧
    methaneConcentrationRecordedAndDailyTotalized ∧ statusRecordedHourly

end QuebecLaw.EnvironmentQuality.LandfillOffsetSchedules
