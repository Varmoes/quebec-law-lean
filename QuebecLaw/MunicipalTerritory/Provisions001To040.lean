namespace QuebecLaw.MunicipalTerritory.Provisions001To040

/-- O-9, s. 1. Three classes of regional municipal territories. -/
def regionalMunicipalTerritorialClasses : List String :=
  ["regional county municipality", "metropolitan community", "Kativik Regional Government"]

/-- O-9, s. 2. Two municipal classes. -/
def quebecMunicipalityCategories : List String :=
  ["regional county municipality", "local municipality"]

/-- O-9, s. 3. Residual definition of local municipality. -/
def municipalityIsLocal (municipality regionalCountyMunicipality : Prop) : Prop :=
  municipality ∧ ¬ regionalCountyMunicipality

/-- O-9, s. 7. Unorganized territory outside every local municipality. -/
def unorganizedTerritoryClass (inQuebec withinLocalMunicipality : Prop) : Prop :=
  inQuebec ∧ ¬ withinLocalMunicipality

/-- O-9, s. 8. Municipal Code deeming for the included unorganized territory. -/
def regionalCountyMunicipalityLocalDeemingApplies (includesUnorganizedTerritory contextIndicatesOtherwise : Prop) : Prop :=
  includesUnorganizedTerritory ∧ ¬ contextIndicatesOtherwise

/-- O-9, s. 9. Bylaws and resolutions may vary territorially or cover only one part. -/
def regionalCountyMayAdoptRulesForPart (partOfItsUnorganizedTerritory : Prop) : Prop :=
  partOfItsUnorganizedTerritory

/-- O-9, s. 10. Eligibility for office and voting in local committee elections. -/
def localUnorganizedCommitteeMemberEligibility (naturalPerson referendumQualifiedAtPollDate : Prop) : Prop :=
  naturalPerson ∧ referendumQualifiedAtPollDate

/-- O-9, s. 11. Regional council confers study and recommendation authority. -/
def localCommitteeStudiesAndRecommendationPowerAvailable (regionalCountyCouncilConfersPower : Prop) : Prop :=
  regionalCountyCouncilConfersPower

/-- O-9, s. 11.1. Local municipal deeming for classified unorganized territory and Kativik authority, unless context indicates otherwise. -/
def kativikRegionalGovernmentLocalDeemingApplies (actingUnderV61Section244 unorganizedTerritoryWithinKativik contextIndicatesOtherwise : Prop) : Prop :=
  actingUnderV61Section244 ∧ unorganizedTerritoryWithinKativik ∧ ¬ contextIndicatesOtherwise

/-- O-9, s. 12. Geographic scope excluding the specified village territories. -/
def localMunicipalityTitleTerritorialScope (inQuebec northernCreeOrNaskapiVillage : Prop) : Prop :=
  inQuebec ∧ ¬ northernCreeOrNaskapiVillage

/-- O-9, s. 13. Public-law legal personality. -/
def localMunicipalityPublicLegalPerson (localMunicipality : Prop) : Prop :=
  localMunicipality

/-- O-9, s. 14. Permitted municipal name terms. -/
def permittedMunicipalNamePrefixes : List String :=
  ["Municipalité", "Ville", "Village"]

/-- O-9, s. 15. Government order assigns the name. -/
def newMunicipalityNameAssignedByOrder (governmentOrderAssignsName : Prop) : Prop :=
  governmentOrderAssignsName

/-- O-9, s. 16. Ministerial discretion following application. -/
def localMunicipalityNameChangeAvailable (nameChangeApplicationFiled : Prop) : Prop :=
  nameChangeApplicationFiled

/-- O-9, s. 17. Presumed approval after 60-day response period. -/
def toponymyNameApprovalPresumed (commissionOpinionPeriodExpired opinionTransmittedInTime : Prop) : Prop :=
  commissionOpinionPeriodExpired ∧ ¬ opinionTransmittedInTime

/-- O-9, s. 18. Ministerial filing with opinion or certificate. -/
def nameChangeApplicationMinisterialFilingComplies (certifiedResolutionSent opinionAttached noOpinionCertificateAttached : Prop) : Prop :=
  certifiedResolutionSent ∧ (opinionAttached ∨ noOpinionCertificateAttached)

/-- O-9, s. 19. Three public notice contents. -/
def nameChangePublicNoticeContentsComply (proposedChangeIncluded writtenObjectionRightAndDeadlineStated destinationAddressIncluded : Prop) : Prop :=
  proposedChangeIncluded ∧ writtenObjectionRightAndDeadlineStated ∧ destinationAddressIncluded

/-- O-9, s. 20. Written objection within 30 days. -/
def nameChangeObjectionTimely (writtenToMinister : Prop) (daysAfterPublication : Nat) : Prop :=
  writtenToMinister ∧ daysAfterPublication ≤ 30

/-- O-9, s. 21. Minister’s written notification duty for timely objections. -/
def nameChangeObjectionMunicipalNoticeRequired (objectionReceivedWithinTime : Prop) : Prop :=
  objectionReceivedWithinTime

/-- O-9, s. 22. Public hearing on Ministerial request. -/
def municipalCommissionNameHearingRequired (ministerRequestsHearing : Prop) : Prop :=
  ministerRequestsHearing

/-- O-9, s. 23. Reporting to Minister and copies to council and toponymy commission. -/
def nameHearingReportTransmissionComplies (commissionSentReportToMinister certifiedCopyToCouncil certifiedCopyToToponymy : Prop) : Prop :=
  commissionSentReportToMinister ∧ certifiedCopyToCouncil ∧ certifiedCopyToToponymy

/-- O-9, s. 24. Minister-ordered consultation by referendum poll. -/
def nameChangeVoterConsultationProcedureComplies (ministerOrdered qualifiedVotersConsultedByStatutoryPoll : Prop) : Prop :=
  ministerOrdered → qualifiedVotersConsultedByStatutoryPoll

/-- O-9, s. 25. Minister may approve even without commission approval. -/
def nameChangeApprovalDoesNotDependOnCommissionApproval (ministerApprovesApplication : Prop) : Prop :=
  ministerApprovesApplication

/-- O-9, s. 26. Toponymy recommendation and written notice at least 30 days before publication. -/
def nameSpellingCorrectionNoticeGate (commissionRecommends municipalNoticeWritten : Prop) (daysBeforePublication : Nat) : Prop :=
  commissionRecommends ∧ municipalNoticeWritten ∧ 30 ≤ daysBeforePublication

/-- O-9, s. 27. Effect on Gazette publication or later indicated day. -/
def nameChangeOrCorrectionCommencementDay (gazetteDay : Nat) (laterIndicatedDay : Option Nat) : Nat :=
  max gazetteDay (laterIndicatedDay.getD gazetteDay)

/-- O-9, s. 28. Public notice as soon as possible after effect. -/
def localNameChangePublicNoticeRequired (decisionInForce : Prop) : Prop :=
  decisionInForce

/-- O-9, s. 29. Gazette publication or later stated date. -/
def populationOrderCommencementDay (gazetteDay : Nat) (laterIndicatedDay : Option Nat) : Nat :=
  max gazetteDay (laterIndicatedDay.getD gazetteDay)

/-- O-9, s. 30. Sum of populations after amalgamation or total annexation. -/
def populationFromAmalgamationOrTotalAnnexation (affectedMunicipalityPopulations : List Nat) : Nat :=
  affectedMunicipalityPopulations.sum

/-- O-9, s. 31. Ordinary territorial jurisdiction subject to contrary law. -/
def localTerritorialJurisdictionApplies (withinMunicipality contraryLegislation : Prop) : Prop :=
  withinMunicipality ∧ ¬ contraryLegislation

/-- O-9, s. 32. Regional county and clerk-treasurer deeming outside §79 exception. -/
def kativikRegionalCountyDeemingApplies (withinChapter section79Situation : Prop) : Prop :=
  withinChapter ∧ ¬ section79Situation

/-- O-9, s. 33. Referendum list eligibility based on RCM clerk receipt date. -/
def constitutionApplicationInterestedPerson (qualifiedVoter entitledOnListAtRegionalClerkReceiptDate : Prop) : Prop :=
  qualifiedVoter ∧ entitledOnListAtRegionalClerkReceiptDate

/-- O-9, s. 34. Legal-person participation and counting rules apply by adaptation. -/
def adaptedReferendumRulesApplyToConstitutionApplication (constitutionApplication : Prop) : Prop :=
  constitutionApplication

/-- O-9, s. 35. Concurrent transmission of relevant representation document. -/
def constitutionRepresentationInstrumentTransmittedTimely (requiresPowerOrResolution sentWithApplication : Prop) : Prop :=
  requiresPowerOrResolution → sentWithApplication

/-- O-9, s. 36. 300 inhabitants at Ministerial receipt unless special circumstances. -/
def ordinaryUnorganizedTerritoryConstitutionPopulationGate (specialCircumstances : Prop) (populationAtMinisterialReceipt : Nat) : Prop :=
  specialCircumstances ∨ 300 ≤ populationAtMinisterialReceipt

/-- O-9, s. 37. Kativik geographic bar and prior written Cree consent for Category II lands. -/
def unorganizedTerritoryConstitutionGeographicGate (partWithinKativik partOnCategoryIILand priorWrittenCreeConsent : Prop) : Prop :=
  ¬ partWithinKativik ∧ (partOnCategoryIILand → priorWrittenCreeConsent)

/-- O-9, s. 38. Written application supported by strict majority of interested persons. -/
def unorganizedTerritoryConstitutionApplicationThreshold (writtenApplication : Prop) (applicants interestedPersons : Nat) : Prop :=
  writtenApplication ∧ interestedPersons < 2 * applicants

/-- O-9, s. 39. Signature opposite name, address and capacity. -/
def constitutionApplicationSignatureContentsComply (nameAddressAndCapacityEntered signatureOppositeEntries : Prop) : Prop :=
  nameAddressAndCapacityEntered ∧ signatureOppositeEntries

end QuebecLaw.MunicipalTerritory.Provisions001To040
