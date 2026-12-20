"
Unit tests for DEMO view models, covering icon accessors, model class mappings, child model discovery, and safe domain removal of actors containing transactions.
"
Class {
	#name : 'OPDemoViewModelTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-DEMO-Tests-ViewModels',
	#package : 'OpenPonk-DEMO-Tests',
	#tag : 'ViewModels'
}

{ #category : 'tests' }
OPDemoViewModelTest >> testAbstractViewModelModelClasses [

	self assert: OPDemoElementViewModel modelClass identicalTo: OPDemoElement.
	self assert: OPDemoActorViewModel modelClass identicalTo: OPDemoActor.
	self assert: OPDemoTransactionViewModel modelClass identicalTo: OPDemoTransaction.
	self assert: OPDemoLinkViewModel modelClass identicalTo: OPDemoLink
]

{ #category : 'tests' }
OPDemoViewModelTest >> testAbstractViewModelsReportIsAbstract [

	self assert: OPDemoElementViewModel isAbstract description: 'OPDemoElementViewModel must be abstract'.
	self assert: OPDemoActorViewModel isAbstract description: 'OPDemoActorViewModel must be abstract'.
	self assert: OPDemoTransactionViewModel isAbstract description: 'OPDemoTransactionViewModel must be abstract'.
	self assert: OPDemoLinkViewModel isAbstract description: 'OPDemoLinkViewModel must be abstract'.
	self deny: OPDemoInternalActorViewModel isAbstract description: 'Concrete actor view model must not be abstract'.
	self deny: OPDemoAccessLinkViewModel isAbstract description: 'Concrete link view model must not be abstract'
]

{ #category : 'tests' }
OPDemoViewModelTest >> testActorBasicRemoveModelWithChildTransactionRemovesActorFromOwner [

	| demoModel actor transaction actorViewModel |
	demoModel := OPDemo named: 'Demo'.
	actor := OPDemoInternalActor named: 'A1'.
	transaction := OPDemoStandardInternalTransaction named: 'T1'.
	demoModel add: actor.
	actor add: transaction.
	actorViewModel := OPDemoInternalActorViewModel new model: actor.

	actorViewModel basicRemoveModel.

	self assertEmpty: demoModel elements.
	self assert: actor owner identicalTo: nil
]

{ #category : 'tests' }
OPDemoViewModelTest >> testActorRemoveModelRemovesChildTransactionAndActor [

	| demoModel actor transaction project projectController actorViewModel |
	demoModel := OPDemo named: 'Demo'.
	actor := OPDemoInternalActor named: 'A1'.
	transaction := OPDemoStandardInternalTransaction named: 'T1'.
	demoModel add: actor.
	actor add: transaction.
	project := OPProject named: 'Test Project'.
	project addModel: demoModel.
	projectController := OPProjectController forProject: project.
	actorViewModel := projectController viewModelRegistry viewModelFor: actor.

	actorViewModel removeModel.

	self assertEmpty: demoModel elements.
	self assertEmpty: actor elements.
	self assert: actor owner identicalTo: nil.
	self assert: transaction owner identicalTo: nil
]

{ #category : 'tests' }
OPDemoViewModelTest >> testChildrenModels [

	| demoModel scope actor transaction demoViewModel scopeViewModel actorViewModel |
	demoModel := OPDemo named: 'Demo'.
	scope := OPDemoScopeOfInterest named: 'Scope'.
	actor := OPDemoInternalActor named: 'A1'.
	transaction := OPDemoStandardInternalTransaction named: 'T1'.
	demoModel add: scope.
	scope add: actor.
	actor add: transaction.

	demoViewModel := OPDemoViewModel new model: demoModel.
	scopeViewModel := OPDemoScopeOfInterestViewModel new model: scope.
	actorViewModel := OPDemoInternalActorViewModel new model: actor.

	self assertCollection: demoViewModel childrenModels hasSameElements: { scope }.
	self assertCollection: scopeViewModel childrenModels hasSameElements: { actor }.
	self assertCollection: actorViewModel childrenModels hasSameElements: { transaction }
]

{ #category : 'tests' }
OPDemoViewModelTest >> testDependentElementsAndAllEdgesAreOrderedAndDeduplicated [

	| demoModel scope actorA actorB transaction1 transaction2 link1 link2 link3 selfLink actorViewModel scopeViewModel transactionViewModel |
	demoModel := OPDemo named: 'Demo'.
	scope := OPDemoScopeOfInterest named: 'Scope'.
	actorA := OPDemoInternalActor named: 'A1'.
	actorB := OPDemoInternalActor named: 'A2'.
	transaction1 := OPDemoStandardInternalTransaction named: 'T1'.
	transaction2 := OPDemoStandardInternalTransaction named: 'T2'.
	demoModel
		add: scope;
		add: actorB.
	scope add: actorA.
	actorA
		add: transaction1;
		add: transaction2.

	link1 := OPDemoAccessLink from: actorB to: actorA.
	link2 := OPDemoAccessLink from: actorA to: actorB.
	link3 := OPDemoAccessLink from: actorB to: scope.
	selfLink := OPDemoAccessLink from: actorA to: actorA.
	demoModel
		add: link1;
		add: link2;
		add: link3;
		add: selfLink.

	self assert: demoModel allEdges isSequenceable description: 'DEMO allEdges must be sequenceable'.
	self assert: demoModel allEdges asArray equals: {
			link1.
			link2.
			link3.
			selfLink }.

	actorViewModel := OPDemoInternalActorViewModel new model: actorA.
	self assert: actorViewModel dependentElements isSequenceable description: 'Actor dependentElements must be sequenceable'.
	self assert: actorViewModel dependentElements asArray equals: {
			link1.
			selfLink.
			link2.
			transaction1.
			transaction2 }.

	scopeViewModel := OPDemoScopeOfInterestViewModel new model: scope.
	self assert: scopeViewModel dependentElements isSequenceable description: 'Scope dependentElements must be sequenceable'.
	self assert: scopeViewModel dependentElements asArray equals: {
			link3.
			actorA }.

	transactionViewModel := OPDemoStandardInternalTransactionViewModel new model: transaction1.
	self assert: transactionViewModel dependentElements isSequenceable description: 'Element dependentElements must be sequenceable'.
	self assertEmpty: transactionViewModel dependentElements
]

{ #category : 'tests' }
OPDemoViewModelTest >> testScopeOfInterestChildrenModelsDoesNotDuplicateConnectedEdges [

	| demoModel scope actor externalActor link scopeViewModel children |
	demoModel := OPDemo named: 'Demo'.
	scope := OPDemoScopeOfInterest named: 'Scope'.
	actor := OPDemoInternalActor named: 'A1'.
	externalActor := OPDemoCompositeActor named: 'CA1'.
	link := OPDemoAccessLink from: externalActor to: scope.
	demoModel
		add: scope;
		add: externalActor;
		add: link.
	scope add: actor.

	scopeViewModel := OPDemoScopeOfInterestViewModel new model: scope.
	children := scopeViewModel childrenModels.

	self assert: children size equals: 2.
	self assertCollection: children hasSameElements: {
			actor.
			link }
]

{ #category : 'tests' }
OPDemoViewModelTest >> testViewModelIcons [

	| pairs |
	pairs := {
		         (OPDemoAccessLinkViewModel -> OPDemoEditorIcons accessLink16Icon).
		         (OPDemoInternalActorViewModel -> OPDemoEditorIcons actor16Icon).
		         (OPDemoMultipleCompositeTransactionViewModel -> OPDemoEditorIcons multipleCompositeTransaction16Icon).
		         (OPDemoMultipleInternalTransactionViewModel -> OPDemoEditorIcons multipleTransaction16Icon).
		         (OPDemoSourceInitiatorLinkViewModel -> OPDemoEditorIcons initiatorLink16Icon).
		         (OPDemoStandardCompositeTransactionViewModel -> OPDemoEditorIcons compositeTransaction16Icon).
		         (OPDemoStandardInternalTransactionViewModel -> OPDemoEditorIcons transaction16Icon).
		         (OPDemoTargetInitiatorLinkViewModel -> OPDemoEditorIcons initiatorLinkTarget16Icon).
		         (OPDemoWaitingLinkViewModel -> OPDemoEditorIcons waitingLink16Icon) }.

	pairs do: [ :eachPair |
			| actualIcon expectedIcon |
			actualIcon := eachPair key new icon.
			expectedIcon := eachPair value.
			self assert: actualIcon class identicalTo: Form.
			self assert: actualIcon extent equals: expectedIcon extent.
			self assert: actualIcon bits equals: expectedIcon bits ]
]
