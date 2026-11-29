Class {
	#name : 'CompletionGoal',
	#superclass : 'Goal',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'accessing' }
CompletionGoal >> describe [
    ^ 'Complete the activity'
]

{ #category : 'testing' }
CompletionGoal >> isMetBy: aNumber [
    ^ aNumber > 0
]

{ #category : 'testing' }
CompletionGoal >> progressFor: aNumber [
    (self isMetBy: aNumber) 
        ifTrue: [ ^ 1.0 ]
        ifFalse: [ ^ 0.0 ].
]

{ #category : 'as yet unclassified' }
CompletionGoal >> requiredInputAmount [
    ^ 1
]
