namespace QuebecLaw.CitiesAndTowns.Provisions071To105

/-- C-19, s. 29.18. Fund destination follows RCM inclusion or Minister’s authorization. -/
def stateLandReceiptsFundGate (coveredReceipts withinRcm appropriateRcmFund localStatutoryFund ministerAuthorizedAlternate : Prop) : Prop :=
  coveredReceipts → ministerAuthorizedAlternate ∨ (withinRcm ∧ appropriateRcmFund) ∨ (¬ withinRcm ∧ localStatutoryFund)

/-- C-19, s. 29.19. Public-domain occupation bylaw subjects. -/
def selectedPublicDomainOccupationBylawSubjects (authorizedPurpose conditionsAndPayment authorizationProcedure durationOrEarlyEnd removal occupationRegister : Prop) : Prop :=
  authorizedPurpose ∨ conditionsAndPayment ∨ authorizationProcedure ∨ durationOrEarlyEnd ∨ removal ∨ occupationRegister

/-- C-19, s. 29.20. Mandatory removal for structure or installation outside authorization. -/
def publicDomainStructureMustBeRemoved (occupationBylawInForce structureInMunicipalPublicDomain inAccordanceWithAuthorization : Prop) : Prop :=
  occupationBylawInForce ∧ structureInMunicipalPublicDomain ∧ ¬ inAccordanceWithAuthorization

/-- C-19, s. 29.21. Authorized occupier’s liability for resulting harm. -/
def authorizedOccupierHarmLiabilityApplies (authorizedOccupation harmResultsFromOccupation : Prop) : Prop :=
  authorizedOccupation ∧ harmResultsFromOccupation

/-- C-19, s. 29.22. Legal hypothec on the benefited immovable for the classified amount. -/
def publicDomainOccupationAmountSecured (payableUnderSection2919 benefitingImmovable : Prop) : Prop :=
  payableUnderSection2919 ∧ benefitingImmovable

/-- C-19, s. 47. Council is representative and administrator. -/
def municipalCouncilRepresentsAndAdministers (isCouncilOfMunicipality : Prop) : Prop :=
  isCouncilOfMunicipality

/-- C-19, s. 52. Mayor’s suspension of eligible officer or employee, with written reasons and report at first subsequent sitting. -/
def mayoralSuspensionComplies (municipalOfficerOrEmployee chiefAuditor reportedAtNextSitting writtenReasonsGiven : Prop) : Prop :=
  municipalOfficerOrEmployee ∧ ¬ chiefAuditor ∧ reportedAtNextSitting ∧ writtenReasonsGiven

/-- C-19, s. 53. Absolute-majority reaffirmation after mayoral refusal, subject to special statutory approval. -/
def councilInstrumentReaffirmationOverridesRefusal (mayorRefusedWithinTime urgentResubmissionAtNextSitting absoluteMajorityReaffirmed specialRulePrecludesOrdinaryEffect : Prop) : Prop :=
  mayorRefusedWithinTime ∧ urgentResubmissionAtNextSitting ∧ absoluteMajorityReaffirmed ∧ ¬ specialRulePrecludesOrdinaryEffect

/-- C-19, s. 54. Reading on Ministerial order and publication on Council or Minister request. -/
def mayoralMinisterialCommunicationsDutiesComply (ministerOrderedReading readToCouncil councilOrMinisterRequiredPublication publishedAsPublicNotice : Prop) : Prop :=
  (ministerOrderedReading → readToCouncil) ∧ (councilOrMinisterRequiredPublication → publishedAsPublicNotice)

end QuebecLaw.CitiesAndTowns.Provisions071To105
