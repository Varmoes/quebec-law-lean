namespace QuebecLaw.ForestryMerit.Provisions001To014

/-- Independently verified applicability of this archived legislation to the facts. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- M-11.1, s. 1. Institutes the Ordre du mérite forestier du Québec. -/
def forestryMeritOrderEstablished (historical : HistoricalContext) : Prop :=
  historical.applicableVersionVerified ∧ (True)

/-- M-11.1, s. 2. Membership through medal and diploma or forestry merit mention. -/
def awardConfersOrderMembership (historical : HistoricalContext) (medal diploma forestryMeritMention : Prop) : Prop :=
  historical.applicableVersionVerified ∧ ((medal ∧ diploma) ∨ forestryMeritMention)

/-- M-11.1, s. 3. Forestry merit awards are through competition or nomination. -/
def awardSelectionMethodSatisfied (historical : HistoricalContext) (competition nomination : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (competition ∨ nomination)

/-- M-11.1, s. 4. Minister organizes annual regional and province-wide producer competition. -/
def annualProducerCompetitionDutySatisfied (historical : HistoricalContext) (competitionForEachPrescribedRegion competitionForQuebec : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (competitionForEachPrescribedRegion ∧ competitionForQuebec)

/-- M-11.1, s. 5. Regional award gate for recognized forestry producers. -/
def regionalMedalCompetitionGate (historical : HistoricalContext) (recognizedProducer regulatoryConditionsMet distinguishedInForestManagementAndDevelopment : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recognizedProducer ∧ regulatoryConditionsMet ∧ distinguishedInForestManagementAndDevelopment)

/-- M-11.1, s. 6. Regional merit mention after committee consultation. -/
def regionalDistinguishedMentionGate (historical : HistoricalContext) (consultedSelectionCommitteeNomineeList distinguishedInListedCategory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (consultedSelectionCommitteeNomineeList ∧ distinguishedInListedCategory)

/-- M-11.1, s. 7. Exceptional merit and Grand Prix based on contribution and committee list. -/
def exceptionalMeritAwardGate (historical : HistoricalContext) (consultedSelectionCommitteeNomineeList exceptionalForestryContribution : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (consultedSelectionCommitteeNomineeList ∧ exceptionalForestryContribution)

/-- M-11.1, s. 8. Additional regulatory award for competitors or persons selected by committee. -/
def otherRegulatoryAwardAvailable (historical : HistoricalContext) (awardPrescribedByRegulation tookPartInCompetition selectedByCommittee : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (awardPrescribedByRegulation ∧ (tookPartInCompetition ∨ selectedByCommittee))

/-- M-11.1, s. 9. Ministerial appointment and detailed judge reporting. -/
def competitionsAppointmentAndReportingSatisfied (historical : HistoricalContext) (ministerAppointsUnderRegulatoryCriteria judgesTransmitDetailedWorkReports : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerAppointsUnderRegulatoryCriteria ∧ judgesTransmitDetailedWorkReports)

/-- M-11.1, s. 10. Government may designate regions for statutory awards. -/
def governmentMayDesignateAwardRegions (historical : HistoricalContext) (regulationDefinesRegionsForSections5And6 : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (regulationDefinesRegionsForSections5And6)

/-- M-11.1, s. 11. Natural Resources Minister administers Act. -/
def naturalResourcesMinisterAdministers (historical : HistoricalContext) (ministerOfNaturalResources : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerOfNaturalResources)

/-- M-11.1, s. 13. Prior M-11 award recipients enter successor Order, with edition-specific award wording preserved as input. -/
def priorAwardMembershipUnderSourceReading (historical : HistoricalContext) (distinctionOrMentionRequiredByEdition priorDecoration underPredecessorAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (distinctionOrMentionRequiredByEdition ∧ priorDecoration ∧ underPredecessorAct)

end QuebecLaw.ForestryMerit.Provisions001To014
