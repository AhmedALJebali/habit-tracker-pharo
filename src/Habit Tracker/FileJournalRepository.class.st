Class {
	#name : 'FileJournalRepository',
	#superclass : 'Object',
	#instVars : [
		'serializer'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'initialization' }
FileJournalRepository >> initialize [
    super initialize.
    serializer := JsonJournalSerializer new.
]

{ #category : 'as yet unclassified' }
FileJournalRepository >> loadFrom: aFileReference [
    | jsonString |
    jsonString := aFileReference contents.
    ^ serializer deserialize: jsonString.
]

{ #category : 'as yet unclassified' }
FileJournalRepository >> save: aJournal to: aFileReference [
    | jsonString |
    jsonString := serializer serialize: aJournal.
    
    aFileReference ensureDelete.
    aFileReference writeStreamDo: [ :stream | 
        stream nextPutAll: jsonString 
    ].
]
