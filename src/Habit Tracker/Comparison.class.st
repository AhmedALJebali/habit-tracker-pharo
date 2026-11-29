Class {
	#name : 'Comparison',
	#superclass : 'Object',
	#instVars : [
		'evaluationBlock',
		'name'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'accessing' }
Comparison class >> atLeast [
	^ self new evaluationBlock: [ :actual :expected | actual >= expected ] ;
	name: 'At least'.
]

{ #category : 'accessing' }
Comparison class >> atMost [
    ^ self new 
        evaluationBlock: [ :actual :expected | actual <= expected ];
        name: 'At most'.
]

{ #category : 'accessing' }
Comparison class >> exactly [
    ^ self new 
        evaluationBlock: [ :actual :expected | actual = expected ];
        name: 'Exactly'.
]

{ #category : 'as yet unclassified' }
Comparison >> evaluationBlock: aBlock [
    evaluationBlock := aBlock.
]

{ #category : 'as yet unclassified' }
Comparison >> name [
	^ name.
]

{ #category : 'as yet unclassified' }
Comparison >> name: aString [ 
	name := aString
]

{ #category : 'as yet unclassified' }
Comparison >> test: actualNumber expected: expectedNumber [
    ^ evaluationBlock value: actualNumber value: expectedNumber
]
