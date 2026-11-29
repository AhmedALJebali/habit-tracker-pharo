Class {
	#name : 'TargetGoalTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
TargetGoalTest >> testDescribe [
    self assert: (TargetGoal atLeast: 5) describe equals: 'At least 5'.
    self assert: (TargetGoal atMost: 2000) describe equals: 'At most 2000'.
    self assert: (TargetGoal exactly: 10) describe equals: 'Exactly 10'.
]

{ #category : 'tests' }
TargetGoalTest >> testProgressFor [
    | goalAtLeast goalAtMost |
   
    goalAtLeast := TargetGoal atLeast: 10.
    self assert: (goalAtLeast progressFor: 5) equals: 0.5.
    self assert: (goalAtLeast progressFor: 10) equals: 1.0.
    self assert: (goalAtLeast progressFor: 15) equals: 1.0.
   
    goalAtMost := TargetGoal atMost: 2000.
    self assert: (goalAtMost progressFor: 1500) equals: 1.0. 
    self assert: (goalAtMost progressFor: 2500) equals: 0.0.
]

{ #category : 'tests' }
TargetGoalTest >> testTargetGoalAtLeast [
    | goal |
     goal := TargetGoal atLeast: 1000.
     self assert:(goal isMetBy: 1000).
     self assert:(goal isMetBy: 2500).
     self deny:(goal isMetBy: 500).

]

{ #category : 'tests' }
TargetGoalTest >> testTargetGoalAtMost [
    | goal |
     goal := TargetGoal atMost: 1000.
     self assert:(goal isMetBy: 500).
     self deny:(goal isMetBy: 2500).
     self assert:(goal isMetBy: 1000).

]

{ #category : 'tests' }
TargetGoalTest >> testTargetGoalExactly [
    | goal |
     goal := TargetGoal exactly: 1000.
     self assert:(goal isMetBy: 1000).
     self deny:(goal isMetBy: 2500).
     self deny:(goal isMetBy: 500).

]
