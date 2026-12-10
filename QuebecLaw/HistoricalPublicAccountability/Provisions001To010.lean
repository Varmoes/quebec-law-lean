namespace QuebecLaw.HistoricalPublicAccountability.Provisions001To010

/-- Verify the historical version, relevant facts and any applicable transition.
The publisher records the chapter as repealed on 1 October 2000. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- The chief executive branch is limited to public bodies falling within
paragraphs 1 and 2 of the first paragraph of the then-applicable V-5.01, s. 4. -/
inductive AccountableOfficer where
  | deputyMinister
  | exerciserOfDeputyMinisterPowers
  | chiefExecutiveOfCoveredPublicBody

/-- Section 8, first paragraph. The three classified roles are legally
accountable to the National Assembly for administrative management. -/
def administrativeAccountability (law : Applicability) (_ : AccountableOfficer) : Prop :=
  law.verifiedHistoricalApplicability

/-- Section 8, second paragraph. The committee hears the deputy minister or
covered chief executive, and hears the minister if the minister considers
it expedient. The frequency inputs refer to the same verified annual period. -/
def annualCommitteeHearings (law : Applicability)
    (officerHearings ministerHearings : Nat) (ministerConsidersHearingExpedient : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ 1 ≤ officerHearings ∧
    (ministerConsidersHearingExpedient → 1 ≤ ministerHearings)

/-- Section 8 agenda includes administrative management and results compared
with applicable hiring objectives. A relevant matter identified by either
oversight officer is addressed where applicable. -/
def annualCommitteeHearingScope (law : Applicability)
    (administrativeManagementDiscussed applicableEquityOrDisabilityProgramResultsDiscussed
      treasuryHiringObjectivesDiscussed relevantOversightReportMatter
      oversightMatterDiscussed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ administrativeManagementDiscussed ∧
    applicableEquityOrDisabilityProgramResultsDiscussed ∧ treasuryHiringObjectivesDiscussed ∧
    (relevantOversightReportMatter → oversightMatterDiscussed)

/-- Section 9 assigns the designation of the administering minister to
the Government. The officeholder must be verified as of the relevant date. -/
def administeringMinisterDesignation (law : Applicability)
    (ministerDesignatedByGovernmentForThisAct : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ministerDesignatedByGovernmentForThisAct

end QuebecLaw.HistoricalPublicAccountability.Provisions001To010
