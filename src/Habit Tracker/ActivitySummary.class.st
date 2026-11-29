Class {
	#name : 'ActivitySummary',
	#superclass : 'Object',
	#instVars : [
		'activity',
		'total',
		'isMet',
		'progressText'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'as yet unclassified' }
ActivitySummary class >> activity: anActivity total: aNumber isMet: aBoolean progressText: aString [
    ^ self new 
        initializeActivity: anActivity 
        total: aNumber 
        isMet: aBoolean 
        progressText: aString
]

{ #category : 'initialization' }
ActivitySummary >> activity [
	^ activity
]

{ #category : 'initialization' }
ActivitySummary >> initializeActivity: anActivity total: aNumber isMet: aBoolean progressText: aString [
    activity := anActivity.
    total := aNumber.
    isMet := aBoolean.
    progressText := aString.
]

{ #category : 'initialization' }
ActivitySummary >> isMet [
	^ isMet
]

{ #category : 'initialization' }
ActivitySummary >> progressText [
	^ progressText
]

{ #category : 'initialization' }
ActivitySummary >> total [
	^ total
]
