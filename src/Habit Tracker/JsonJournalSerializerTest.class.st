Class {
	#name : 'JsonJournalSerializerTest',
	#superclass : 'TestCase',
	#instVars : [
		'serializer',
		'journal',
		'jsonString'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'running' }
JsonJournalSerializerTest >> setUp [
    | activity |
    super setUp.
    serializer := JsonJournalSerializer new.
    journal := Journal new.
    activity := Activity name: 'Running' unit: 'km' goal: (TargetGoal atLeast: 5).
    journal addActivity: activity.
    journal log: 3 activity: activity at: DateAndTime now.
    jsonString := serializer serialize: journal.
]

{ #category : 'tests' }
JsonJournalSerializerTest >> testDeserializeRestoresActivities [
    | restoredJournal restoredActivity |
    restoredJournal := serializer deserialize: jsonString.
    
    self assert: restoredJournal activities size equals: 1.
    
    restoredActivity := restoredJournal activities first.
    self assert: restoredActivity name equals: 'Running'.
]

{ #category : 'tests' }
JsonJournalSerializerTest >> testDeserializeRestoresEntries [
    | restoredJournal |
    restoredJournal := serializer deserialize: jsonString.
    
    self assert: restoredJournal entries size equals: 1.
    self assert: restoredJournal entries first amount equals: 3.
]

{ #category : 'tests' }
JsonJournalSerializerTest >> testSerializeIncludesActivityData [
    | result |
    result := serializer serialize: journal.
    self assert: (result includesSubstring: 'Running').
]

{ #category : 'tests' }
JsonJournalSerializerTest >> testSerializeProducesNonEmptyString [
    | result |
    result := serializer serialize: journal.
    self assert: result isNotEmpty.
]
