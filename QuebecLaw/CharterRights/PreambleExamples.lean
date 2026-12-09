import QuebecLaw.CharterRights.Preamble

open QuebecLaw.CharterRights

example : preamblePrinciples.length = 8 := rfl
example : PreamblePrinciple.equalWorthDignityAndProtection ∈ preamblePrinciples := by decide
example : PreamblePrinciple.quebecIntegrationModelDistinctFromCanadianMulticulturalism ∈
    preamblePrinciples := by decide
