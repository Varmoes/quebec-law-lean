import QuebecLaw.GovernmentEmployeesRetirement.Schedules

namespace QuebecLaw.ManagementPersonnelPension.Schedules

open QuebecLaw.GovernmentEmployeesRetirement.Schedules (RatePeriod rateOn VerifiedEdition)

/-- Schedule I, selected public and parapublic management or non-management position route. -/
def publicSectorPosition
    (verifiedScheduleApplies meetsClassification includedInApprovedOrganizationPlan
      confirmedUnderDivisionII : Prop) : Prop :=
  verifiedScheduleApplies ∧ meetsClassification ∧ includedInApprovedOrganizationPlan ∧
    confirmedUnderDivisionII

/-- Schedule II. Verify that the employee meets the applicable entry in the roster. -/
def listedEmployeeCovered (verifiedScheduleApplies matchesApplicableRosterEntry : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ matchesApplicableRosterEntry

/-- Schedule III. The applicable listed body and qualifying release are separate inputs. -/
def releasedEmployeeCovered
    (verifiedScheduleApplies listedBody releasedByParticipatingEmployer : Prop) : Prop :=
  verifiedScheduleApplies ∧ listedBody ∧ releasedByParticipatingEmployer

/-- Schedule IV, selected employers and the October 19, 2010 BCS or Stanstead cohort. -/
def selectedGovernmentPaidContribution
    (verifiedScheduleApplies marieDeFrance stanislas bcsOrStansteadEmployedAndParticipatingOnOctober19_2010 :
      Prop) : Prop :=
  verifiedScheduleApplies ∧
    (marieDeFrance ∨ stanislas ∨ bcsOrStansteadEmployedAndParticipatingOnOctober19_2010)

def fundReturnRates : List RatePeriod :=
  [
    ⟨20010101, 20010731, 1254⟩,
    ⟨20010801, 20020731, 2060⟩,
    ⟨20020801, 20030731, 372⟩,
    ⟨20030801, 20040731, -309⟩,
    ⟨20040801, 20050531, -61⟩,
    ⟨20050601, 20060531, 505⟩,
    ⟨20060601, 20070531, 1364⟩,
    ⟨20070601, 20080531, 1320⟩,
    ⟨20080601, 20090531, 1100⟩,
    ⟨20090601, 20100531, -321⟩,
    ⟨20100601, 20110531, -442⟩,
    ⟨20110601, 20120531, -213⟩,
    ⟨20120601, 20130531, 904⟩,
    ⟨20130601, 20140531, 885⟩,
    ⟨20140601, 20150531, 844⟩,
    ⟨20150601, 20160531, 1080⟩,
    ⟨20160601, 20170531, 1106⟩,
    ⟨20170601, 20180531, 939⟩,
    ⟨20180601, 20190531, 828⟩,
    ⟨20190601, 20200531, 639⟩,
    ⟨20200601, 20210531, 753⟩,
    ⟨20210601, 20220531, 749⟩,
    ⟨20220601, 20230531, 1035⟩,
    ⟨20230601, 20240531, 382⟩,
    ⟨20240601, 20250531, 321⟩,
    ⟨20250601, 20260531, 154⟩,
    ⟨20260601, 20270531, 754⟩]

def externalIndexRates : List RatePeriod :=
  [
    ⟨20020701, 20020731, 534⟩,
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

/-- The French edition includes a final interval absent from the English archive.
    A date supplied here must be validated and the applicable edition independently verified. -/
def fundReturnRateOn (edition : VerifiedEdition) (date : Nat) : Option Int :=
  match edition with
  | .french => rateOn fundReturnRates date
  | .english => rateOn (fundReturnRates.take 26) date

def externalIndexRateOn (date : Nat) : Option Int :=
  rateOn externalIndexRates date

/-- Repeal schedule. The April 1, 2002 version of S.Q. 2001, c. 31 is
    reached on consolidation, except section 430. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInApril2002Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInApril2002Edition ∧ revisedChapterCommenced ∧ targetSection ≠ 430

end QuebecLaw.ManagementPersonnelPension.Schedules
