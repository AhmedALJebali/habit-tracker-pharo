Class {
	#name : 'LogEntryTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
LogEntryTest >> testLogEntryInitializationAndDate [
    | activity timestamp entry |
    activity := Activity name: 'Running' unit: 'km' goal: CompletionGoal new.
    timestamp := DateAndTime year: 2026 month: 10 day: 7 hour: 14 minute: 30.
    entry := LogEntry activity: activity timestamp: timestamp amount: 5.
    self assert: entry activity equals: activity.
    self assert: entry timestamp equals: timestamp.
    self assert: entry amount equals: 5.
    self assert: entry date equals: (Date year: 2026 month: 10 day: 7).
]
