namespace QuebecLaw.PublicEducation.Provisions601To650

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 392. Thirty-day notice and circulation for covered by-laws, with delegation exception. -/
def coveredBylawAdoptionNotice (c : Context) (procedureRequired delegatedBoardFunctionsOrPowers noticeListsObjectDayAndExaminationPlace draftsSentToAllBoardsAndParentsCommittee : Prop) (publicNoticeDays draftDistributionDays : Nat) : Prop :=
  c.sectionApplies "392" ∧
    (procedureRequired ∧ ¬ delegatedBoardFunctionsOrPowers → 30 ≤ publicNoticeDays ∧ 30 ≤ draftDistributionDays ∧ noticeListsObjectDayAndExaminationPlace ∧ draftsSentToAllBoardsAndParentsCommittee)

/-- Section 393. Thirty-day notice and circulation for resolutions to apply for a Government order. -/
def governmentOrderResolutionNotice (c : Context) (authorizesGovernmentOrderApplication noticeListsObjectAndDay draftsSentToAllBoardsAndParentsCommittee : Prop) (publicNoticeDays draftDistributionDays : Nat) : Prop :=
  c.sectionApplies "393" ∧
    (authorizesGovernmentOrderApplication → 30 ≤ publicNoticeDays ∧ 30 ≤ draftDistributionDays ∧ noticeListsObjectAndDay ∧ draftsSentToAllBoardsAndParentsCommittee)

/-- Section 394. Commencement on public notice of adoption or later indicated date. -/
def bylawCommencementDate (c : Context) (noticeOfAdoptionPublished : Prop) (publicationDate : Nat) (indicatedDate : Option Nat) (effectiveDate : Nat) : Prop :=
  c.sectionApplies "394" ∧
    (noticeOfAdoptionPublished ∧ effectiveDate = max publicationDate (indicatedDate.getD publicationDate))

/-- Section 395. Prompt delivery of true copies by the secretary general. -/
def transmitTrueBylawCopies (c : Context) (secretaryGeneralSentWithoutDelay allGoverningBoards parentsCommittee trueCopies : Prop) : Prop :=
  c.sectionApplies "395" ∧
    (secretaryGeneralSentWithoutDelay ∧ allGoverningBoards ∧ parentsCommittee ∧ trueCopies)

/-- Section 396. Registration at head office and dual registry-entry signatures. -/
def recordBylawAtHeadOffice (c : Context) (registeredAtHeadOffice chairSigned secretaryGeneralSigned : Prop) : Prop :=
  c.sectionApplies "396" ∧
    (registeredAtHeadOffice ∧ chairSigned ∧ secretaryGeneralSigned)

/-- Section 397. Posting at all schools and centres, and publication in at least one newspaper circulated in the territory. -/
def publishPublicNotice (c : Context) (postedAtEachSchoolAndCentre publishedInTerritorialNewspaper : Prop) : Prop :=
  c.sectionApplies "397" ∧
    (postedAtEachSchoolAndCentre ∧ publishedInTerritorialNewspaper)

/-- Section 398. Object statement and applicable deadline or prompt-publication fallback. -/
def publicNoticeContentAndTiming (c : Context) (indicatesObject specificDeadline appliesWithinDeadline publishedAsSoonAsPossible : Prop) : Prop :=
  c.sectionApplies "398" ∧
    (indicatesObject ∧ ((specificDeadline ∧ appliesWithinDeadline) ∨ (¬ specificDeadline ∧ publishedAsSoonAsPossible)))

/-- Section 399. Committee jurisdiction over assigned matters and agreed service to other centres. -/
def montrealCommitteeJurisdiction (c : Context) (assignedMatter centreWhollyOrPartlyOnIsland serviceAgreementWithOtherCentre : Prop) : Prop :=
  c.sectionApplies "399" ∧
    (assignedMatter ∧ (centreWhollyOrPartlyOnIsland ∨ serviceAgreementWithOtherCentre))

/-- Section 400. Statutory status as a legal person established in the public interest. -/
def montrealCommitteeLegalStatus (c : Context) (legalPerson establishedInPublicInterest : Prop) : Prop :=
  c.sectionApplies "400" ∧
    (legalPerson ∧ establishedInPublicInterest)

end QuebecLaw.PublicEducation.Provisions601To650
