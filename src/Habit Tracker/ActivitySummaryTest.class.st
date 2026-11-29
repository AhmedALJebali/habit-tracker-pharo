Class {
	#name : 'ActivitySummaryTest',
	#superclass : 'TestCase',
	#category : 'Habit Tracker',
	#package : 'Habit Tracker'
}

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryOnSetsIsMetToFalse [
    | journal activity summary |
    journal := Journal new.
    activity := Activity name: 'Water' unit: 'liters' goal: (TargetGoal atLeast: 3).
    journal addActivity: activity.
    journal log: 1 activity: activity at: DateAndTime now.
    summary := (journal summaryOn: Date today) first.
    self deny: summary isMet.
]

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryOnSetsIsMetToTrue [
    | journal activity summary |
    journal := Journal new.
    activity := Activity name: 'Water' unit: 'liters' goal: (TargetGoal atLeast: 3).
    journal addActivity: activity.
    
    journal log: 3 activity: activity at: DateAndTime now.
 
    summary := (journal summaryOn: Date today) first.
   
    self assert: summary isMet equals: true.
]

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryRetainsActivity [
    | activity summary |
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    summary := ActivitySummary activity: activity total: 5 isMet: true progressText: '5 pages (Complete)'.
    
    self assert: summary activity equals: activity.
]

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryRetainsIsMet [
    | activity summary |
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    summary := ActivitySummary activity: activity total: 5 isMet: true progressText: '5 pages (Complete)'.
    
    self assert: summary isMet .
]

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryRetainsProgressText [
    | activity summary |
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    summary := ActivitySummary activity: activity total: 5 isMet: true progressText: '5 pages (Complete)'.
    
    self assert: summary progressText equals: '5 pages (Complete)'.
]

{ #category : 'tests' }
ActivitySummaryTest >> testSummaryRetainsTotal [
    | activity summary |
    activity := Activity name: 'Reading' unit: 'pages' goal: CompletionGoal new.
    summary := ActivitySummary activity: activity total: 5 isMet: true progressText: '5 pages (Complete)'.
    
    self assert: summary total equals: 5.
]
