import QuebecLaw.Interpretation.ApplicationAndCommencement

open QuebecLaw.Interpretation

example : section1Applies true true = false := rfl
example : section5CommencementDay 10 none = 40 := rfl
example : section5CommencementDay 10 (some 12) = 12 := rfl
example : section6DisallowanceTakesEffect true .messageToNationalAssembly 42 = some 42 := rfl
example : section6DisallowanceTakesEffect false .proclamation 42 = none := rfl
example : section7SameSessionDoesNotBarChange true true = true := rfl
example : section8PriorProvisionRemainsInForce true false = true := rfl
example : section9EarlierEnactmentRevives true false = false := rfl
example : section10ReproducedProvisionChange true .amendment = some .amendment := rfl
