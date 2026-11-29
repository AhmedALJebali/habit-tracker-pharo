Class {
	#name : 'ComparisonTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
ComparisonTest >> testAtLeast [
	| comparison |
	comparison := Comparison atLeast.
	self assert: (comparison test: 5 expected: 3).
   self assert: (comparison test: 3 expected: 3).
   self deny: (comparison test: 2 expected: 3).
	
]

{ #category : 'tests' }
ComparisonTest >> testAtMost [
	| comparison |
	comparison := Comparison atMost.
	self deny: (comparison test: 5 expected: 3).
   self assert: (comparison test: 3 expected: 3).
   self assert: (comparison test: 2 expected: 3).
]

{ #category : 'tests' }
ComparisonTest >> testExactly [
	| comparison |
	comparison := Comparison exactly.
	self deny: (comparison test: 5 expected: 3).
   self assert: (comparison test: 3 expected: 3).
   self deny: (comparison test: 2 expected: 3).
]
