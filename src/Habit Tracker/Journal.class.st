Class {
	#name : 'Journal',
	#superclass : 'Object',
	#instVars : [
		'activities',
		'entries',
		'announcer'
	],
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'initialization' }
Journal >> activities [
	^ activities
]

{ #category : 'initialization' }
Journal >> addActivity: anActivity [
    activities add: anActivity.
    self announce: #activityAdded
]

{ #category : 'initialization' }
Journal >> addEntry: aLogEntry [
    entries add: aLogEntry.
	 self announce: #entryAdded
]

{ #category : 'accessing' }
Journal >> announce: aChangeType [
    self announcer announce: (JournalChanged new
        journal: self;
        changeType: aChangeType;
        yourself)
]

{ #category : 'accessing' }
Journal >> announcer [
    ^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : 'initialization' }
Journal >> entries [
	^ entries
]

{ #category : 'initialization' }
Journal >> entriesFor: anActivity on: aDate [
    ^ entries select: [ :eachEntry | 
        (eachEntry activity = anActivity) and: [ eachEntry date = aDate ] 
    ]
]

{ #category : 'initialization' }
Journal >> entriesOn: aDate [
    ^ entries select: [ :eachEntry | eachEntry date = aDate ]
]

{ #category : 'initialization' }
Journal >> initialize [
    super initialize.
    activities := OrderedCollection new.
    entries := OrderedCollection new.
]

{ #category : 'initialization' }
Journal >> isMet: anActivity on: aDate [
    | activityEntries |
    activityEntries := self entriesFor: anActivity on: aDate.
    ^ anActivity isMetIn: activityEntries
]

{ #category : 'initialization' }
Journal >> log: anAmount activity: anActivity at: aDateAndTime [
    | newEntry |
    newEntry := LogEntry activity: anActivity timestamp: aDateAndTime amount: anAmount.
    self addEntry: newEntry.
    self announce: #entryAdded

]

{ #category : 'initialization' }
Journal >> removeActivity: anActivity [
	activities remove: anActivity ifAbsent: [ ^ self ].
	entries removeAllSuchThat: [ :e | e activity == anActivity ].
	self announce: #activityRemoved
]

{ #category : 'initialization' }
Journal >> removeEntry: aLogEntry [
    entries remove: aLogEntry ifAbsent: [ "Do nothing" ].
    self announce: #entryRemoved
]

{ #category : 'initialization' }
Journal >> streakFor: anActivity [
    | currentDate streak |
    currentDate := Date today.
    streak := 0.
    [ (self isMet: anActivity on: currentDate) ] whileTrue: [
        streak := streak + 1.
        currentDate := currentDate addDays: -1.
    ].

    ^ streak
]

{ #category : 'as yet unclassified' }
Journal >> summaryOn: aDate [
    ^ activities collect: [ :eachActivity |
        | activityEntries |

        activityEntries := self entriesFor: eachActivity on: aDate.
        
        ActivitySummary 
            activity: eachActivity
            total: (eachActivity totalIn: activityEntries)
            isMet: (eachActivity isMetIn: activityEntries)
            progressText: (eachActivity progressTextIn: activityEntries)
    ].
]
