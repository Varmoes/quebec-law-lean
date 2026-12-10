namespace QuebecLaw.MetropolitanTransportAgency.Provisions125To185

/-- Historical application of the repealed Act requires verification of the applicable version. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive RevenueBasis
  | userResidence | residenceAndUtilization | utilization
  deriving DecidableEq

def revenueBasis (year : Nat) : Option RevenueBasis :=
  if year = 1996 then some .userResidence
  else if year = 1997 then some .residenceAndUtilization
  else if 1998 ≤ year then some .utilization else none

inductive PlanMilestone
  | originalAgencyPlan | revisedAgencyPlan | communityTransmission

def planDeadline : PlanMilestone → Nat
  | .originalAgencyPlan => 19970401
  | .revisedAgencyPlan => 20020701
  | .communityTransmission => 20021115

def surplusCap : Nat → Option Nat
  | 1996 | 1997 | 1998 => some 5000000
  | 1999 => some 3500000
  | 2000 => some 1500000
  | _ => none

def municipalCompensation : Nat → Option Nat
  | 1996 | 1997 | 1998 => some 500000
  | 1999 => some 350000
  | 2000 => some 150000
  | _ => none

/-- Section 151. Succession to qualifying suburban train contract rights and obligations from January 1, 1996. -/
def agencySucceedsToTrainContract (context : ArchivedContext)
    (contractConcernsSuburbanTrainSystemOperatedOnJan1_1996 : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (contractConcernsSuburbanTrainSystemOperatedOnJan1_1996 ∧ 19960101 ≤ date)

/-- Section 152. Title to eligible assets transfers on approval of the transfer agreement. -/
def suburbanAssetTitleTransfers (context : ArchivedContext)
    (qualifyingOwnedAndGovernmentFundedAsset transferAgreementApprovedByMinister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingOwnedAndGovernmentFundedAsset ∧ transferAgreementApprovedByMinister)

/-- Section 153. Transfer upon service of the deed by the Minister. -/
def agencyAssetTransferOnService (context : ArchivedContext)
    (qualifyingGovernmentRollingStockOrOtherAsset transferDeedServedByMinister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingGovernmentRollingStockOrOtherAsset ∧ transferDeedServedByMinister)

/-- Section 155. Continues existing conduct by-laws as deemed Agency by-laws pending replacement. -/
def predecessorConductBylawContinues (context : ArchivedContext)
    (qualifyingBylawInForceOnDec31_1995 replacedByAgencyBylaw : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingBylawInForceOnDec31_1995 ∧ ¬ replacedByAgencyBylaw)

/-- Section 156. Government order establishing the first metropolitan bus system has retroactive effect to January 1, 1996. -/
def firstBusSystemOrderEffective (context : ArchivedContext)
    (qualifyingGovernmentOrder : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingGovernmentOrder ∧ 19960101 ≤ date)

/-- Section 157. Designation of metropolitan equipment and facilities through either s. 33 or s. 156 order. -/
def equipmentMayBeDesignated (context : ArchivedContext)
    (orderUnderSection33Or156 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (orderUnderSection33Or156)

/-- Section 158. Records the three statutory revenue allocation bases by year. -/
def revenueAllocationBasisApplies (context : ArchivedContext)
    (year : Nat) (basis : RevenueBasis) : Prop :=
  context.applicableVersionVerified ∧
    (revenueBasis year = some basis)

/-- Section 159. Sixty-day deadline to undertake a road network survey. -/
def roadSurveyDeadlineMet (context : ArchivedContext)
    (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (elapsedDays ≤ 60)

/-- Section 160. Named segment excluded from municipal territory identification for the specified purposes. -/
def rigaudSegmentExcluded (context : ArchivedContext)
    (segmentIsVaudreuilDorionToRigaud forCostApportionmentOrRouteManagement : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (segmentIsVaudreuilDorionToRigaud ∧ forCostApportionmentOrRouteManagement)

/-- Section 161. Models the three historical production and submission deadlines. -/
def strategicPlanDeadlineMet (context : ArchivedContext)
    (milestone : PlanMilestone) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (date ≤ planDeadline milestone)

/-- Section 162. Government determines 1996 assistance under its own terms and factors. -/
def governmentMaySetTransitionalAid (context : ArchivedContext)
    (year : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (year = 1996)

/-- Section 163. Surplus allocation ceilings from 1996 through 2000. -/
def surplusAllotmentWithinCap (context : ArchivedContext)
    (year dollars : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (∃ cap, surplusCap year = some cap ∧ dollars ≤ cap)

/-- Section 164. Total compensation portion for qualifying municipalities in each of 1996–2000. -/
def municipalCompensationAmountMatches (context : ArchivedContext)
    (year dollars : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (municipalCompensation year = some dollars)

/-- Section 166. Continues valid older tickets until effective disallowance. -/
def legacyTicketStillHonoured (context : ArchivedContext)
    (cmtcIssuedBeforeDec15_1995 disallowanceEffective : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (cmtcIssuedBeforeDec15_1995 ∧ ¬ disallowanceEffective)

/-- Section 167. Schedule B fares deemed Agency fares from February 1, 1996 until a replacement schedule. -/
def scheduleBFaresApply (context : ArchivedContext)
    (agencyOwnFareScheduleEstablished : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (19960201 ≤ date ∧ ¬ agencyOwnFareScheduleEstablished)

/-- Section 168. Reimbursement of agreed actual printing costs. -/
def montrealPrintingCostReimbursable (context : ArchivedContext)
    (costAgreedWithMinister costActuallyIncurredInPrintingMandate : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (costAgreedWithMinister ∧ costActuallyIncurredInPrintingMandate)

/-- Section 169. Transfer of the Conseil’s minutes, records and documents. -/
def cmtcDocumentBecomesAgencyDocument (context : ArchivedContext)
    (minutesRecordOrDocumentOfCouncil : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (minutesRecordOrDocumentOfCouncil)

/-- Section 170. Government may decide referred liquidation matters. -/
def governmentMayDecideLiquidationMatter (context : ArchivedContext)
    (concernsCouncilLiquidation referredByAgency : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (concernsCouncilLiquidation ∧ referredByAgency)

/-- Section 171. Power to expropriate for the domain of the State if the Agency cannot otherwise acquire. -/
def ministerMayAcquirePropertyForState (context : ArchivedContext)
    (forPurposesOfAct agencyCannotOtherwiseAcquire : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forPurposesOfAct ∧ agencyCannotOtherwiseAcquire)

/-- Section 172. Deadline for assessment of the Act. -/
def applicationAssessmentTimely (context : ArchivedContext)
    (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (date ≤ 19990101)

/-- Section 173. Administration assigned to the Minister of Transport. -/
def ministerOfTransportResponsible (context : ArchivedContext)
    (ministerIsMinisterOfTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerIsMinisterOfTransport)

end QuebecLaw.MetropolitanTransportAgency.Provisions125To185
