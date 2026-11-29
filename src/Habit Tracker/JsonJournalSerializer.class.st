Class {
	#name : 'JsonJournalSerializer',
	#superclass : 'Object',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'private' }
JsonJournalSerializer >> deserialize: aString [
	| data journal byName |
	data := NeoJSONReader fromString: aString.
	journal := Journal new.
	byName := Dictionary new.
	(data at: 'activities') do: [ :d | | activity |
		activity := Activity
			name: (d at: 'name')
			unit: (d at: 'unit')
			goal: (self goalFrom: (d at: 'goal')).
		byName at: activity name put: activity.
		journal addActivity: activity ].
	(data at: 'entries') do: [ :d |
		journal addEntry: (LogEntry
			activity: (byName at: (d at: 'activity'))
			timestamp: (DateAndTime fromString: (d at: 'timestamp'))
			amount: (d at: 'amount')) ].
	^ journal
]

{ #category : 'as yet unclassified' }
JsonJournalSerializer >> dictionaryForGoal: aGoal [
    ^ (aGoal class = CompletionGoal)
        ifTrue: [ 
            Dictionary new 
                at: 'type' put: 'completion'; 
                yourself ]
        ifFalse: [ 
            Dictionary new
                at: 'type' put: 'target';
                at: 'comparison' put: aGoal comparison asString;
                at: 'target' put: aGoal target;
                yourself ]
]

{ #category : 'as yet unclassified' }
JsonJournalSerializer >> goalFrom: aDictionary [
	| target |
	(aDictionary at: 'type') = 'completion' ifTrue: [ ^ CompletionGoal new ].
	target := aDictionary at: 'target'.
	(aDictionary at: 'comparison') = 'atLeast' ifTrue: [ ^ TargetGoal atLeast: target ].
	(aDictionary at: 'comparison') = 'atMost' ifTrue: [ ^ TargetGoal atMost: target ].
	^ TargetGoal exactly: target
]

{ #category : 'private' }
JsonJournalSerializer >> serialize: aJournal [
	^ NeoJSONWriter toStringPretty: (Dictionary new
		at: 'activities' put: (aJournal activities collect: [ :a |
			Dictionary new
				at: 'name' put: a name;
				at: 'unit' put: a unit;
				at: 'goal' put: (self dictionaryForGoal: a goal);
				yourself ]);
		at: 'entries' put: (aJournal entries collect: [ :e |
			Dictionary new
				at: 'activity' put: e activity name;
				at: 'timestamp' put: e timestamp printString;
				at: 'amount' put: e amount;
				yourself ]);
		yourself)
]
