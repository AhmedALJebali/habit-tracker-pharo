Class {
	#name : 'Goal',
	#superclass : 'Object',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'accessing' }
Goal >> describe [
    ^ self subclassResponsibility
]

{ #category : 'testing' }
Goal >> isMetBy: aNumber [
    ^ self subclassResponsibility
]

{ #category : 'testing' }
Goal >> progressFor: aNumber [
    ^ self subclassResponsibility
]

{ #category : 'as yet unclassified' }
Goal >> requiredInputAmount [
    ^ self subclassResponsibility
]
