namespace QuebecLaw.RealEstateBrokerage.GeneralProvisionsAndBrokerageTransition

/-- C-73.2, s. 132. The Organization bears qualifying costs fixed by Government annually. -/
def organizationBearsAdministrationCosts (costsIncurredByGovernmentForAdministration determinedAnnually : Prop) : Prop :=
  costsIncurredByGovernmentForAdministration ∧ determinedAnnually

/-- C-73.2, s. 133. Bar on judicial proceedings relating to functional acts in good faith. -/
def goodFaithProceedingsBar (coveredActor actInExerciseOfFunctions actedInGoodFaith : Prop) : Prop :=
  coveredActor ∧ actInExerciseOfFunctions ∧ actedInGoodFaith

/-- C-73.2, s. 134. Evidentiary bar and disciplinary falsehood exception. -/
def coveredEvidenceInadmissible (coveredStatementsOrDocuments offeredAgainstCoveredLicenceActor judicialOrQuasiJudicial proceedingIsSpecifiedFalsehoodDisciplineHearing : Prop) : Prop :=
  coveredStatementsOrDocuments ∧ offeredAgainstCoveredLicenceActor ∧ judicialOrQuasiJudicial ∧ ¬ proceedingIsSpecifiedFalsehoodDisciplineHearing

/-- C-73.2, s. 135. Proof of signature and authority of signatory. -/
def swornDeclarationProvesSignatureAndCapacity (underOath byOrganizationPersonnel filedBeforeCourt : Prop) : Prop :=
  underOath ∧ byOrganizationPersonnel ∧ filedBeforeCourt

/-- C-73.2, s. 136. Intervention without notice by either statutory actor. -/
def civilInterventionPermitted (ministerOrOrganization civilProceeding relatesToAct : Prop) : Prop :=
  ministerOrOrganization ∧ civilProceeding ∧ relatesToAct

/-- C-73.2, s. 143. Transition from the Association to the Organization on May 1, 2010. -/
def organizationTransitionDate (dateYYYYMMDD : Nat) : Prop :=
  20100501 ≤ dateYYYYMMDD

/-- French and English archived versions for the April 2010 transition. -/
inductive ArchiveEdition where
  | french
  | english

/-- The editions use different wording at the April 30 boundary. -/
def withinAprilTransition (edition : ArchiveEdition) (dateYYYYMMDD : Nat) : Prop :=
  match edition with
  | .french => dateYYYYMMDD < 20100430
  | .english => dateYYYYMMDD ≤ 20100430

/-- C-73.2, s. 144. Law in effect at opening under the date boundary of the chosen edition. -/
def legacyInvestigationUsesOpeningLaw
    (edition : ArchiveEdition) (openingDate : Nat) (formerSyndicOpened : Prop) : Prop :=
  formerSyndicOpened ∧ withinAprilTransition edition openingDate

/-- C-73.2, s. 145. New committee procedure when the legacy case was referred in time and its hearing had not begun. -/
def legacyComplaintHeardByNewCommittee
    (edition : ArchiveEdition) (referralDate : Nat) (oldCommitteeSeized : Prop)
    (hearingIncludingPreliminaryIssuesNotBegunByEditionBoundary : Prop) : Prop :=
  oldCommitteeSeized ∧ withinAprilTransition edition referralDate ∧
    hearingIncludingPreliminaryIssuesNotBegunByEditionBoundary

/-- C-73.2, s. 146. Deemed broker licence for holders of covered predecessor certificates. -/
def legacyBrokerLicenceDeemed (naturalPerson heldCoveredCertificateMay1_2010 : Prop) : Prop :=
  naturalPerson ∧ heldCoveredCertificateMay1_2010

/-- C-73.2, s. 147. Deemed real estate agency licence for qualifying certificate holders using a natural-person intermediary. -/
def legacyAgencyLicenceDeemed (coveredPersonOrPartnership holdsCoveredBrokerCertificateMay1_2010 actsThroughPersonHoldingAgentOrBrokerCertificate : Prop) : Prop :=
  coveredPersonOrPartnership ∧ holdsCoveredBrokerCertificateMay1_2010 ∧ actsThroughPersonHoldingAgentOrBrokerCertificate

/-- C-73.2, s. 148. Transitional mortgage broker or agency entitlement and twelve-month application window. -/
def legacyMortgageLicenceEntitlement (coveredDistributionActor authorizedAtVerifiedCommencement appliedWithinTwelveMonths : Prop) : Prop :=
  coveredDistributionActor ∧ authorizedAtVerifiedCommencement ∧ appliedWithinTwelveMonths

/-- C-73.2, s. 149. Pre-commencement breach during covered mortgage brokerage supplies grounds for discretionary measures. -/
def legacyLicenceMeasureGrounds (applicantOrHolder contravenedDistributionActInCoveredBrokerage beforeVerifiedCommencement : Prop) : Prop :=
  applicantOrHolder ∧ contravenedDistributionActInCoveredBrokerage ∧ beforeVerifiedCommencement

/-- C-73.2, s. 150. Rights and obligations of the Fund transfer to the Organization. -/
def organizationSucceedsToFund (rightOrObligationOfPredecessorCompensationFund : Prop) : Prop :=
  rightOrObligationOfPredecessorCompensationFund

/-- C-73.2, s. 151. Automatic employee transfer on May 1, 2010. -/
def legacyFundEmployeeTransfers (fundEmployeeInOfficeMay1_2010 : Prop) : Prop :=
  fundEmployeeInOfficeMay1_2010

/-- C-73.2, s. 152. Transfer of predecessor fund files, records and documents. -/
def legacyFundRecordTransfers (recordOfPredecessorFund : Prop) : Prop :=
  recordOfPredecessorFund

/-- C-73.2, s. 153. Continuation of pending fund business. -/
def organizationContinuesFundBusiness (fundBusinessPending : Prop) : Prop :=
  fundBusinessPending

/-- C-73.2, s. 154. Substitution in fund proceedings without continuance of suit. -/
def organizationBecomesParty (fundWasPartyToProceeding : Prop) : Prop :=
  fundWasPartyToProceeding

/-- C-73.2, s. 155. Eligibility gate for applying sections 105–107 to legacy mortgage misconduct. -/
def legacyMortgageIndemnityRouteAvailable (coveredWrong brokerResponsible occurredBeforeVerifiedCommencement aroseFromCoveredMortgageBrokerage : Prop) : Prop :=
  coveredWrong ∧ brokerResponsible ∧ occurredBeforeVerifiedCommencement ∧ aroseFromCoveredMortgageBrokerage

/-- C-73.2, s. 157. Government power within twelve months of section commencement. -/
def transitionRegulationWithinPower (transitionalForAct madeWithinTwelveMonths : Prop) : Prop :=
  transitionalForAct ∧ madeWithinTwelveMonths

/-- C-73.2, s. 159. Minister’s instrument can allow specified subdelegation to identified recipients. -/
def subdelegationAllowed (instrumentAuthorizes specifiedFunction identifiedRecipient : Prop) : Prop :=
  instrumentAuthorizes ∧ specifiedFunction ∧ identifiedRecipient

/-- C-73.2, s. 161. General Finance Minister role and designated Minister exception. -/
def ministerAssignedAdministration (concernsReservedProvisions ministerOfFinance governmentDesignatedMinister : Prop) : Prop :=
  (concernsReservedProvisions ∧ governmentDesignatedMinister) ∨ (¬ concernsReservedProvisions ∧ ministerOfFinance)

end QuebecLaw.RealEstateBrokerage.GeneralProvisionsAndBrokerageTransition
