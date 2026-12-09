import QuebecLaw.ResidentialLease.MobileHomeSiteLease

namespace QuebecLaw.ResidentialLease

example : article1996SiteObligationsMet true true = true := rfl
example : article1996SiteObligationsMet false true = false := rfl
example : article1996SiteObligationsMet true false = false := rfl

example : article1997MoveRequirementBarred true = true := rfl
example : article1997MoveRequirementBarred false = false := rfl

example : (MobileHomeLessorRestrictions.mk false false false false).violatesArticle1998 =
    false := rfl
example : (MobileHomeLessorRestrictions.mk true false false false).violatesArticle1998 =
    true := rfl
example : (MobileHomeLessorRestrictions.mk false true false false).violatesArticle1998 =
    true := rfl
example : (MobileHomeLessorRestrictions.mk false false true false).violatesArticle1998 =
    true := rfl
example : (MobileHomeLessorRestrictions.mk false false false true).violatesArticle1998 =
    true := rfl
example : article1998AlienationNoticeObligationMet false false = true := rfl
example : article1998AlienationNoticeObligationMet true false = false := rfl
example : article1998AlienationNoticeObligationMet true true = true := rfl

example : article1999MoneyDemandBarred true false = true := rfl
example : article1999MoneyDemandBarred true true = false := rfl
example : article1999MoneyDemandBarred false false = false := rfl

example : article2000AcquirerBecomesSiteLessee true = false := rfl
example : article2000AcquirerBecomesSiteLessee false = true := rfl

end QuebecLaw.ResidentialLease
