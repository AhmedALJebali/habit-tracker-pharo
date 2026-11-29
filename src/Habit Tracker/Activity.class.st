Class {
	#name : 'Activity',
	#superclass : 'Object',
	#instVars : [
		'name',
		'unit',
		'goal'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'as yet unclassified' }
Activity class >> name: aNameString unit: aUnitString goal: aGoal [
    ^ self new setName: aNameString unit: aUnitString goal: aGoal
]

{ #category : 'initialization' }
Activity >> goal [
	^ goal
]

{ #category : 'initialization' }
Activity >> isMetIn: entries [
    | total |
    total := self totalIn: entries.
    ^ goal isMetBy: total
]

{ #category : 'initialization' }
Activity >> name [
	^ name
]

{ #category : 'initialization' }
Activity >> progressTextIn: entries [
    | total |
    total := self totalIn: entries.
    ^ total asString , ' ' , unit , ' (' , goal describe , ')'
]

{ #category : 'initialization' }
Activity >> setName: aNameString unit: aUnitString goal: aGoal [
    name := aNameString.
    unit := aUnitString.
    goal := aGoal.
]

{ #category : 'initialization' }
Activity >> totalIn: entries [ 
	^ entries inject: 0 into: [ :sum :eachEntry | sum + eachEntry amount ]
]

{ #category : 'initialization' }
Activity >> unit [
	^ unit
]
