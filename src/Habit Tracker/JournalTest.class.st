Class {
	#name : 'JournalTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
JournalTest >> testAddActivity [
    | journal activity |
    journal := Journal new.
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    
    journal addActivity: activity.
    
    self assert: journal activities size equals: 1.
    self assert: (journal activities includes: activity).
]

{ #category : 'tests' }
JournalTest >> testEntriesForActivityOnDate [
    | journal activity1 activity2 date timestamp |
    journal := Journal new.
    activity1 := Activity name: 'Running' unit: 'km' goal: CompletionGoal new.
    activity2 := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    
    date := Date year: 2026 month: 10 day: 7.
    timestamp := DateAndTime year: 2026 month: 10 day: 7 hour: 8 minute: 0.
    
    journal log: 5 activity: activity1 at: timestamp.
    journal log: 20 activity: activity2 at: timestamp.
    
    self assert: (journal entriesFor: activity1 on: date) size equals: 1.
    self assert: (journal entriesFor: activity1 on: date) first amount equals: 5.
]

{ #category : 'tests' }
JournalTest >> testEntriesOnDate [
    | journal activity date1 date2 timestamp1 timestamp2 |
    journal := Journal new.
    activity := Activity name: 'Running' unit: 'km' goal: CompletionGoal new.
    date1 := Date year: 2026 month: 10 day: 7.
    date2 := Date year: 2026 month: 10 day: 8.
    timestamp1 := DateAndTime year: 2026 month: 10 day: 7 hour: 8 minute: 0.
    timestamp2 := DateAndTime year: 2026 month: 10 day: 8 hour: 9 minute: 0.
    journal log: 5 activity: activity at: timestamp1.
    journal log: 10 activity: activity at: timestamp2.
    self assert: (journal entriesOn: date1) size equals: 1.
    self assert: (journal entriesOn: date2) size equals: 1.
]

{ #category : 'tests' }
JournalTest >> testIsMetOnDate [
    | journal activity goal timestamp |
    journal := Journal new.
 
    goal := CompletionGoal new.
    activity := Activity name: 'Meditation' unit: 'mins' goal: goal.
    journal addActivity: activity.
    timestamp := DateAndTime year: 2026 month: 10 day: 7 hour: 10 minute: 0.
    self deny: (journal isMet: activity on: timestamp asDate).
    journal log: 1 activity: activity at: timestamp.
    self assert: (journal isMet: activity on: timestamp asDate).
]

{ #category : 'tests' }
JournalTest >> testJournalStartsEmpty [
    | journal |
    journal := Journal new.
    self assert: journal activities isEmpty.
    self assert: journal entries isEmpty.
]

{ #category : 'tests' }
JournalTest >> testLogAndManageEntries [
	| journal activity timestamp entry |
    
    journal := Journal new.
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    timestamp := DateAndTime now.

    journal log: 10 activity: activity at: timestamp.
    
    self assert: journal entries size equals: 1.
    self assert: journal entries first amount equals: 10.
    self assert: journal entries first activity equals: activity.
    
    entry := journal entries first.
    journal removeEntry: entry.
    self assert: journal entries isEmpty.
    
    journal addEntry: entry.
    self assert: journal entries size equals: 1.
]

{ #category : 'tests' }
JournalTest >> testLogEntry [
    | journal activity timestamp |
    journal := Journal new.
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    timestamp := DateAndTime now.
    
    journal log: 10 activity: activity at: timestamp.
    
    self assert: journal entries size equals: 1.
    self assert: journal entries first amount equals: 10.
    self assert: journal entries first activity equals: activity.
]

{ #category : 'tests' }
JournalTest >> testRemoveActivity [
    | journal activity |
    journal := Journal new.
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    
    journal addActivity: activity.
    journal removeActivity: activity.
    
    self assert: journal activities isEmpty.
]

{ #category : 'tests' }
JournalTest >> testStreakFor [
    | journal activity today yesterday |
    journal := Journal new.
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    journal addActivity: activity.
    today := Date today.
    yesterday := today addDays: -1.
    self assert: (journal streakFor: activity) equals: 0.
    journal log: 1 activity: activity at: (yesterday asDateAndTime).
    journal log: 1 activity: activity at: (today asDateAndTime).
    self assert: (journal streakFor: activity) equals: 2.
]
