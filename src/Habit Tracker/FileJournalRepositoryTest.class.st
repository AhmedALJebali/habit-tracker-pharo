Class {
	#name : 'FileJournalRepositoryTest',
	#superclass : 'TestCase',
	#instVars : [
		'memoryFileSystem',
		'repository',
		'journal',
		'file'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'running' }
FileJournalRepositoryTest >> setUp [
    super setUp.
    memoryFileSystem := FileSystem memory.
    repository := FileJournalRepository new.
    journal := Journal new.
    journal addActivity: (Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new).
    file := memoryFileSystem root / 'test_journal.json'.
]

{ #category : 'tests' }
FileJournalRepositoryTest >> testLoadRestoresJournalFromDisk [
    | jsonString restoredJournal |
    jsonString := JsonJournalSerializer new serialize: journal.
    file writeStreamDo: [ :stream | stream nextPutAll: jsonString ].

    restoredJournal := repository loadFrom: file.
    self assert: restoredJournal activities size equals: 1.
    self assert: restoredJournal activities first name equals: 'Reading'.
]

{ #category : 'tests' }
FileJournalRepositoryTest >> testSaveCreatesFileOnDisk [
    repository save: journal to: file.
    self assert: file exists.
]

{ #category : 'tests' }
FileJournalRepositoryTest >> testSaveWritesContentToFile [
    repository save: journal to: file.
    self assert: file contents isNotEmpty.
]
