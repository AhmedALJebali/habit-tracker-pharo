Class {
	#name : 'HabitTrackerPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'journal',
		'repository',
		'file',
		'summaries',
		'habitsList',
		'detailsText',
		'logButton',
		'addButton',
		'removeButton',
		'saveButton',
		'loadButton'
	],
	#category : 'HabitTracker-UI',
	#package : 'HabitTracker-UI'
}

{ #category : 'instance creation' }
HabitTrackerPresenter class >> open [
   	^ (self on: Journal new) open
]

{ #category : 'adding' }
HabitTrackerPresenter >> addActivity [
	| name unit goal |
	name := self askNonEmptyString: 'Activity name (e.g., Reading):'.
	name ifNil: [ ^ self ].
	(summaries anySatisfy: [ :s | s activity name sameAs: name ]) ifTrue: [
		^ UIManager default alert: 'An activity named "', name, '" already exists.' ].
	unit := self askNonEmptyString: 'Unit (e.g., pages, minutes, liters):'.
	unit ifNil: [ ^ self ].
	goal := self askGoal.
	goal ifNil: [ ^ self ].
	journal addActivity: (Activity name: name unit: unit goal: goal).
	self selectActivityNamed: name
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> askAmount [
    | input |
    input := UIManager default request: 'Enter amount logged:'.
    
    input ifNil: [ ^ nil ].
   
    ^ input asNumber
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> askGoal [
	| type target comparison |
	type := UIManager default
		chooseFrom: #('Target Goal (e.g., at least 30 mins)' 'Completion Goal (just check it off)')
		title: 'Select goal type'.
	type = 0 ifTrue: [ ^ nil ].
	type = 2 ifTrue: [ ^ CompletionGoal new ].
	target := self askNumber: 'Target amount (number):'.
	target ifNil: [ ^ nil ].
	comparison := UIManager default
		chooseFrom: #('At least' 'At most' 'Exactly')
		title: 'Comparison?'.
	comparison = 0 ifTrue: [ ^ nil ].
	comparison = 1 ifTrue: [ ^ TargetGoal atLeast: target ].
	comparison = 2 ifTrue: [ ^ TargetGoal atMost: target ].
	^ TargetGoal exactly: target
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> askNonEmptyString: aPrompt [

	^ (UIManager default request: aPrompt) ifNotNil: [ :a | a trimBoth ifEmpty: [ nil ] ]
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> askNumber: aPrompt [

	| text number |
	text := UIManager default request: aPrompt.
	text ifNil: [ ^ nil ].
	number := text trimBoth asNumber.
	(number isNil or: [ number < 0 ]) ifTrue: [
			UIManager default alert: 'Please enter a valid non-negative number.'.
			^ nil ].
	^ number
]

{ #category : 'initialization' }
HabitTrackerPresenter >> connectPresenters [
	habitsList whenSelectionChangedDo: [
    self updateButtonStates.
    self refreshDetails ].
	logButton action: [ self logForSelected ].
	addButton action: [ self addActivity ].
	removeButton action: [ self removeSelected ].
	saveButton action: [ self saveJournal ].
	loadButton action: [ self loadJournal ]
]

{ #category : 'layout' }
HabitTrackerPresenter >> defaultLayout [
    ^ SpBoxLayout newTopToBottom
        add: (SpBoxLayout newLeftToRight
            add: #habitsList width: 200;
            add: #detailsText;
            yourself);
        add: (SpBoxLayout newLeftToRight
            add: #logButton; add: #addButton; add: #removeButton; add: #saveButton; add: #loadButton;
            yourself) height: 30;
        yourself
]

{ #category : 'initialization' }
HabitTrackerPresenter >> initializePresenters [
	habitsList := self newList
		display: [ :s | (s isMet ifTrue: [ '✔ ' ] ifFalse: [ '✘ ' ]), s activity name ];
		yourself.
	detailsText := self newText
		beNotEditable;
		text: 'Select an activity to view details...';
		yourself.
	logButton := self newButton label: 'Log Habit'; yourself.
	addButton := self newButton label: 'Add Activity'; yourself.
	removeButton := self newButton label: 'Remove'; yourself.
	saveButton := self newButton label: 'Save'; yourself.
	loadButton := self newButton label: 'Load'; yourself.
	self refreshList
]

{ #category : 'initialization' }
HabitTrackerPresenter >> initializeWindow: aWindowPresenter [
    aWindowPresenter 
        title: 'Habit Tracker — ', Date today yyyymmdd;
        initialExtent: 700 @ 400;
		  whenClosedDo: [ journal announcer unsubscribe: self ]
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> loadJournal [
	| newJournal |
	file exists ifFalse: [
		^ UIManager default alert: 'No saved journal found at ', file fullName ].
	newJournal := [ repository loadFrom: file ]
		on: Error
		do: [ :e | UIManager default alert: 'Could not load: ', e description. ^ self ].
	newJournal ifNil: [ ^ self ].
	journal announcer unsubscribe: self.
	journal := newJournal.
	journal announcer when: JournalChanged send: #onJournalChanged: to: self.
	habitsList unselectAll.
	self refreshList.
	self refreshDetails
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> logForSelected [
	| summary amount |
	summary := habitsList selectedItem ifNil: [ ^ self ].
	amount := summary activity goal requiredInputAmount
		ifNil: [ self askNumber: 'Amount (', summary activity unit, '):' ].
	(amount isNil or: [ amount <= 0 ]) ifTrue: [ ^ self ].
	journal log: amount activity: summary activity at: DateAndTime now
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> onJournalChanged: aJournalChanged [
    self refreshList.
    self refreshDetails.
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> refreshDetails [
    | summary activity |
    summary := habitsList selectedItem.
    summary ifNil: [
        ^ detailsText text: 'Select an activity to view details...' ].
        
    activity := summary activity.
    detailsText text: (String streamContents: [ :s |
        
        "Use periods (.) to separate statements cleanly"
        s << activity name.
        s cr.
        
        s << 'Goal: ' << activity goal describe.
        s cr.
        
        s << 'Today: ' << summary progressText.
        s cr.
        
        s << 'Streak: ' << (journal streakFor: activity) asString << ' days'.
        s cr; cr.
        
        s << 'Today''s entries:'.
        s cr.
        
        (journal entriesFor: activity on: Date today) do: [ :e |
            s << '  ' << e timestamp asTime asString
              << ' — ' << e amount asString << ' ' << activity unit.
            s cr ]
    ])
]

{ #category : 'refreshing' }
HabitTrackerPresenter >> refreshList [
	| oldName |
	oldName := habitsList selectedItem ifNotNil: [ :s | s activity name ].
	summaries := (journal summaryOn: Date today) asOrderedCollection.
	habitsList items: summaries.
	oldName ifNotNil: [ self selectActivityNamed: oldName ].
	self updateButtonStates
]

{ #category : 'removing' }
HabitTrackerPresenter >> removeSelected [
    | summary |
    summary := habitsList selectedItem ifNil: [ ^ self ].
    
    (UIManager default confirm: 'Are you sure you want to remove ', summary activity name, '?')
        ifTrue: [ journal removeActivity: summary activity ]
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> saveJournal [
	[ repository save: journal to: file.
	  UIManager default inform: 'Journal saved.' ]
		on: Error
		do: [ :e | UIManager default alert: 'Could not save: ', e description ]
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> selectActivityNamed: aString [
	summaries
		detect: [ :s | s activity name = aString ]
		ifFound: [ :s | habitsList selectItem: s ]
]

{ #category : 'accessing - model' }
HabitTrackerPresenter >> setModelBeforeInitialization: aJournal [
	journal := aJournal.
	journal announcer when: JournalChanged send: #onJournalChanged: to: self.
	repository := FileJournalRepository new.
	file := FileLocator imageDirectory resolve / 'journal.json'
]

{ #category : 'as yet unclassified' }
HabitTrackerPresenter >> updateButtonStates [
    | hasSelection |
    hasSelection := habitsList selectedItem notNil.
    logButton enabled: hasSelection.
    removeButton enabled: hasSelection.
]
