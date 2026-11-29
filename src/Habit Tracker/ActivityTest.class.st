Class {
	#name : 'ActivityTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
ActivityTest >> testActivityCalculations [
    | goal activity entry1 entry2 entries |
    goal := TargetGoal atLeast: 10.
    activity := Activity name: 'Reading' unit: 'pages' goal: goal.
    entry1 := LogEntry activity: activity timestamp: DateAndTime now amount: 4.
    entry2 := LogEntry activity: activity timestamp: DateAndTime now amount: 7.
    entries := OrderedCollection with: entry1 with: entry2.
    self assert: (activity totalIn: entries) equals: 11.
    self assert: (activity isMetIn: entries).
    self assert: (activity progressTextIn: entries) equals: '11 pages (At least 10)'.
]

{ #category : 'tests' }
ActivityTest >> testActivityInitialization [
	| goal activity |
 
    goal := TargetGoal atLeast: 5.
    activity := Activity name: 'Running' unit: 'km' goal: goal.
    self assert: activity name equals: 'Running'.
    self assert: activity unit equals: 'km'.
    self assert: activity goal equals: goal.
]
