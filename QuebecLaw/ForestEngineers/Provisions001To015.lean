namespace QuebecLaw.ForestEngineers.Provisions001To015

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- I-10, s. 1. The statute constitutes an Order of persons qualified to practise in Québec. -/
def forestEngineersProfessionalOrderMembershipScope (historical : HistoricalContext) (qualifiedToPractiseForestEngineeringInQuebec : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (qualifiedToPractiseForestEngineeringInQuebec)

/-- I-10, s. 2. Definitions of forest engineer and qualifying work are represented by fact inputs. -/
def forestEngineerDefinitionApplies (historical : HistoricalContext) (practisingEngineering qualifiedForSpecifiedForestEngineeringWork : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (practisingEngineering ∧ qualifiedForSpecifiedForestEngineeringWork)

/-- I-10, s. 3. Common jurisdiction over overlapping statutory engineering work. -/
def engineeringJurisdictionShared (historical : HistoricalContext) (workUnderEngineersAct engineeringWorkUnderForestEngineersAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (workUnderEngineersAct ∧ engineeringWorkUnderForestEngineersAct)

/-- I-10, s. 4. Professional Code governs subject to the Forest Engineers Act. -/
def professionalCodeGovernanceApplies (historical : HistoricalContext) (orderOrItsMember specificForestEngineersActProvisionControls : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (orderOrItsMember ∧ ¬ specificForestEngineersActProvisionControls)

/-- I-10, s. 5. Board governs Order and is constituted under Professional Code. -/
def orderBoardGovernanceSatisfied (historical : HistoricalContext) (governedByBoard constitutedUnderProfessionalCode : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governedByBoard ∧ constitutedUnderProfessionalCode)

/-- I-10, s. 9. Annual meeting within nine months of financial year end. -/
def annualMeetingDeadlineSatisfied (historical : HistoricalContext) (monthsAfterFiscalYearEnd : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (monthsAfterFiscalYearEnd ≤ 9)

/-- I-10, s. 10. Québec reserved title restriction against nonmembers. -/
def reservedTitleUseProhibited (historical : HistoricalContext) (usesReservedOrImplyingTitle inQuebec orderMember : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (usesReservedOrImplyingTitle ∧ inQuebec ∧ ¬ orderMember)

/-- I-10, s. 11. Unauthorized practice bars court recovery for those professional services. -/
def unauthorizedProfessionalFeeClaimBar (historical : HistoricalContext) (performedForestEngineeringServices inCapacityWithoutRight seeksFeesInCourt : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (performedForestEngineeringServices ∧ inCapacityWithoutRight ∧ seeksFeesInCourt)

/-- I-10, s. 13. Secretary keeps complete roll under Professional Code. -/
def secretaryMembershipRollDutySatisfied (historical : HistoricalContext) (secretaryMaintainsAllMemberNames followsProfessionalCode : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (secretaryMaintainsAllMemberNames ∧ followsProfessionalCode)

/-- I-10, s. 14. Permits reserved acts under qualifying Professional Code regulation. -/
def regulatedReservedActExceptionApplies (historical : HistoricalContext) (performsReservedAct inComplianceWithApplicableSection94hRegulation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (performsReservedAct ∧ inComplianceWithApplicableSection94hRegulation)

end QuebecLaw.ForestEngineers.Provisions001To015
