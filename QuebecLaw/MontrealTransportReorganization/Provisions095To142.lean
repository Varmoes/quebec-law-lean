namespace QuebecLaw.MontrealTransportReorganization.Provisions095To142

/-- Section 132. The old development programs are deemed the Network's
    program until its own program under E-20.1, s. 67.1 enters into force. -/
def previousPlanDeemedNetworkPlan (adoptedUnderSection67 qualifyingTransportBody
    territoryWithinNetworkJurisdiction networkPlanInForce : Prop) : Prop :=
  adoptedUnderSection67 ∧ qualifyingTransportBody ∧ territoryWithinNetworkJurisdiction ∧
    ¬ networkPlanInForce

/-- Section 133. The old by-law and SAAQ reading continue until the same trigger. -/
def montrealInterimRulesContinue (communityBylawUnderSection96_1InForce : Prop) : Prop :=
  ¬ communityBylawUnderSection96_1InForce

/-- Section 134. The benefit of the qualifying reserve transfers to the STM. -/
def blueLineReserveBenefitTransfers (reserveUnderFormerExpropriationActSection75
    heldByAgencyOnEveOfSection49Commencement associatedWithBlueLineExtension : Prop) : Prop :=
  reserveUnderFormerExpropriationActSection75 ∧ heldByAgencyOnEveOfSection49Commencement ∧
    associatedWithBlueLineExtension

/-- Section 135. The first appointments to both boards require consideration of the profiles. -/
def profilesRequiredForAppointment (firstAppointmentToAuthorityOrNetworkBoard : Prop) : Prop :=
  firstAppointmentToAuthorityOrNetworkBoard

/-- Section 136. Supply a verified date comparison against the four-calendar-month
    deadline keyed to commencement of s. 3. -/
def authorityBoardAppointmentTimely (atLeastFourCalendarMonthsBeforeSection3 : Prop) : Prop :=
  atLeastFourCalendarMonthsBeforeSection3

def authorityBoardMayDecide (withinJurisdictionAtSection3Commencement
    assignedByLawToTransitionCommittee : Prop) : Prop :=
  withinJurisdictionAtSection3Commencement ∧ ¬ assignedByLawToTransitionCommittee

/-- Section 137. The parallel deadline for the Network is keyed to s. 4. -/
def networkBoardAppointmentTimely (atLeastFourCalendarMonthsBeforeSection4 : Prop) : Prop :=
  atLeastFourCalendarMonthsBeforeSection4

def networkBoardMayDecide (withinJurisdictionAtSection4Commencement
    assignedByLawToTransitionCommittee : Prop) : Prop :=
  withinJurisdictionAtSection4Commencement ∧ ¬ assignedByLawToTransitionCommittee

/-- Section 138. Dates are YYYYMMDD encodings of valid calendar dates.
    The decision date must be in the statutory window. -/
def ministerMayCancelDecision (decisionOfCoveredAuthority madeInStatutoryWindow
    ministerFindsContraryToFutureInterests : Prop) (cancellationDate : Nat) : Prop :=
  decisionOfCoveredAuthority ∧ madeInStatutoryWindow ∧ ministerFindsContraryToFutureInterests ∧
    cancellationDate ≤ 20160719

/-- Section 139. The shorter publication period must be at least fifteen days. -/
def transitionalRegulationConditions (madeBeforeSection3Commencement
    measureNecessaryOrUsefulForAct : Prop) (publicationDays : Nat) : Prop :=
  madeBeforeSection3Commencement ∧ measureNecessaryOrUsefulForAct ∧ 15 ≤ publicationDays

/-- Section 140. The section names the Highway Safety Code and s. 214.0.2 as
    enacted by s. 52. The French edition and s. 52 identify chapter C-24.2. -/
def firstHighwaySafetyRegulationPublicationPermitted
    (firstSection214_0_2Regulation : Prop) (publicationDays : Nat) : Prop :=
  firstSection214_0_2Regulation ∧ 20 ≤ publicationDays

/-- Section 141 assigns administration to the Minister of Transport. -/
inductive AdministrationAuthority
  | ministerOfTransport
  deriving DecidableEq

def responsibleAuthority : AdministrationAuthority := .ministerOfTransport

end QuebecLaw.MontrealTransportReorganization.Provisions095To142
