import Std.Internal.Rat

namespace QuebecLaw.GovernmentEmployeesRetirement.Schedules

/-- Schedules I, II and II.1 describe different cohorts. Membership in the
    corresponding archived roster must be verified separately. -/
inductive Roster where
  | afterJuly1973 | onJuly1973 | unionRelease
  deriving DecidableEq

def rosterApplies (verifiedScheduleApplies listedInRelevantRoster : Prop)
    (roster : Roster) (afterJuly1973 onJuly1973 qualifyingUnionRelease : Prop) : Prop :=
  verifiedScheduleApplies ∧ listedInRelevantRoster ∧
    match roster with
    | .afterJuly1973 => afterJuly1973
    | .onJuly1973 => onJuly1973
    | .unionRelease => qualifyingUnionRelease

/-- Schedule II.2. Selected employers and the Bishop’s College School cohort. -/
def selectedGovernmentPaidContribution
    (verifiedScheduleApplies marieDeFrance stanislas bishopEmployeeAndPlanMemberOnOctober19_2010 :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ (marieDeFrance ∨ stanislas ∨ bishopEmployeeAndPlanMemberOnOctober19_2010)

def annualExemptionPercent (year : Nat) : Option Nat :=
  if year < 2012 then none else
  if year ≥ 2016 then some 25 else
  some (33 - 2 * (year - 2012))

/-- Schedule II.1.1. Rates and service are supplied as fractions.
    Rounding and case-specific statutory safeguards remain external. -/
def annualWithholding
    (contributionRate pensionableSalary exemptionFraction maximumPensionableEarnings
      creditedService reductionFactor : Std.Internal.Rat) : Std.Internal.Rat :=
  let reduction := reductionFactor * (maximumPensionableEarnings * creditedService - pensionableSalary)
  contributionRate *
    (pensionableSalary - exemptionFraction * maximumPensionableEarnings * creditedService) -
    (if 0 ≤ reduction then reduction else 0)

structure RatePeriod where
  startDate : Nat
  endDate : Nat
  basisPoints : Int

inductive VerifiedEdition where
  | french | english

def fundReturnRates : List RatePeriod :=
  [
    ⟨19730701, 19750331, 725⟩,
    ⟨19750401, 19760430, 904⟩,
    ⟨19760501, 19770430, 919⟩,
    ⟨19770501, 19780430, 962⟩,
    ⟨19780501, 19790430, 888⟩,
    ⟨19790501, 19800430, 947⟩,
    ⟨19800501, 19810630, 1138⟩,
    ⟨19810701, 19820430, 1061⟩,
    ⟨19820501, 19830430, 1260⟩,
    ⟨19830501, 19840430, 1102⟩,
    ⟨19840501, 19850430, 1097⟩,
    ⟨19850501, 19860430, 1081⟩,
    ⟨19860501, 19870430, 1274⟩,
    ⟨19870501, 19880430, 1278⟩,
    ⟨19880501, 19890430, 1235⟩,
    ⟨19890501, 19900731, 933⟩,
    ⟨19900801, 19910731, 1201⟩,
    ⟨19910801, 19920731, 792⟩,
    ⟨19920801, 19930731, 948⟩,
    ⟨19930801, 19940731, 722⟩,
    ⟨19940801, 19950731, 975⟩,
    ⟨19950801, 19960731, 705⟩,
    ⟨19960801, 19970731, 860⟩,
    ⟨19970801, 19980731, 1215⟩,
    ⟨19980801, 19990731, 1492⟩,
    ⟨19990801, 20000731, 1430⟩,
    ⟨20000801, 20010731, 1254⟩,
    ⟨20010801, 20020731, 2100⟩,
    ⟨20020801, 20030731, 445⟩,
    ⟨20030801, 20040731, -257⟩,
    ⟨20040801, 20050531, -19⟩,
    ⟨20050601, 20060531, 520⟩,
    ⟨20060601, 20070531, 1320⟩,
    ⟨20070601, 20080531, 1295⟩,
    ⟨20080601, 20090531, 1072⟩,
    ⟨20090601, 20100531, -394⟩,
    ⟨20100601, 20110531, -478⟩,
    ⟨20110601, 20120531, -233⟩,
    ⟨20120601, 20130531, 909⟩,
    ⟨20130601, 20140531, 858⟩,
    ⟨20140601, 20150531, 871⟩,
    ⟨20150601, 20160531, 1164⟩,
    ⟨20160601, 20170531, 1142⟩,
    ⟨20170601, 20180531, 936⟩,
    ⟨20180601, 20190531, 835⟩,
    ⟨20190601, 20200531, 672⟩,
    ⟨20200601, 20210531, 773⟩,
    ⟨20210601, 20220531, 771⟩,
    ⟨20220601, 20230531, 1063⟩,
    ⟨20230601, 20240531, 415⟩,
    ⟨20240601, 20250531, 328⟩,
    ⟨20250601, 20260531, 170⟩,
    ⟨20260601, 20270531, 748⟩]

def externalIndexRates : List RatePeriod :=
  [
    ⟨20010601, 20020731, 534⟩,
    ⟨20020801, 20030731, 460⟩,
    ⟨20030801, 20040731, 350⟩,
    ⟨20040801, 20050531, 401⟩,
    ⟨20050601, 20060531, 367⟩,
    ⟨20060601, 20070531, 350⟩,
    ⟨20070601, 20080531, 410⟩,
    ⟨20080601, 20090531, 421⟩,
    ⟨20090601, 20100531, 296⟩,
    ⟨20100601, 20110531, 215⟩,
    ⟨20110601, 20120531, 221⟩,
    ⟨20120601, 20130531, 185⟩,
    ⟨20130601, 20140531, 130⟩,
    ⟨20140601, 20150531, 148⟩,
    ⟨20150601, 20160531, 138⟩,
    ⟨20160601, 20170531, 66⟩,
    ⟨20170601, 20180531, 68⟩,
    ⟨20180601, 20190531, 131⟩,
    ⟨20190601, 20200531, 211⟩,
    ⟨20200601, 20210531, 152⟩,
    ⟨20210601, 20220531, 53⟩,
    ⟨20220601, 20230531, 87⟩,
    ⟨20230601, 20240531, 284⟩,
    ⟨20240601, 20250531, 365⟩,
    ⟨20250601, 20260531, 333⟩,
    ⟨20260601, 20270531, 277⟩]

/-- The inputs represent validated dates in YYYYMMDD form. -/
def rateOn (periods : List RatePeriod) (date : Nat) : Option Int :=
  (periods.find? fun period => period.startDate ≤ date && date ≤ period.endDate).map
    (fun period => period.basisPoints)

/-- Schedule VI differs by three basis points for the 2018–2019 period.
    The legal choice of edition remains an independently verified input. -/
def fundReturnRateOn (edition : VerifiedEdition) (date : Nat) : Option Int :=
  match edition with
  | .french => rateOn fundReturnRates date
  | .english =>
    if 20180601 ≤ date && date ≤ 20190531 then some 838 else rateOn fundReturnRates date

def externalIndexRateOn (date : Nat) : Option Int :=
  rateOn externalIndexRates date

/-- The R-10 consolidation repeal excepts the listed sections of the December 1977 version. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInDecember1977Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInDecember1977Edition ∧ revisedChapterCommenced ∧
    targetSection ∉ [139, 140, 208, 209, 210, 212, 213]

end QuebecLaw.GovernmentEmployeesRetirement.Schedules
