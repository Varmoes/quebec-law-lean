namespace QuebecLaw.Police.OathsAndRepealSchedule

/-- Schedule A commits the office holder to allegiance and performance consistent
with the Code of ethics of Québec police officers. -/
def officeOathPerformanceComplies (loyal allegiance honest fair conformsToPoliceEthicsCode :
    Bool) : Bool :=
  loyal && allegiance && honest && fair && conformsToPoliceEthicsCode

def officeOathBenefitPermitted (considerationForCoveredPurchaseOrExchange
    salaryOrAuthorizedByLawOrApplicableInstrument : Bool) : Bool :=
  !considerationForCoveredPurchaseOrExchange || salaryOrAuthorizedByLawOrApplicableInstrument

/-- Schedule B addresses information obtained in the performance of duties. -/
def discretionOathDisclosurePermitted (learnedInDuties dulyAuthorized : Bool) : Bool :=
  !learnedInDuties || dulyAuthorized

/-- Schedule D concerns the performance and compensation of the designated offices. -/
def scheduleDOathPerformanceComplies (honest impartial fair : Bool) : Bool :=
  honest && impartial && fair

def scheduleDOathBenefitPermitted (benefitForPerformanceOfDuties allowedByLaw : Bool) : Bool :=
  !benefitForPerformanceOfDuties || allowedByLaw

/-- The target is the April 1, 2001 version of chapter 12 of the statutes of
2000. The revised chapter's commencement triggers the repeal. -/
def initialRepealApplies (sectionOfHistoricalVersion revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  sectionOfHistoricalVersion && revisedChapterCommenced && sectionNumber ≠ 358

end QuebecLaw.Police.OathsAndRepealSchedule
