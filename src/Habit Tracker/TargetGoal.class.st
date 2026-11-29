Class {
	#name : 'TargetGoal',
	#superclass : 'Goal',
	#instVars : [
		'target',
		'comparison'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'accessing' }
TargetGoal class >> atLeast: aNumber [
    ^ self new setTarget: aNumber comparison: Comparison atLeast.
]

{ #category : 'accessing' }
TargetGoal class >> atMost: aNumber [
    ^ self new setTarget: aNumber comparison: Comparison atMost.
]

{ #category : 'as yet unclassified' }
TargetGoal class >> exactly: aNumber [
    ^ self new setTarget: aNumber comparison: Comparison exactly.
]

{ #category : 'accessing' }
TargetGoal >> comparison [
	^ comparison
]

{ #category : 'accessing' }
TargetGoal >> describe [
	^ comparison name, ' ', target asString
]

{ #category : 'testing' }
TargetGoal >> isMetBy: aNumber [
    ^ comparison test: aNumber expected: target.
]

{ #category : 'accessing' }
TargetGoal >> progressFor: aNumber [

    comparison name = 'At most' ifTrue: [ 
        ^ (self isMetBy: aNumber) 
            ifTrue: [ 1.0 ] 
            ifFalse: [ 0.0 ] 
    ].


    (self isMetBy: aNumber) ifTrue: [ ^ 1.0 ].

   
    ^ (aNumber / target asFloat) min: 1.0
]

{ #category : 'as yet unclassified' }
TargetGoal >> requiredInputAmount [
    ^ nil
]

{ #category : 'initialization' }
TargetGoal >> setTarget: aNumber comparison: aComparison [
	target := aNumber.
   comparison := aComparison.
]

{ #category : 'accessing' }
TargetGoal >> target [
	^ target
]
