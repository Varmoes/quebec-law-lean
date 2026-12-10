namespace QuebecLaw.HistoricalPublicBargaining.Provisions001To051

/-- Applicability of the archived rule to the facts is supplied separately. -/
def underVerifiedHistoricalEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-8.2, s. 1. Core bargaining scope for Labour Code employee association with listed employers. -/
def collectiveAgreementNegotiationScope (labourCodeEmployeeAssociation labourCodeAgreement coveredEducationOrHealthEmployer : Prop) : Prop :=
  labourCodeEmployeeAssociation ∧ labourCodeAgreement ∧ coveredEducationOrHealthEmployer

/-- R-8.2, s. 25. Bargaining level determined under chapter for covered agreements. -/
def educationOrInstitutionBargainingLevel (coveredCollectiveAgreement nationalLevel localOrRegionalLevel levelAppliesUnderChapter : Prop) : Prop :=
  coveredCollectiveAgreement ∧ (nationalLevel ∨ localOrRegionalLevel) ∧ levelAppliesUnderChapter

/-- R-8.2, s. 26. Group-appointed agent bargains §44 clauses for affiliated association. -/
def affiliatedBargainingAgent (associationBelongsToGroup clauseWithinSection44 agentAppointedByGroup : Prop) : Prop :=
  associationBelongsToGroup ∧ clauseWithinSection44 ∧ agentAppointedByGroup

/-- R-8.2, s. 27. Unaffiliated association appoints agent for applicable national and local/regional clauses. -/
def unaffiliatedBargainingAgent (associationDoesNotBelongToGroup applicableClauseWithin44Or57Or58 agentAppointedByAssociation : Prop) : Prop :=
  associationDoesNotBelongToGroup ∧ applicableClauseWithin44Or57Or58 ∧ agentAppointedByAssociation

/-- R-8.2, s. 28. Existing group clauses bind new affiliates during their term. -/
def newAffiliateBoundByGroupClauses (newAffiliation section44ClausesRemainEffective groupNegotiatedAndAgreedClause : Prop) : Prop :=
  newAffiliation ∧ section44ClausesRemainEffective ∧ groupNegotiatedAndAgreedClause

/-- R-8.2, s. 29. Teachers, non-teaching professionals, and support personnel form distinct bargaining groups. -/
def educationEmployeeBargainingGroups (personnelClass : String) : Prop :=
  personnelClass ∈ ["teacher", "professional", "support"]

/-- R-8.2, s. 30. Three statutory education management bargaining committees. -/
def educationManagementNegotiatingCommittees (committeeClass : String) : Prop :=
  committeeClass ∈ ["French school service centres", "English school service centres", "colleges"]

/-- R-8.2, s. 31. Composition combines competent minister and institution group appointees. -/
def educationCommitteeComposition (appropriateMinisterAppointedMembers relevantRecognizedGroupAppointedMembers : Prop) : Prop :=
  appropriateMinisterAppointedMembers ∧ relevantRecognizedGroupAppointedMembers

/-- R-8.2, s. 32. Chair and vice-chair drawn from opposite appointment sources. -/
def educationCommitteeChairAllocation (chairFromGroupAppointees viceChairFromMinisterAppointees chairFromMinisterAppointees viceChairFromGroupAppointees : Prop) : Prop :=
  (chairFromGroupAppointees ∧ viceChairFromMinisterAppointees) ∨ (chairFromMinisterAppointees ∧ viceChairFromGroupAppointees)

/-- R-8.2, s. 33. Education committee negotiates §44 clauses within delegated and Treasury Board mandates. -/
def educationCommitteeMandate (authorityDelegatedToAppropriateMinister withinTreasuryBoardMandate clauseWithinSection44 : Prop) : Prop :=
  authorityDelegatedToAppropriateMinister ∧ withinTreasuryBoardMandate ∧ clauseWithinSection44

/-- R-8.2, s. 34. Minister, chair and vice-chair sign negotiated and agreed clauses. -/
def educationCommitteeClauseSignatures (signedByMinister signedByChair signedByViceChair : Prop) : Prop :=
  signedByMinister ∧ signedByChair ∧ signedByViceChair

/-- R-8.2, s. 35. Separate Cree and Kativik board committees with both appointment sources. -/
def creeKativikCommitteeComposition (creeOrKativikBoard ministerAndRelevantBoardAppoint : Prop) : Prop :=
  creeOrKativikBoard ∧ ministerAndRelevantBoardAppoint

/-- R-8.2, s. 36. Social affairs committee composed of both appointment sources. -/
def socialAffairsCommitteeComposition (healthMinisterAppointedMembers institutionGroupsAppointedMembers : Prop) : Prop :=
  healthMinisterAppointedMembers ∧ institutionGroupsAppointedMembers

/-- R-8.2, s. 37. Representative institution grouping by law or ministerial recognition. -/
def representativeInstitutionGroup (organizationOfInstitutions recognizedByLaw recognizedByHealthMinister : Prop) : Prop :=
  organizationOfInstitutions ∧ (recognizedByLaw ∨ recognizedByHealthMinister)

/-- R-8.2, s. 38. Opposite appointment sources for two chair roles. -/
def socialAffairsCommitteeChairAllocation (chairFromInstitutionGroups viceChairFromMinister chairFromMinister viceChairFromInstitutionGroups : Prop) : Prop :=
  (chairFromInstitutionGroups ∧ viceChairFromMinister) ∨ (chairFromMinister ∧ viceChairFromInstitutionGroups)

/-- R-8.2, s. 39. Social affairs committee negotiates within delegated mandate and §44 scope. -/
def socialAffairsCommitteeMandate (authorityDelegatedToHealthMinister withinTreasuryBoardScope clauseWithinSection44 : Prop) : Prop :=
  authorityDelegatedToHealthMinister ∧ withinTreasuryBoardScope ∧ clauseWithinSection44

/-- R-8.2, s. 41. Three required signatories for agreed clauses binding on institutions. -/
def socialAffairsClauseSignatures (signedByMinister signedByChair signedByViceChair : Prop) : Prop :=
  signedByMinister ∧ signedByChair ∧ signedByViceChair

/-- R-8.2, s. 42. Treasury Board authorizes mandates on governmental-interest matters except prescribed local/regional matters. -/
def treasuryBoardMandateScope (matterOfGovernmentInterest matterAssignedLocallyOrRegionallyBy57Or58 : Prop) : Prop :=
  matterOfGovernmentInterest ∧ ¬ matterAssignedLocallyOrRegionallyBy57Or58

/-- R-8.2, s. 43. Invitation to appropriate minister during Treasury Board negotiation deliberations. -/
def relevantMinisterMustBeInvited (deliberationsConcernSection44Or53Negotiations : Prop) : Prop :=
  deliberationsConcernSection44Or53Negotiations

/-- R-8.2, s. 44. National clauses encompass all except subjects designated local or regional. -/
def nationalClauseSubject (subjectInCollectiveAgreement designatedLocalOrRegionalSubjectUnder57Or58 : Prop) : Prop :=
  subjectInCollectiveAgreement ∧ ¬ designatedLocalOrRegionalSubjectUnder57Or58

/-- R-8.2, s. 45. Local or regional arrangements subject to §§70 and 70.1. -/
def localArrangementForNationalClause (clauseNegotiatedAndAgreedNationally arrangementCompliesWith70Or70_1 : Prop) : Prop :=
  clauseNegotiatedAndAgreedNationally ∧ arrangementCompliesWith70Or70_1

/-- R-8.2, s. 46. Mediation at either party’s request for covered national dispute except salary/scales. -/
def ministerMustAppointMediator (requestedByEitherParty nationalClauseSubject salariesOrSalaryScales : Prop) : Prop :=
  requestedByEitherParty ∧ nationalClauseSubject ∧ ¬ salariesOrSalaryScales

/-- R-8.2, s. 47. Recommendations due after default 60 days or qualifying extension. -/
def mediatorReportRequired (agreementReached : Prop) (daysSinceAppointment effectiveDeadlineDays : Nat) : Prop :=
  ¬ agreementReached ∧ 60 ≤ effectiveDeadlineDays ∧ effectiveDeadlineDays ≤ daysSinceAppointment

/-- R-8.2, s. 48. Alternative mediator makes report within deadline set by parties. -/
def alternativeMediationReportGate (partiesAgreeThirdPartyProcedure agreedDeadlineReached : Prop) : Prop :=
  partiesAgreeThirdPartyProcedure ∧ agreedDeadlineReached

/-- R-8.2, s. 49. Parties may agree to issue public joint report on covered dispute. -/
def jointNationalDisputeReport (disputeOnNationalClause partiesAgreeToJointPublicReport : Prop) : Prop :=
  disputeOnNationalClause ∧ partiesAgreeToJointPublicReport

/-- R-8.2, s. 50. Publishing party sends same-day written notice to Labour Minister. -/
def reportReleaseNoticeDuty (publicReportUnder47_48_49 sameDayWrittenNoticeToMinister : Prop) : Prop :=
  publicReportUnder47_48_49 → sameDayWrittenNoticeToMinister

/-- R-8.2, s. 51. Expired terms continue until new national clauses take effect. -/
def expiredNationalTermsContinue (isNationalClause termsExpired replacementNationalClauseInForce : Prop) : Prop :=
  isNationalClause ∧ termsExpired ∧ ¬ replacementNationalClauseInForce

end QuebecLaw.HistoricalPublicBargaining.Provisions001To051
