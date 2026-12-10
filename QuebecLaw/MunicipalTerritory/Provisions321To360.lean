namespace QuebecLaw.MunicipalTerritory.Provisions321To360

/-- O-9, s. 210.17. -/
def NameConsultation210_17
    (ministerOrders consultationInSelectedConstituentMunicipalities referendumUnderE2_2 onMinisterFixedDate : Prop) : Prop :=
  ministerOrders ∧
    consultationInSelectedConstituentMunicipalities ∧ referendumUnderE2_2 ∧ onMinisterFixedDate

/-- O-9, s. 210.18. -/
def NameApprovalDespiteNoCommissionApproval210_18
    (validNameChangeApplication ministerApproves : Prop) : Prop :=
  validNameChangeApplication ∧ ministerApproves

/-- O-9, s. 210.19. -/
def SpellingCorrection210_19
    (commissionRecommended ministerOrders writtenNoticeToRCM : Prop) (daysBeforeGazetteNotice : Nat) : Prop :=
  commissionRecommended ∧ ministerOrders ∧ writtenNoticeToRCM ∧ 60 ≤ daysBeforeGazetteNotice

/-- O-9, s. 210.20. -/
def NameChangeEffectiveDate210_20 (publicationDate : Nat) (statedDate : Option Nat) : Nat :=
  max publicationDate (statedDate.getD publicationDate)

/-- O-9, s. 210.21. -/
def LocalNameNotice210_21 (decisionEffective clerkTreasurerGivesPublicNoticePromptly : Prop) : Prop :=
  decisionEffective ∧ clerkTreasurerGivesPublicNoticePromptly

/-- O-9, s. 210.22. -/
def RCMPopulation210_22
    (constituentLocalPopulations : List Nat) (coveredUnorganizedPopulation : Nat) : Nat :=
  constituentLocalPopulations.sum + coveredUnorganizedPopulation

/-- O-9, s. 210.23. -/
def TerritorialJurisdiction210_23 (territoryWithinRCM contraryLegislativeProvision : Prop) : Prop :=
  territoryWithinRCM ∧ ¬ contraryLegislativeProvision

/-- O-9, s. 210.24. -/
def LocalRepresentativeSubstitution210_24
    (mayorAbsentUnableRefusesOrOfficeVacant substituteDesignatedByLocalCouncil fromLocalCouncilMembership : Prop) : Prop :=
  mayorAbsentUnableRefusesOrOfficeVacant ∧
    substituteDesignatedByLocalCouncil ∧ fromLocalCouncilMembership

/-- O-9, s. 210.25. -/
def CouncilWardenElection210_25
    (directElectionBylawApplies heldAtCouncilSittingWithinThreeMonths : Prop) : Prop :=
  ¬ directElectionBylawApplies ∧ heldAtCouncilSittingWithinThreeMonths

/-- O-9, s. 210.26. -/
def CouncilWardenMajority210_26
    (candidateIsMayorOnCouncil secretBallotAtCouncilSitting defaultThresholdApplies : Prop) (candidateVotes allocatedCouncilVotes : Nat) : Prop :=
  candidateIsMayorOnCouncil ∧
    secretBallotAtCouncilSitting ∧ defaultThresholdApplies ∧ allocatedCouncilVotes < 2 * candidateVotes ∧ candidateVotes ≤ allocatedCouncilVotes

/-- O-9, s. 210.27. -/
def MayorsReplacement210_27
    (localMayorElectedWarden replacementDesignatedByLocalCouncil fromLocalCouncilMembership : Prop) : Prop :=
  localMayorElectedWarden ∧ replacementDesignatedByLocalCouncil ∧ fromLocalCouncilMembership

/-- O-9, s. 210.28. -/
def CouncilWardenTermEnds210_28
    (successorElected resignationEffective removedByCouncil ceasedToBeConstituentMayor : Prop) : Prop :=
  successorElected ∨ resignationEffective ∨ removedByCouncil ∨ ceasedToBeConstituentMayor

/-- O-9, s. 210.29. -/
def DeputyFillsPostElectionVacancy210_29
    (wardenCeasedAsMayorAfterGeneralElection deputyValidlyOccupiesOffice newWardenElected : Prop) : Prop :=
  wardenCeasedAsMayorAfterGeneralElection ∧ deputyValidlyOccupiesOffice ∧ ¬ newWardenElected

/-- O-9, s. 210.29.1. -/
def DirectElectionBylaw210_29_1
    (anyTerritoryInMontrealCommunity inForceByMay1OfElectionYear : Prop) : Prop :=
  ¬ anyTerritoryInMontrealCommunity ∧ inForceByMay1OfElectionYear

/-- O-9, s. 210.29.2. -/
def DirectWardenElection210_29_2
    (section210_29_1BylawInForce heldInLocalGeneralElectionYear : Prop) : Prop :=
  section210_29_1BylawInForce ∧ heldInLocalGeneralElectionYear

/-- O-9, s. 210.29.2.1. -/
def ElectionFinancingRulesApply210_29_2_1
    (section210_29_1BylawInForce wardenElectionExpenseFinancing : Prop) : Prop :=
  section210_29_1BylawInForce ∧ wardenElectionExpenseFinancing

/-- O-9, s. 210.29.3. -/
def PluralityDisqualification210_29_3
    (directWardenAlreadyLocalCouncilMember didNotCeaseLocalOfficeBeforeDay31AfterOath pluralityContinues : Prop) : Prop :=
  directWardenAlreadyLocalCouncilMember ∧
    didNotCeaseLocalOfficeBeforeDay31AfterOath ∧ pluralityContinues

/-- O-9, s. 210.30. -/
def RCMConstitution210_30 (constitutedByGovernmentOrder : Prop) : Prop :=
  constitutedByGovernmentOrder

/-- O-9, s. 210.31. -/
def ConstitutionOpinion210_31 (writtenOpinionToMinister : Prop) (daysFromReceipt : Nat) : Prop :=
  writtenOpinionToMinister ∧ daysFromReceipt ≤ 45

/-- O-9, s. 210.32. -/
def ToponymyApprovalPresumed210_32
    (copyReceived sixtyDayPeriodElapsed timelyWrittenOpinion : Prop) : Prop :=
  copyReceived ∧ sixtyDayPeriodElapsed ∧ ¬ timelyWrittenOpinion

/-- O-9, s. 210.33. -/
def ConstitutionProposalNotice210_33
    (ministerRequested byClerkOfLargestLocalMunicipality inNewspaperDistributedInProposedRCM statesProposedOrderObjectionPeriodAndAddress : Prop) : Prop :=
  ministerRequested ∧
    byClerkOfLargestLocalMunicipality ∧ inNewspaperDistributedInProposedRCM ∧ statesProposedOrderObjectionPeriodAndAddress

/-- O-9, s. 210.34. -/
def ConstitutionObjection210_34
    (writtenObjectionToMinister : Prop) (daysFromPublication : Nat) : Prop :=
  writtenObjectionToMinister ∧ daysFromPublication ≤ 30

/-- O-9, s. 210.35. -/
def PublicHearingDuty210_35 (ministerRequestedCommissionHearing : Prop) : Prop :=
  ministerRequestedCommissionHearing

/-- O-9, s. 210.36. -/
def PublicHearingReport210_36
    (commissionSendsReportToMinisterAfterHearing ministerSendsCertifiedCopyToEachConcernedMunicipality : Prop) : Prop :=
  commissionSendsReportToMinisterAfterHearing ∧
    ministerSendsCertifiedCopyToEachConcernedMunicipality

/-- O-9, s. 210.37. -/
def ConstitutionReferendum210_37
    (ministerOrders selectedConstituentMunicipalities referendumUnderE2_2 ministerFixedDate statutoryQuestion : Prop) : Prop :=
  ministerOrders ∧
    selectedConstituentMunicipalities ∧ referendumUnderE2_2 ∧ ministerFixedDate ∧ statutoryQuestion

/-- O-9, s. 210.38. -/
def ConstitutingOrderTerms210_38
    (name officialTerritoryDescription firstSittingPlace firstClerkTreasurer representativesAndVotesByPopulationSegments : Prop) : Prop :=
  name ∧
    officialTerritoryDescription ∧ firstSittingPlace ∧ firstClerkTreasurer ∧ representativesAndVotesByPopulationSegments

/-- O-9, s. 210.39. -/
def ConstitutionOrderAmendment210_39
    (requestedByRCM governmentAmends representativesVotesVetoOrWardenMajority : Prop) : Prop :=
  requestedByRCM ∧ governmentAmends ∧ representativesVotesVetoOrWardenMajority

/-- O-9, s. 210.39.1. -/
def AdministrativeCommitteeAmendment210_39_1
    (coveredLegacyCommitteeClause governmentStrikesAmendsOrReplaces : Prop) : Prop :=
  coveredLegacyCommitteeClause ∧ governmentStrikesAmendsOrReplaces

/-- O-9, s. 210.40. -/
def ConstitutingOrderEffectiveDate210_40 (publicationDate : Nat) (statedDate : Option Nat) : Nat :=
  max publicationDate (statedDate.getD publicationDate)

/-- O-9, s. 210.41. -/
def ConstitutionPublicNotice210_41
    (orderPublished clerkTreasurerPublishesPromptly inNewspaperDistributedInRCM : Prop) : Prop :=
  orderPublished ∧ clerkTreasurerPublishesPromptly ∧ inNewspaperDistributedInRCM

/-- O-9, s. 210.42. -/
def FirstCouncilSittingNotice210_42
    (regionalNewspaper requiredSittingDetailsAndAgenda : Prop) (daysBeforeSitting : Nat) : Prop :=
  regionalNewspaper ∧ requiredSittingDetailsAndAgenda ∧ 3 ≤ daysBeforeSitting

/-- O-9, s. 210.43. -/
def RCMAmalgamation210_43
    (governmentOrder includesEntireCombinedTerritories : Prop) (formerRCMs : Nat) : Prop :=
  governmentOrder ∧ 2 ≤ formerRCMs ∧ includesEntireCombinedTerritories

/-- O-9, s. 210.44. -/
def AmalgamationOpinion210_44
    (coveredFormerRCM writtenOpinionToMinister : Prop) (daysFromReceipt : Nat) : Prop :=
  coveredFormerRCM ∧ writtenOpinionToMinister ∧ daysFromReceipt ≤ 60

/-- O-9, s. 210.45. -/
def FormerRCMCeases210_45 (wasAmalgamated orderInForce : Prop) : Prop :=
  wasAmalgamated ∧ orderInForce

/-- O-9, s. 210.46. -/
def RCMSuccession210_46 (resultingRCM rightObligationOrProceedingOfFormerRCM : Prop) : Prop :=
  resultingRCM ∧ rightObligationOrProceedingOfFormerRCM

/-- O-9, s. 210.47. -/
def OldRCMInstrumentContinues210_47
    (instrumentOfFormerRCM inApplicableTerritory expired objectAttained replacedOrRepealed : Prop) : Prop :=
  instrumentOfFormerRCM ∧
    inApplicableTerritory ∧ ¬ expired ∧ ¬ objectAttained ∧ ¬ replacedOrRepealed

/-- O-9, s. 210.48. -/
def FormerRCMActContinues210_48 (formerRCMActInItsTerritory remainsExpedient : Prop) : Prop :=
  formerRCMActInItsTerritory ∧ remainsExpedient

/-- O-9, s. 210.49. -/
def SuccessorFiscalDuty210_49 (formerRCMLackedBudgetOrExpenseSharesAtCommencement : Prop) : Prop :=
  formerRCMLackedBudgetOrExpenseSharesAtCommencement

/-- O-9, s. 210.50. -/
def FormerRCMStaffProtection210_50
    (becomesSuccessorEmployeeOrOfficer payAndSeniorityAndBenefitsPreserved layoffOrDismissalSolelyDueToAmalgamation : Prop) : Prop :=
  becomesSuccessorEmployeeOrOfficer ∧
    payAndSeniorityAndBenefitsPreserved ∧ ¬ layoffOrDismissalSolelyDueToAmalgamation

end QuebecLaw.MunicipalTerritory.Provisions321To360
