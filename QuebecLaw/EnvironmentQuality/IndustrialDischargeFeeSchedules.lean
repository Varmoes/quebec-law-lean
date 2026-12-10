import Std.Internal.Rat

namespace QuebecLaw.EnvironmentQuality.IndustrialDischargeFeeSchedules

open Std.Internal (Rat)

/-- Schedule I. The quantity and applicable table factor are verified inputs. -/
structure Discharge where
  metricTons : Rat
  weightingFactor : Rat

def dischargeFee2026 (discharges : List Discharge) : Rat :=
  discharges.foldl
    (fun total discharge => total + discharge.metricTons * discharge.weightingFactor * (955 / 100))
    0

def dischargedIntoSystem (intoSewer treatedByMunicipalWorks : Prop) : Prop :=
  intoSewer ∧ treatedByMunicipalWorks

inductive TailingsCategory where
  | acidGeneratingOrCyanideContaining
  | inert
  | radioactiveOrHighRisk
  | other

def tailingsWeight : TailingsCategory → Rat
  | .acidGeneratingOrCyanideContaining => 4
  | .inert => 1 / 2
  | .radioactiveOrHighRisk => 6
  | .other => 1

private structure TailingsBracket where
  lowerTons : Rat
  baseCAD : Rat
  rateCADPerThousandTons : Rat

private def bracketFor (metricTons : Rat) : TailingsBracket :=
  if metricTons < 1000000 then ⟨0, 0, 2625 / 100⟩
  else if metricTons < 10000000 then ⟨1000000, 26043, 3250 / 100⟩
  else if metricTons < 30000000 then ⟨10000000, 319014, 35⟩
  else ⟨30000000, 1022150, 4150 / 100⟩

/-- Schedule II. The measured quantity is dry metric tons. -/
def tailingsFee2026 (category : TailingsCategory) (metricTons : Rat) : Rat :=
  let bracket := bracketFor metricTons
  tailingsWeight category *
    (bracket.baseCAD + ((metricTons - bracket.lowerTons) / 1000) * bracket.rateCADPerThousandTons)

end QuebecLaw.EnvironmentQuality.IndustrialDischargeFeeSchedules
