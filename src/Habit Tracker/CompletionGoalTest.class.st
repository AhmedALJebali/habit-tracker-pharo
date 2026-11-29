Class {
	#name : 'CompletionGoalTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
CompletionGoalTest >> testCompletionGoalIsMetByAnyAmount [
    | goal |
    goal := CompletionGoal new.
    
    "If we log an amount greater than 0, it should be met"
    self assert: (goal isMetBy: 1).
    self assert: (goal isMetBy: 5.5).
    
    "If we log 0, it is not met"
    self deny: (goal isMetBy: 0).
]
