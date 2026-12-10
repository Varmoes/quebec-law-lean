namespace QuebecLaw.HistoricalElectoralDistricts.Commission

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop
  postReplacementSavingVerified : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision ∧
    (c.eventDate < 19800110 ∨ c.postReplacementSavingVerified provision)

/-- Section 1. Establishment of Standing Commission on Reform of the Electoral Districts. -/
def commissionEstablished (c : Context) (constitutedUnderSectionOne : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (constitutedUnderSectionOne)

/-- Section 6. Commission delimitation mandate and representation objective. -/
def commissionDelimitationFunction (c : Context) (delimitsQuebecDistricts appliesStatutoryPrinciples seeksFairAndEquitableRepresentation : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (delimitsQuebecDistricts ∧ appliesStatutoryPrinciples ∧ seeksFairAndEquitableRepresentation)

/-- Section 7. Post-election opinion and conditional draft with five-sitting-day and six-month deadlines. -/
def postElectionDelimitationReview (c : Context) (reviewInYearFollowingGeneralElection opinionSentToAssemblyPresident changesNeeded proposedDraftPresented : Prop) (sittingDaysToCirculateOpinion monthsFromOpinionToDraft sittingDaysToCirculateDraft : Nat) : Prop :=
  c.sectionApplies "7" ∧
    (reviewInYearFollowingGeneralElection ∧ opinionSentToAssemblyPresident ∧ sittingDaysToCirculateOpinion ≤ 5 ∧ (changesNeeded → proposedDraftPresented ∧ monthsFromOpinionToDraft ≤ 6 ∧ sittingDaysToCirculateDraft ≤ 5))

/-- Section 8. 32,000-elector target, inclusive 25-percent range for justified density adjustment, and exceptional departure. -/
def historicalDistrictElectorCount (c : Context) (electors : Nat) (accountsForDistrictNumberAreaAndPopulationVariation densityMakesDeviationNecessary exceptionalDemographicOrGeographicReason : Prop) : Prop :=
  c.sectionApplies "8" ∧
    ((accountsForDistrictNumberAreaAndPopulationVariation ∧ (electors = 32000 ∨ (densityMakesDeviationNecessary ∧ 24000 ≤ electors ∧ electors ≤ 40000))) ∨ exceptionalDemographicOrGeographicReason)

/-- Section 9. Incorporation of historical public inquiry powers and immunities for Commission and members. -/
def commissionInquiryPowers (c : Context) (commissionOrMember actingInDuties authorityUnderPublicInquiryAct : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (commissionOrMember ∧ actingInDuties ∧ authorityUnderPublicInquiryAct)

/-- Section 10. Commission service retention with Treasury Board staffing and pay conditions. -/
def retainCommissionPersonnel (c : Context) (commissionRetains personAppointedWithinTreasuryBoardRequirements paidUnderTreasuryBoardScales : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (commissionRetains ∧ personAppointedWithinTreasuryBoardRequirements ∧ paidUnderTreasuryBoardScales)

/-- Section 11. Commission assists Assembly or committee reviewing an opinion or report. -/
def commissionCooperationWithAssembly (c : Context) (assemblyOrCommitteeStudiesOpinionOrReport allAvailableDocumentsAndInformationProvided commissionAvailableForWork : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (assemblyOrCommitteeStudiesOpinionOrReport → allAvailableDocumentsAndInformationProvided ∧ commissionAvailableForWork)

/-- Section 12. Funding drawn from consolidated revenue fund. -/
def commissionFundingSource (c : Context) (requiredForAct drawnFromConsolidatedRevenueFund : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (requiredForAct → drawnFromConsolidatedRevenueFund)

end QuebecLaw.HistoricalElectoralDistricts.Commission
