Class {
	#name : 'JournalChanged',
	#superclass : 'Announcement',
	#instVars : [
		'journal',
		'changeType'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'accessing' }
JournalChanged >> changeType [ 
    ^ changeType
]

{ #category : 'accessing' }
JournalChanged >> changeType: aSymbol [ 
    changeType := aSymbol
]

{ #category : 'accessing' }
JournalChanged >> journal [ 
    ^ journal
]

{ #category : 'accessing' }
JournalChanged >> journal: aJournal [ 
    journal := aJournal
]
