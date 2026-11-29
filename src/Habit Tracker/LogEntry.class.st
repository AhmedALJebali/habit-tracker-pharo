Class {
	#name : 'LogEntry',
	#superclass : 'Object',
	#instVars : [
		'activity',
		'timestamp',
		'amount'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'as yet unclassified' }
LogEntry class >> activity: anActivity timestamp: aDateAndTime amount: aNumber [
    ^ self new initializeActivity: anActivity timestamp: aDateAndTime amount: aNumber
]

{ #category : 'initialization' }
LogEntry >> activity [
	^ activity
]

{ #category : 'initialization' }
LogEntry >> amount [
	^ amount
]

{ #category : 'initialization' }
LogEntry >> date [
	^ timestamp asDate
]

{ #category : 'initialization' }
LogEntry >> initializeActivity: anActivity timestamp: aDateAndTime amount: aNumber [
    activity := anActivity.
    timestamp := aDateAndTime.
    amount := aNumber.
]

{ #category : 'initialization' }
LogEntry >> timestamp [
	^ timestamp
]
